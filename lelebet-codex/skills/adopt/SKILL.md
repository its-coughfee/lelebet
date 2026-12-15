---
name: adopt
description: Set a project up for Lelebet. Finds anything that already does the job of the queue, spec, map, research folder or temp folder, offers to convert it, and puts empty ones where nothing was found. Works in a full project or an empty one.
---

# Adopt

Set this project up with Lelebet's six pieces: `QUEUE.md`, `SPEC.md`, `MAP.md`, `research/`, `queue-attachments/` and `temp/`, all at the top of the project folder. Do the steps in order.

Read `../../skill-nonspecific-rules.md` relative to this installed skill before starting. Those rules apply for the session. Each conversion, move and deletion needs a separate yes.

1. **Look at what is already here.** For each piece, check whether it exists, and if not, hunt for something that does the same job:
   - The queue: a to-do, tasks, backlog, roadmap or "next steps" file, or a section like that inside `AGENTS.md`, the README or a notes file. A `QUEUE.md` in another shape counts as something to convert.
   - The spec: a design, decisions, requirements or architecture file, a folder of decision records, or sections of `AGENTS.md` or the README that say what the project is meant to be and why.
   - The map: a file that says what the project's folders and files are for, such as a `MAP.md` in another shape or a section about the project's structure in the README.
   - `research/`: a folder or files that hold research already done for the project, such as `docs/research`, `notes` or saved reports.
   - `queue-attachments/`: a new folder when missing.
   - `temp/`: a folder such as `tmp`, `scratch`, `inbox` or `drafts` that holds files brought in to be read once.

   If the project is empty, or nothing resembling a piece turns up, that piece is simply "nothing found".

2. **Report what you found, piece by piece.** For each piece, say in one line what you found and where, or that nothing was found. Where something can be converted, say what converting would do to it, including anything that won't fit and where that would go instead. Then offer the conversions, one piece at a time, and wait for the answer to each.

3. **Convert what the user says yes to.**
   - The queue: rewrite the items as plain bullets in the fixed shape, in the order the source gave them. An item with a status, tag or date keeps only its words. An item's long detail, such as a walkthrough or a plan, moves as it is into a file in `queue-attachments/`, and the item says where the file is and keeps what the rules say must stay in it. An item that was blocked, waiting or only an idea goes under "Held". Leave out items the source marks as done.
   - The spec: write its lines as the rules say, with a "because" only where the source gives a reason. Every line comes from what is written down.
   - The map: rewrite it as lines in the map's shape, keeping what the source says each folder or file is for and who uses it and when. Leave out lines for machinery and for Lelebet's own pieces.
   - `research/`: move the files across as they are. Where a file lacks a date, add the date the file was last changed.
   - `temp/`: move the files across.

   After converting a piece, leave its source where it is and ask once whether to delete it. If the source is the target `QUEUE.md`, present the in-place conflict before changing it and wait for the user to decide how to preserve the source. Where the source is a section inside a file that has other content, offer to remove just that section. Delete only on the user's yes.

4. **Put empty pieces where nothing was found or the user said no.** Create `QUEUE.md` with its "Queue" heading and its "Held" heading and no items, `SPEC.md` with a heading and no lines, and empty `research/`, `queue-attachments/` and `temp/` folders. Tell the user in a line or two what each is for.

   A project that has folders or files always gets a map with lines. Where the map is missing, write `MAP.md` from the tree as the rules describe, using only what the project's own files show. Then name the files a person uses that you couldn't give a reader for, and ask about each, one at a time, with a set of like files asked about once: a line (the user says who uses it and when), a move, or deletion. Act only on the user's answer.

5. **Settle the decisions kept in the project's CLAUDE.md.** Apply the rules for the git setup offer, the git question and the sync question. Create `CLAUDE.md` when an answer needs a home.

6. **Add the project to the project list.** Use the shared project list from the Lelebet rules. If an entry for this folder is already there, continue. Otherwise ask its name, offering the folder name, and add one bullet with the name and the full folder path in backticks. Create the list when missing. If you can't open, create, or update the shared list, tell the user the project wasn't added to it. Keep the project files already set up and continue with the remaining adopt steps.

7. **Check, then report.** Open `QUEUE.md`, `SPEC.md` and `MAP.md` again and confirm they are whole and in shape. Fix anything that isn't. Then report in a few plain lines: what was converted and from where, what was created empty, what was deleted, and what was left alone. Where the project uses git, offer to commit as the rules say.

8. **Offer to discuss the project.** Ask once whether the user would like to talk through the project itself now: what it is for, what is settled and what comes next. If they say yes, have that conversation, and put what comes out of it in the queue and the spec as it is agreed.
