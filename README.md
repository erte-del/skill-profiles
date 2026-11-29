# skill-profiles

Per-project skill sets for Claude Code and Codex.

Loading every skill you own in every project wastes context and confuses the model. This repo keeps your skills in one library and links only the ones a project needs, in both tools at once.

```
/skill-profile web 3d        # in a project: turn on the web and 3d skills
/skill-profile               # list profiles, show what this project uses
/skill-profile --off         # remove the links
```

## How it works

| Place | What it is |
|---|---|
| `~/.agents/skill-library` | Every skill, stored once. Not loaded anywhere by default. |
| `~/.agents/profiles/*.txt` | Plain lists of skill names. Edit them freely. |
| `~/.agents/skills`, `~/.claude/skills` | Global skills, on in every project (`humanizer`, `security-audit`). |
| `<project>/.claude/skills`, `<project>/.agents/skills` | Where `skill-profile` links the chosen skills. Claude Code reads the first, Codex the second. |
| `<project>/.skill-profile` | Remembers the choice. The links and this file are added to `.git/info/exclude`, so git stays clean. |

Profiles stack, so `skill-profile web marketing` links both lists. Start a new session after switching.

## Profiles

| Profile | For | Skills |
|---|---|---|
| `web` | Websites, landing pages, UI polish, animation | 29 |
| `3d` | Blender, three.js / react-three-fiber, shaders | 14 |
| `content` | Reels, YouTube, Instagram, motion graphics, voiceover | 18 |
| `engineering` | Backends, APIs, larger codebases | 22 |
| `mobile` | iOS, SwiftUI, Expo | 6 |
| `android` | Kotlin, Compose | 5 |
| `marketing` | Copy, SEO, conversion, launches | 12 |
| `none` | Nothing extra | 0 |

Every skill, with a one-line summary and its upstream repo, is in [docs/skills.md](docs/skills.md).

## Install

Needs `git` and a shell (macOS or Linux).

```bash
git clone https://github.com/erte-del/skill-profiles.git
cd skill-profiles
./install.sh
```

The installer lists the public repos it will clone, asks first (`-y` skips the question), then:
1. shallow-clones those repos into `~/.agents/skill-sources` (only the folders it needs),
2. links each skill into the library,
3. installs the `skill-profile` command, the profile lists, and the `/skill-profile` slash command for Claude Code (`~/.claude/commands`) and Codex (`~/.codex/prompts`).

It is safe to re-run. It never overwrites profiles you edited. Set `AGENTS_HOME` or `BIN_DIR` to install elsewhere.

To have the agent suggest a profile when you start a new project, paste the snippet in [docs/agent-instructions.md](docs/agent-instructions.md) into your global `AGENTS.md`.

## Make your own profile

Create `~/.agents/profiles/<name>.txt`: first line `# what it is for`, then skill names separated by spaces. Add a skill to the library with `ln -s /path/to/skill ~/.agents/skill-library/<name>`. The folder must contain a `SKILL.md`.

## Safety

- Skills are instructions your agent follows, and some ship scripts. Skim a skill before you add it. This repo does not copy third-party skills; it records where each one lives in [sources.tsv](sources.tsv).
- Some upstream skills download or run programs. The skills here were checked for that when added, but upstream repos change. Pin a commit if it matters.
- Skills you do not link into a project are not loaded in it.

## Credits and licenses

The skills belong to their authors. [CREDITS.md](CREDITS.md) links every skill to its author, repo and license, and [docs/skills.md](docs/skills.md) links each skill to its exact folder. All but one upstream repo declare an MIT license (`Motionsites-AI/claude-skill` declares none, so check it before reuse). `web-stack` and `local-tts` are written here. The code in this repo is MIT.

## Check

```bash
scripts/check.sh   # every skill in a profile has a source
```
