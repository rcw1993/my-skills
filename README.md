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
This Mac uses the local folder (edits apply without pushing). Other machines use GitHub
(`gh auth login` first, since the repo is private):
```
/plugin marketplace add ~/code/my-skills        # this Mac
/plugin marketplace add rcw1993/my-skills       # any other machine
/plugin install design@my-skills
/plugin install engineering@my-skills
/plugin install product@my-skills
```

## After adding or editing a skill
Bump `version` in that plugin's `.claude-plugin/plugin.json`, commit, `git push`, then
`/plugin marketplace update my-skills` and start a new session.

## Claude app
`./zip.sh <skill-name>` → upload `dist/<skill-name>.zip` in Settings → Capabilities → Skills.

## Skills from other repos
Copy into the right plugin's `skills/` and add a `SOURCE.md` next to SKILL.md
(repo URL, commit SHA, date, what you changed). Read SKILL.md and all scripts first:
look for network calls, credential/file access beyond the task, and instructions to
skip confirmations. Re-review on every update. If the repo is itself a marketplace,
prefer `/plugin marketplace add owner/repo` instead of copying.

## Third-party plugins installed directly (not copied here)
| Plugin | Marketplace | Why not copied |
|---|---|---|
| `interfaces@interfaces` (17 design skills, Jakub Krehel) | `/plugin marketplace add jakubkrehel/skills` | Matching single-author set, mostly user-invoked, actively maintained. Reviewed at commit f8457b0 (v1.26.1), 2026-12-12. Re-review on update, especially `afk`, `upskill`, `viewport-audit`. |
