---
name: close
description: End the session. Rescans the conversation for the queue and the spec, updates the map and the project's CLAUDE.md, offers to clear temp files and heavy folders, and offers to push.
disable-model-invocation: true
---

# Close

Leave the project so a new session can start from the queue, spec and map alone. The Lelebet rules given at the start of the session still apply. Do the steps in order. Committing stays with the per-change offer in the rules, and what close writes is the queue, the spec, the map, the project's `CLAUDE.md` and the project list.

If the project has no `QUEUE.md`, it hasn't been set up for Lelebet. Say so, point the user to `/lelebet:adopt`, and stop.

1. **Rescan.** Go back through the whole conversation you can still see. Look for six things:
   - Work that came up, isn't being done now, and isn't in the queue.
   - Items that are done (and committed, where the project uses git) but are still listed.
   - Held items whose reason for being held no longer applies, because the thing they waited on is built.
   - Items above "Held" whose own words say they are waiting on something or shouldn't be done yet. Move each to "Held".
   - A decision the user made or changed about what the project is meant to be that `SPEC.md` doesn't say yet.
   - A reason the user gave for a decision, where that decision's line in `SPEC.md` doesn't carry it. Take only a reason the user said, and only one that belongs to a decision.

   Make the queue changes to `QUEUE.md`, inside the fixed shape, and the spec changes to `SPEC.md` as the rules say. If there is no `SPEC.md`, step 3 creates it.

2. **Look at what changed in the session.** Use the conversation and, where the project uses git, the commits and uncommitted changes. Handle changes you didn't make as the rules say. If work is uncommitted, say so in one line and leave it for the user's yes.

3. **Create the spec where there is none.** If there is no `SPEC.md`, create it straight away, from what is already settled: decisions written in the project's own files (such as `CLAUDE.md` and the README) and the decisions and reasons step 1 found. Every line comes from what is written down or was said, and the file is created once something is settled. When you create it, tell the user in a line or two that Lelebet keeps a spec and what it is for. If the spec exists, leave it as step 1 left it.

4. **Update the project's CLAUDE.md** where a fact about how to work in the project has changed. Change only that fact.

5. **Update the map.** If there is no `MAP.md`, write one from the tree as the rules describe, using only what the project's own files show. Otherwise, where the session added, renamed or removed a folder or a file a person uses, correct its line. Then run `bash "${CLAUDE_PLUGIN_ROOT}/hooks/check-map.sh"` in the project folder, which lists the paths no map line covers, and ask about each, one at a time: a line (which needs who uses it and when), a move to the folder the map says, or deletion. Act only on the user's answer. A no leaves the path alone, and it is listed again next session.

6. **Check the project list.** Open `${CLAUDE_PLUGIN_DATA}/projects.md`. If an entry has this project's folder path, leave the list alone. Otherwise look for an entry whose folder no longer holds a `QUEUE.md`, ask the user whether that entry is this project, and on a yes correct its path. If there is no such entry, or the user says no, ask what they call this project and add a bullet with that name and the project's full folder path in backticks, creating the file if it isn't there.

7. **Make the final queue moves.** Put the queue in the state a new session should find it. Fix any item that points at a file that has since been renamed or moved. Then list what is in `queue-attachments/`. For each file that no queue item points to: where you can see that its item was finished, delete it straight away. Where you can't tell, name it and ask whether it needs a queue item or can be deleted, and delete it only on the user's yes.

8. **Offer to clear `temp/`.** If `temp/` holds anything, list each file with its date and offer once to clear it. Delete only on the user's yes. If the user edited a file in there, say so by name and delete it only if they say yes to that file.

9. **Sync cleanup.** Only when the project is synced, as the rules define it. Otherwise skip this step.
   - The heavy folders the rules list by name, which tools rebuild on their own. For each one found, name it, say how many files it holds, and say what rebuilds it (for example `npm install` for `node_modules`). Delete it only on the user's yes.
   - Any other folder with more than 1,000 files, including `build`, `dist`, `out` and `.git`: name it and its count and say it may need keeping out of sync. These always stay, `.git` above all.
   - If the project's CLAUDE.md has no Lelebet sync line and heavy folders were found, ask the sync question from the rules and write the line.

10. **Offer to push.** Only where the project uses git and has a remote. If there are commits that haven't been pushed, first check whether the remote holds changes this copy doesn't have, and handle them as the rules say. Then say how many commits haven't been pushed and offer once to push them. Push only on the user's yes.

11. **Check, then report.** Open `QUEUE.md`, `SPEC.md` and `MAP.md` again and confirm each change is really there. Fix any that isn't. Only then report, in a few plain lines: what changed in the queue, what changed in the spec, what changed in the map, any change to the project list, what was deleted, and what the top of the queue is now. Then say this sentence, word for word:

   "I can't tell whether any of our earlier conversation has dropped out of view, so this is what I could still see rather than a guarantee I've caught everything."

That sentence is the report's only word on whether anything was missed.
