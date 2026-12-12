# my-skills

Source of truth for my Claude skills.

- `skills/` — skills I wrote (one folder each, with a SKILL.md)
- `vendored/` — skills copied from other repos. Each gets a `SOURCE.md`:
  repo URL, commit SHA, date copied, and what I changed.

## Use
- Claude Code: `./link.sh` symlinks everything into `~/.claude/skills/`
- Claude app: `./zip.sh <name>` → upload `dist/<name>.zip` in Settings → Capabilities → Skills
- Third-party repos that ship as plugin marketplaces: prefer `/plugin marketplace add owner/repo`
  over vendoring.

## Before adding someone else's skill
Read SKILL.md and everything in scripts/. Look for network calls, credential/file access
outside the task, and instructions to skip confirmations. Re-review on every update.
