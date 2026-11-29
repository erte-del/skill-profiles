#!/bin/bash
# Installs skill-profiles for Claude Code and Codex. Safe to re-run.
#   ./install.sh        asks before cloning the upstream skill repos
#   ./install.sh -y     no questions
# Env: AGENTS_HOME (default ~/.agents), BIN_DIR (default ~/.local/bin)
set -euo pipefail
ROOT=$(cd "$(dirname "$0")" && pwd)
AG="${AGENTS_HOME:-$HOME/.agents}"; BIN="${BIN_DIR:-$HOME/.local/bin}"
LIB="$AG/skill-library"; SRC="$AG/skill-sources"; PROF="$AG/profiles"
mkdir -p "$LIB" "$SRC" "$PROF" "$AG/skills" "$HOME/.claude/skills" "$HOME/.claude/commands" "$HOME/.codex/prompts" "$BIN"

repos=$(grep -v '^#' "$ROOT/sources.tsv" | awk -F'\t' '$2!="self"{print $2}' | sort -u)
echo "This will shallow-clone these public repos into $SRC:"; echo "$repos" | sed 's/^/  - /'
echo "Skills are instructions your AI follows. Skim what you install."
if [ "${1:-}" != "-y" ]; then read -r -p "Continue? [y/N] " a; [ "$a" = y ] || [ "$a" = Y ] || exit 1; fi

for repo in $repos; do
  dir="$SRC/${repo//\//__}"
  if [ ! -d "$dir" ]; then
    git clone -q --depth 1 --filter=blob:none --sparse "https://github.com/$repo.git" "$dir"
    paths=$(awk -F'\t' -v r="$repo" '$2==r{print $3}' "$ROOT/sources.tsv" | sort -u)
    if echo "$paths" | grep -qx '\.'; then git -C "$dir" sparse-checkout disable; else git -C "$dir" sparse-checkout set $paths; fi
  fi
done

fail=0
while IFS=$'\t' read -r name repo path; do
  case "$name" in \#*|"") continue;; esac
  if [ "$repo" = self ]; then rm -rf "$LIB/$name"; cp -R "$ROOT/$path" "$LIB/$name"; continue; fi
  target="$SRC/${repo//\//__}"; [ "$path" = . ] || target="$target/$path"
  [ -f "$target/SKILL.md" ] || { echo "missing SKILL.md: $name ($repo/$path)"; fail=1; continue; }
  ln -sfn "$target" "$LIB/$name"
done < "$ROOT/sources.tsv"

cp -n "$ROOT"/profiles/*.txt "$PROF"/ || true      # keeps profiles you edited
for s in $(grep -v '^#' "$ROOT/global.txt"); do ln -sfn "$LIB/$s" "$AG/skills/$s"; ln -sfn "$LIB/$s" "$HOME/.claude/skills/$s"; done
install -m 755 "$ROOT/bin/skill-profile" "$BIN/skill-profile"
cp "$ROOT/commands/claude-skill-profile.md" "$HOME/.claude/commands/skill-profile.md"
cp "$ROOT/commands/codex-skill-profile.md" "$HOME/.codex/prompts/skill-profile.md"

echo; echo "Installed. Profiles:"; "$BIN/skill-profile" --list | tail -n +2
case ":$PATH:" in *":$BIN:"*) ;; *) echo "Add $BIN to your PATH to run skill-profile from a terminal.";; esac
exit $fail
