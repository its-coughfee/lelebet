---
name: adopt
description: Set a project up for Lelebet. Finds anything that already does the job of the queue, spec, map, research folder or temp folder, offers to convert it, and puts empty ones where nothing was found. Works in a full project or an empty one.
disable-model-invocation: true
---

# Adopt

Set this project up with Lelebet's six pieces: `QUEUE.md`, `SPEC.md`, `MAP.md`, `research/`, `queue-attachments/` and `temp/`, all at the top of the project folder. Do the steps in order.

Before anything else, read the plugin's rules at `${CLAUDE_PLUGIN_ROOT}/skill-nonspecific-rules.md` (the `skill-nonspecific-rules.md` two folders above this file). A project that hasn't been adopted isn't given them at the start of the session, so this is where you learn the queue's fixed shape and the rest. Follow them from here to the end of the session. Convert, move or delete nothing without the user's yes.

1. **Look at what is already here.** For each piece, check whether it exists, and if not, hunt for something that does the same job:
   - The queue: a to-do, tasks, backlog, roadmap or "next steps" file, or a section like that inside `CLAUDE.md`, the README or a notes file. A `QUEUE.md` that exists but doesn't have the fixed shape counts as something to convert.
   - The spec: a design, decisions, requirements or architecture file, a folder of decision records, or sections of `CLAUDE.md` or the README that say what the project is meant to be and why.
   - The map: a file that says what the project's folders and files are for, such as a `MAP.md` in another shape or a section about the project's structure in the README.
   - `research/`: a folder or files that hold research already done for the project, such as `docs/research`, `notes` or saved reports.
   - `queue-attachments/`: nothing to hunt for. It is filled as the queue is converted.
   - `temp/`: a folder such as `tmp`, `scratch`, `inbox` or `drafts` that holds files brought in to be read once.

   If the project is empty, or nothing resembling a piece turns up, that piece is simply "nothing found".

2. **Report what you found, piece by piece.** For each piece, say in one line what you found and where, or that nothing was found. Where something can be converted, say what converting would do to it, including anything that won't fit and where that would go instead. Then offer the conversions, one piece at a time, and wait for the answer to each.

3. **Convert what the user says yes to.**
   - The queue: rewrite the items as plain bullets in the fixed shape, in the order the source gave them. An item with a status, tag or date keeps only its words. An item's long detail, such as a walkthrough or a plan, moves as it is into a file in `queue-attachments/`, and the item says where the file is and keeps what the rules say must stay in it. An item that was blocked, waiting or only an idea goes under "Held", starting with why it is held. Leave out items the source marks as done. An item that doesn't fit goes in the nearest existing part.
   - The spec: one line per decision, only what is true now, with a short "because" where the source gives a reason. Use only what is written down. Never guess at a decision nobody stated, and leave out history and superseded decisions.
   - The map: rewrite it as lines in the map's shape, keeping what the source says each folder or file is for and who uses it and when. Leave out lines for machinery and for Lelebet's own pieces.
   - `research/`: move the files across as they are, without rewriting them. Where a file has no date in it, add the date the file was last changed, so its age can be judged later.
   - `temp/`: move the files across.

   After converting a piece, leave its source where it is and ask once whether to delete it. Where the source is a section inside a file that has other content, offer to remove just that section. Delete only on the user's yes.

4. **Put empty pieces where nothing was found or the user said no.** Create `QUEUE.md` with its "Queue" heading and its "Held" heading and no items, `SPEC.md` with a heading and no lines, and empty `research/`, `queue-attachments/` and `temp/` folders. Tell the user in a line or two what each is for.

   The map is never left empty in a project that has folders or files. Where there is no map, write `MAP.md` from the tree as the rules describe, using only what the project's own files show. Then name the files a person uses that you couldn't give a reader for, and ask about each, one at a time, with a set of like files asked about once: a line (the user says who uses it and when), a move, or deletion. Act only on the user's answer.

5. **Settle the decisions kept in the project's CLAUDE.md.** Where the project uses git, make sure git ignores `temp/` and `queue-attachments/`, and ask the git question from the rules, both parts in one message, for whichever of its two lines is missing. Ask the sync question from the rules if it applies and its line is missing. If the project has no `CLAUDE.md`, create one to hold the lines.

6. **Offer the concise output style.** Look for an `outputStyle` line in the user's `~/.claude/settings.json` and in the project's `.claude/settings.json` and `.claude/settings.local.json`. If any of them has one, the user has already chosen a style: say nothing and go to the next step. Otherwise offer once, in a line or two, to turn on Claude Code's built-in concise style for this project, because replies run longer once a project's rules are loaded. On a yes, add `"outputStyle": "Concise"` to the project's `.claude/settings.local.json`, creating the file if it isn't there and keeping everything else in it, and say that it applies from the next session. On a no, leave it and don't ask again.

7. **Check, then report.** Open `QUEUE.md`, `SPEC.md` and `MAP.md` again and confirm they are whole and in shape. Fix anything that isn't. Then report in a few plain lines: what was converted and from where, what was created empty, what was deleted, and what was left alone. Where the project uses git, offer to commit as the rules say.

8. **Offer to discuss the project.** Ask once whether the user would like to talk through the project itself now: what it is for, what is settled and what comes next. If they say yes, have that conversation, and put what comes out of it in the queue and the spec as it is agreed.
