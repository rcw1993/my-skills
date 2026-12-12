#!/bin/zsh
# Symlink every skill in skills/ and vendored/ into ~/.claude/skills so Claude Code sees it.
# Re-run after adding a skill. Safe to run repeatedly.
set -e
repo="${0:A:h}"
dest="$HOME/.claude/skills"
mkdir -p "$dest"
for dir in "$repo"/skills/*(/N) "$repo"/vendored/*(/N); do
  [[ -f "$dir/SKILL.md" ]] || { echo "skip (no SKILL.md): ${dir:t}"; continue; }
  name="${dir:t}"
  if [[ -e "$dest/$name" && ! -L "$dest/$name" ]]; then
    echo "skip (real folder already exists): $dest/$name"; continue
  fi
  ln -sfn "$dir" "$dest/$name" && echo "linked: $name"
done
