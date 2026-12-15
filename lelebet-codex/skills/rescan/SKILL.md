---
name: rescan
description: Look back over the whole conversation for work that never reached the queue and decisions that never reached the spec. Run before /compact.
---

# Rescan

Look back over the whole conversation for work that never reached `QUEUE.md` and decisions that never reached `SPEC.md`. The Lelebet rules given at the start of the session still apply, above all the queue's fixed shape. Do the steps in order.

If `QUEUE.md` is missing, tell the user the project still needs `$lelebet:adopt` and stop.

1. Apply the checklist below to the whole conversation still visible.
2. Apply the queue findings to `QUEUE.md` and the spec findings to the existing `SPEC.md`. Where the spec is missing, tell the user which findings still need recording and that close creates the spec.
3. Reopen each file you changed and verify the changes. Fix any missing change using the saved-file rule.
4. Open the shared project list from the Lelebet rules. If an entry has this project's folder path, leave the list alone. Otherwise look for an entry whose folder no longer holds a `QUEUE.md`, ask the user whether that entry is this project, and on a yes correct its path. If there is no such entry, or the user says no, ask what they call this project and add a bullet with that name and the project's full folder path in backticks, creating the file if it isn't there.
5. Report what changed, in a few plain lines: what was added, what was removed, where any item moved to, what changed in the spec, and any change to the project list. If nothing needed changing, say so. Then say this sentence, word for word:

   "I can't tell whether any of our earlier conversation has dropped out of view, so this is what I could still see rather than a guarantee I've caught everything."

Never say or suggest that nothing was missed.

## What to look for

- Work that came up, isn't being done now, and isn't in the queue.
- Items that are done (and committed, where the project uses git) but are still listed.
- Held items whose reason for being held no longer applies, because the thing they waited on is built.
- Items above "Held" whose own words say they are waiting on something or shouldn't be done yet. Move each to "Held".
- A decision the user made or changed about what the project is meant to be that `SPEC.md` doesn't say yet.
- A reason the user gave for a decision, where that decision's line in `SPEC.md` doesn't carry it. Take only a reason the user said, and only one that belongs to a decision.
