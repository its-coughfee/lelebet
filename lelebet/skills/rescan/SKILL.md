---
name: rescan
description: Look back over the whole conversation for work that never reached the queue, so nothing is lost. Run before /compact.
disable-model-invocation: true
---

# Rescan

Look back over the whole conversation for work that never reached `QUEUE.md`, so no upcoming work is lost. The Lelebet rules given at the start of the session still apply, above all the queue's fixed shape. Do the steps in order.

If the project has no `QUEUE.md`, it hasn't been set up for Lelebet. Say so, point the user to `/lelebet:adopt`, and stop.

1. Go back through the whole conversation you can still see. Look for four things:
   - Work that came up, isn't being done now, and isn't in the queue.
   - Items that are done (and committed, where the project uses git) but are still listed.
   - Held items whose reason for being held no longer applies, because the thing they waited on is built.
   - Items above "Held" whose own words say they are waiting on something or shouldn't be done yet. Move each to "Held", starting with why.
2. Make those changes to `QUEUE.md`, inside the fixed shape. An item that doesn't fit goes in the nearest existing part.
3. Open `QUEUE.md` again and confirm each change is really there. Fix any that isn't. If a save fails, follow the failed-save rule.
4. Report what changed, in a few plain lines: what was added, what was removed, and where any item moved to. If nothing needed changing, say so. Then say this sentence, word for word:

   "I can't tell whether any of our earlier conversation has dropped out of view, so this is what I could still see rather than a guarantee I've caught everything."

Never say or suggest that the queue is complete or that nothing was missed. Rescan may warn but never gives an all-clear.
