---
name: close
description: End the session. Rescans the queue, updates the spec, the map and the project's CLAUDE.md, offers to clear temp files and heavy folders, and offers to push.
disable-model-invocation: true
---

# Close

Leave the project so a new session can start from the queue, spec and map alone. The Lelebet rules given at the start of the session still apply. Do the steps in order. Close does not commit and does not write a log.

If the project has no `QUEUE.md`, it hasn't been set up for Lelebet. Say so, point the user to `/lelebet:adopt`, and stop.

1. **Rescan the queue.** Go back through the whole conversation you can still see. Look for work that came up, isn't being done now, and isn't in `QUEUE.md`; items that are done (and committed, where the project uses git) but still listed; held items whose reason for being held no longer applies; and items above "Held" whose own words say they are waiting on something or shouldn't be done yet, which move to "Held". Make those changes inside the queue's fixed shape.

2. **Look at what changed in the session.** Use the conversation and, where the project uses git, the commits and uncommitted changes. Handle changes you didn't make as the rules say. If work is uncommitted, say so in one line; do not commit it yourself as part of close.

3. **Check the spec.** Where the session made or changed a decision about what the project is meant to be and `SPEC.md` doesn't say so yet, update it as the rules say. If there is no `SPEC.md`, create it without asking, from what is already settled: decisions written in the project's own files (such as `CLAUDE.md` and the README) and decisions made in this session. Use only what is written down or was said. Never guess at a decision nobody stated; if nothing is settled yet, don't create the file. When you create it, tell the user in a line or two that Lelebet keeps a spec and what it is for. If the spec exists and no decision was made or changed, leave it alone.

4. **Update the project's CLAUDE.md** where a fact about how to work in the project has changed. Change only that fact.

5. **Update the map.** If there is no `MAP.md`, write one from the tree as the rules describe, using only what the project's own files show. Otherwise, where the session added, renamed or removed a folder or a file a person uses, correct its line. Then run `bash "${CLAUDE_PLUGIN_ROOT}/hooks/check-map.sh"` in the project folder, which lists the paths no map line covers, and ask about each, one at a time: a line (which needs who uses it and when), a move to the folder the map says, or deletion. Act only on the user's answer. A no leaves the path alone, and it is listed again next session.

6. **Check the project list.** Open `${CLAUDE_PLUGIN_DATA}/projects.md`. If an entry has this project's folder path, leave the list alone. Otherwise look for an entry whose folder no longer holds a `QUEUE.md`, ask the user whether that entry is this project, and on a yes correct its path. If there is no such entry, or the user says no, ask what they call this project and add a bullet with that name and the project's full folder path in backticks, creating the file if it isn't there.

7. **Make the final queue moves.** Put the queue in the state a new session should find it. Fix any item that points at a file that has since been renamed or moved. Then list what is in `queue-attachments/`. For each file that no queue item points to: where you can see that its item was finished, delete it without asking. Where you can't tell, name it and ask whether it needs a queue item or can be deleted, and delete it only on the user's yes.

8. **Offer to clear `temp/`.** If `temp/` holds anything, list each file with its date and offer once to clear it. Delete only on the user's yes. If the user edited a file in there, say so by name and delete it only if they say yes to that file.

9. **Sync cleanup.** Only when the project is synced, as the rules define it. Otherwise skip this step.
   - The heavy folders the rules list by name, which tools rebuild on their own. For each one found, name it, say how many files it holds, and say what rebuilds it (for example `npm install` for `node_modules`). Delete it only on the user's yes.
   - Any other folder with more than 1,000 files, including `build`, `dist`, `out` and `.git`: name it and its count and say it may need keeping out of sync. Never offer to delete these. Never delete `.git`.
   - If the project's CLAUDE.md has no Lelebet sync line and heavy folders were found, ask the sync question from the rules and write the line.

10. **Offer to push.** Only where the project uses git and has a remote. If there are commits that haven't been pushed, say how many and offer once to push them. Push only on the user's yes.

11. **Check, then report.** Open `QUEUE.md`, `SPEC.md` and `MAP.md` again and confirm each change is really there. Fix any that isn't. Only then report, in a few plain lines: what changed in the queue, what changed in the spec, what changed in the map, any change to the project list, what was deleted, and what the top of the queue is now. Then say this sentence, word for word:

   "I can't tell whether any of our earlier conversation has dropped out of view, so this is what I could still see rather than a guarantee I've caught everything."

Never say or suggest that nothing was missed.
