# my-skills

A local Claude Code plugin marketplace: one plugin per discipline.

```
.claude-plugin/marketplace.json   ← the catalog
plugins/
  design/       skills/<name>/SKILL.md
  engineering/  skills/<name>/SKILL.md
  product/      skills/<name>/SKILL.md
```

## Install (once per machine)
```
/plugin marketplace add ~/code/my-skills
/plugin install design@my-skills
/plugin install engineering@my-skills
/plugin install product@my-skills
```

## After adding or editing a skill
Bump `version` in that plugin's `.claude-plugin/plugin.json`, commit, then
`/plugin marketplace update my-skills` and start a new session.

## Claude app
`./zip.sh <skill-name>` → upload `dist/<skill-name>.zip` in Settings → Capabilities → Skills.

## Skills from other repos
Copy into the right plugin's `skills/` and add a `SOURCE.md` next to SKILL.md
(repo URL, commit SHA, date, what you changed). Read SKILL.md and all scripts first:
look for network calls, credential/file access beyond the task, and instructions to
skip confirmations. Re-review on every update. If the repo is itself a marketplace,
prefer `/plugin marketplace add owner/repo` instead of copying.
