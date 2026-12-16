#!/usr/bin/env bash
# Runs at the start of every session.
#
# No QUEUE.md: prints nothing.
# QUEUE.md and a git answer in CLAUDE.md: the project is adopted, so this
# points to the rules and the project list and runs the map check.
# QUEUE.md and no git answer: adopt was never finished, so this names what is
# missing and points to adopt, and the rules are not given.

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ -f QUEUE.md ] || exit 0

if grep -qE 'Lelebet: (QUEUE\.md|this project does not use git)' CLAUDE.md .claude/CLAUDE.md 2>/dev/null; then
  printf 'Lelebet: this project is adopted. Before answering the first message, read the Lelebet rules at %s and follow them for the whole session.\n' "${CLAUDE_PLUGIN_ROOT}/skill-nonspecific-rules.md"
  printf 'Lelebet: the project list is at %s\n' "${USERPROFILE:-$HOME}/.lelebet/projects.md"
  bash "${CLAUDE_PLUGIN_ROOT}/hooks/check-map.sh"
  exit 0
fi

missing='the git answer in CLAUDE.md'
for piece in SPEC.md MAP.md research queue-attachments temp; do
  [ -e "$piece" ] || missing="$missing, $piece"
done
printf 'Lelebet: this project has a QUEUE.md but is not fully set up for Lelebet, so the Lelebet rules are not loaded. Missing: %s. Tell the user this in a line with the first answer, say that /lelebet:adopt sets up what is missing, and carry on with what they asked.\n' "$missing"
