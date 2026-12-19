---
name: rescan
description: Look back over the conversation for work that never reached the queue and decisions that never reached the spec. Run before /compact.
disable-model-invocation: true
---

# Rescan

Look back over the conversation for work that never reached `QUEUE.md` and decisions that never reached `SPEC.md`. The Lelebet rules given at the start of the session still apply, above all the queue's fixed shape. Do the steps in order.

If the project has no `QUEUE.md`, or its `CLAUDE.md` holds neither `Lelebet: QUEUE.md` nor `Lelebet: this project does not use git` anywhere in it, it hasn't been fully set up for Lelebet. Say so, name what is missing, point the user to `/lelebet:adopt`, and stop.

1. Go back through the conversation, as far as "What to look for" below says, and look for the six things listed there.
2. Make the queue changes to `QUEUE.md`, inside the fixed shape, and the spec changes to `SPEC.md` as the rules say.
3. Open `QUEUE.md` and `SPEC.md` again and confirm each change is really there. Fix any that isn't. If a save fails, follow the failed-save rule.
4. Open the project list at `~/.lelebet/projects.md`, in the user's home folder. If an entry has this project's folder path, leave the list alone. Otherwise look for an entry whose folder no longer holds a `QUEUE.md`, ask the user whether that entry is this project, and on a yes correct its path. If there is no such entry, or the user says no, ask what they call this project and add a bullet with that name and the project's full folder path in backticks, creating the file if it isn't there.
5. Report what changed, in a few plain lines: what was added, what was removed, where any item moved to, what changed in the spec, and any change to the project list. If nothing needed changing, say so. Then say this sentence, word for word:

   "I can't tell whether any of our earlier conversation has dropped out of view, so this is what I could still see rather than a guarantee I've caught everything."

Never say or suggest that the queue or the spec is complete or that nothing was missed. Rescan may warn but never gives an all-clear.

## What to look for

`/lelebet:close` and the rescan at each commit read this part too.

A rescan goes back as far as the last rescan still in view, whether that was `/lelebet:rescan`, `/lelebet:close` or the rescan at a commit. Where none is in view, it goes back through the whole conversation that is.

- Work that came up, isn't being done now, and isn't in the queue.
- Items that are done (and committed, where the project uses git) but are still listed.
- Held items whose reason for being held no longer applies, because the thing they waited on is built.
- Items above "Held" whose own words say they are waiting on something or shouldn't be done yet. Move each to "Held".
- A decision the user made or changed about what the project is meant to be that `SPEC.md` doesn't say yet.
- A reason the user gave for a decision, where that decision's line in `SPEC.md` doesn't carry it. Take only a reason the user said, and only one that belongs to a decision.
