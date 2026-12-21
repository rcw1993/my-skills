# my-skills

A plugin marketplace for Claude Code and Cursor: one plugin per discipline.

```
.claude-plugin/marketplace.json   ← the Claude Code catalog
.cursor-plugin/marketplace.json   ← the Cursor catalog (only plugins that have skills)
plugins/
  design/       skills/<name>/SKILL.md
  engineering/  skills/<name>/SKILL.md
  product/      skills/<name>/SKILL.md
```

## Install in Claude Code (once per machine)
This Mac uses the local folder (edits apply without pushing). Other machines use GitHub
(`gh auth login` first, since the repo is private):
```
/plugin marketplace add ~/code/my-skills        # this Mac
/plugin marketplace add rcw1993/my-skills       # any other machine
/plugin install design@my-skills
/plugin install engineering@my-skills
/plugin install product@my-skills
```

## Install in Cursor
Test locally by copying a plugin into Cursor's local plugin folder, then restart Cursor:
```
mkdir -p ~/.cursor/plugins/local
cp -R ~/code/my-skills/plugins/engineering ~/.cursor/plugins/local/
```
To publish, make the repo public and submit its link at https://cursor.com/marketplace/publish.
The `engineering` plugin is named `rcw-engineering` in Cursor, where names must be unique.
`design` and `product` have Cursor manifests but no skills yet; add them to
`.cursor-plugin/marketplace.json` once they do.

## After adding or editing a skill
Bump `version` in that plugin's `.claude-plugin/plugin.json` and `.cursor-plugin/plugin.json`
(keep them equal), commit, `git push`, then
`/plugin marketplace update my-skills` and start a new session.

## Claude app
`./zip.sh <skill-name>` → upload `dist/<skill-name>.zip` in Settings → Capabilities → Skills.

## Skills from other repos
Copy into the right plugin's `skills/` and add a `SOURCE.md` next to SKILL.md
(repo URL, commit SHA, date, what you changed) and the upstream `LICENSE`. Read SKILL.md and all scripts first:
look for network calls, credential/file access beyond the task, and instructions to
skip confirmations. Re-review on every update. If the repo is itself a marketplace,
prefer `/plugin marketplace add owner/repo` instead of copying.

## Third-party plugins installed directly (not copied here)
| Plugin | Marketplace | Why not copied |
|---|---|---|
| `interfaces@interfaces` (17 design skills, Jakub Krehel) | `/plugin marketplace add jakubkrehel/skills` | Matching single-author set, mostly user-invoked, actively maintained. Reviewed at commit f8457b0 (v1.26.1), 2026-12-12. Re-review on update, especially `afk`, `upskill`, `viewport-audit`. |
