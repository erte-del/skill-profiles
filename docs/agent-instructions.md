# Agent instructions snippet

Paste this into your global `AGENTS.md` (Codex reads it; import it from `CLAUDE.md` with `@AGENTS.md` for Claude Code). It makes the agent suggest a profile when you start work in a project that has none.

```markdown
## Skill profiles
Skills are split so each project loads only what it needs.
- Always on: `~/.agents/skills` (mirrored in `~/.claude/skills`).
- Everything else: `~/.agents/skill-library`. Profiles in `~/.agents/profiles/<name>.txt` list library skills. They stack: `skill-profile web 3d`.
- `skill-profile` links a profile into the project's `.claude/skills` and `.agents/skills`, writes `.skill-profile`, and keeps the links out of git. No arguments: list profiles and show the current one. `--off`: remove the links.
- At the start of work in a git project with no `.skill-profile` at its root: look at the project (README, manifest, file types), recommend one profile or a combination with a one-line reason, and ask which to use, with `none` as an option. Then run `skill-profile <names>`. If the skills do not show up, say a new session will load them. Do not ask again in projects that have `.skill-profile`.
```
