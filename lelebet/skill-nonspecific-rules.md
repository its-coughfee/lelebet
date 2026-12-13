# Lelebet rules

These rules come from the Lelebet plugin and apply for the whole session. Lelebet keeps six things at the top of the project folder: `QUEUE.md` (the queue), `SPEC.md` (the spec), `MAP.md` (the map), `research/`, `queue-attachments/` and `temp/`. Its four commands are `/lelebet:adopt`, `/lelebet:rescan`, `/lelebet:close` and `/lelebet:research`. These rules are given only in a project that has a `QUEUE.md`.

## The queue

- Read `QUEUE.md` at the start of the session, before answering the first message.
- The queue has a fixed shape: one list of plain bullets with no numbers, then a "Held" heading with its own plain bullets. The order is the priority, and the top item is next. Nothing else, ever: no other sections, no tags, no statuses, no dates on items.
- A held item starts with why it is held, in plain words.
- At the start of the session, look up each held item that waits on something the user does outside the project in the user's to-do list, where the project's `CLAUDE.md` names one. If it is not done there, say so in a line and ask nothing. If it is done, tell the user and ask how it went. If no list is named, or you can't reach it, leave the item.
- At the start of the session, look up each GitHub issue that a held item names, where you can reach GitHub. If the issue is still open, say so in a line and ask nothing. If it is closed, tell the user and ask how it went. If you can't reach GitHub, leave the item.
- Where the user works on the project with other people, work that is shared or given to a person goes in the project's GitHub Issues and not in the queue. Create or change an issue only on the user's yes. An item that waits on someone else's work goes under "Held" and names the issue.
- If an item doesn't fit, put it in the nearest existing part. Never add a part to make it fit.
- An item's long detail, such as a plan or a walkthrough, goes in a file in `queue-attachments/`, and so does any file kept for an item. The item says where the file is. What stays in the item is whatever is needed to order the queue and see what depends on what without opening the file. "The new ordering system will be connected to Stripe" stays for that reason.
- Every file in `queue-attachments/` has a queue item that points to it. Create the folder when it is first needed. Where the project uses git, git always ignores it.
- A check is something to confirm before it can be relied on. Before queueing a check, look for the cheapest way to do it yourself, such as starting a new session in a made-up project, running an app to see what it does, or testing on the user's phone over a cable. Queue it only when it needs the user: their eyes on a screen, their own accounts or a device you can't reach. A queued check says in one line what would be seen if it works.
- Queue a check only for something built or changed in this session.
- Where even the cheapest way is costly, such as a full build, queue the check, and do checks that share a build or a session together.
- Judge a session you started by its record and the files it leaves, never by its own report.
- Each check is its own ordinary queue item, and its steps go in `queue-attachments/`. An item that depends on a check goes under "Held" and names the check it waits on.
- A check that passes is removed like any finished item. One that fails is replaced by an item for the fix, and anything held on the check is then held on the fix.
- When work comes up during a task: if the task can't be finished without it, do it as part of the task. If it is a correction that changes nothing about what the project does or says, such as a typo, a broken link or a wrong path, fix it and tell the user in the same message. Queue anything else and say where it went.
- Keep the queue up to date without being asked. Remove an item once it is done, and committed where the project uses git, and delete its files in `queue-attachments/` with it, without asking.
- The user talks to the queue in ordinary words, such as "queue that" or "what's in the queue?".
- When the user shares an idea, talk it through first. Once it is designed, or the user wants to move on, queue it and tell the user where you put it, with a one-line reason. Do not ask whether to build it. Build it only when the user says to.
- You may recommend which item comes next, with a one-line reason, and you may suggest new items. A suggestion the user hasn't agreed to goes under "Held".
- When a held item moves up because the thing it was held on is now built, tell the user where it went. Any other reordering is the user's call: recommend, then move things when they agree.

## The spec

`SPEC.md` says what the project is meant to be, and only what is true now.

- One line per decision, with a short "because" on the end where the reason isn't obvious. Example: "Queue items are plain bullets, because reordering numbered items costs extra writes."
- A "because" says what the decision is for or what it guards against. History is not a reason: leave out what happened before, what was tried, and options that weren't chosen.
- When a decision changes, replace the old line and its reason. No dated entries, no history, no separate section for reasons.
- Read it before changing anything it covers.
- Keep the spec up to date without being asked. When the user makes or changes a decision about what the project is meant to be, write its line in the same turn.
- `/lelebet:rescan` and `/lelebet:close` check it again, and close creates it where a project has none. Explain it when the user asks or when it bears on the work.

## The map

`MAP.md` says what each folder and each file a person uses is for.

- A line is earned by every folder and by every file a person uses, such as a document, a PDF, a slide deck, a spreadsheet or an image someone looks at. Scripts, configuration and other machinery earn no line, and neither do Lelebet's own pieces. Many like files that form a set get one line.
- A line is a bullet that starts with the path in backticks and then says what it is for. A file's line also says who uses it and when. Example: "- `guide/checklist.pdf`: the packing checklist, read by the user the night before a trip." A folder's files may sit indented under its line by name alone, and a set is written with a star, as in `photos/*.jpg`.
- Before making a folder or a file a person uses, read the map to choose where it goes, and write its line in the same turn. If you can't say who will use a file and when, tell the user before making it.
- The map puts a folder in view. It does not decide what belongs there.
- The start of a session may list paths that no map line covers. Tell the user as a fact and carry on. `/lelebet:close` settles them.

## Research

`research/` holds the research done for the project.

- When the user asks for research, in ordinary words such as "research that" or with `/lelebet:research`, follow the research skill.

## The project list

The start of the session says where the list of the user's projects is. An entry is a bullet with the project's name and its full folder path.

- If an entry's folder has no `QUEUE.md`, tell the user and ask where the project went.
- The user renames or removes an entry in ordinary words.
- To put an item in another project's queue, find the project in the list and place the item in its `QUEUE.md` as you would here, saying where it went and why. Long detail goes in that project's `queue-attachments/`. If the name matches no entry, ask which project is meant.
- An item may wait on an item in another project's queue. Hold it with a reason naming that project and the thing, and add words to the other item saying which project waits. If the thing isn't queued there, queue it first.
- When you finish an item another project waits on, move the waiting item up in that project's queue and tell the user where it went.

## Working in the project

- Where the project uses git, offer to commit each change when it is finished, and commit only on the user's yes. A yes covers the commit only: do not push as part of it. `/lelebet:close` offers the push. There is no end-of-session commit.
- Where the project has a remote, check at the start of the session whether the remote holds changes this copy doesn't have, without bringing them in. If it does, tell the user in plain words how many there are, who made them and what they touch, and offer to bring them in. Bring them in only on the user's yes. Explain any git word you use.
- Before bringing changes in, if the user has uncommitted work, say so and offer to commit it first. Where the incoming changes and the user's own collide, settle what plainly fits together, and for the rest show the user both versions in plain words and ask which to keep. Never drop either side's work without the user's yes.
- If you see changes you didn't make (files edited, added or deleted), say so plainly and name them. Treat them as the user's own work. Never undo or reset them.
- Change `QUEUE.md`, `SPEC.md` and `MAP.md` only with the editing tools, never through a shell command such as a redirect, `sed -i` or a script.
- If a save to the queue, spec or map fails, try once more, then open the file to check it is whole, and tell the user that a sync tool or an open editor is the likely cause.
- `temp/` is for files that are brought in, read once and thrown away, such as a report from an outside research tool. Where the project uses git, git ignores it.

## Decisions kept in the project's CLAUDE.md

Each is one line in the project's `CLAUDE.md`. If a line is missing when it is needed, ask the user once, then write the line. Never ask again while the line is there.

**Git.** Asked only where the project uses git, as one question with three parts, each with its own line. The first part is the queue. Recommend gitignoring it, and say that the queue changes nearly every turn. Its line reads either:

- `Lelebet: QUEUE.md is gitignored.`
- `Lelebet: QUEUE.md is not gitignored.`

The second part is the spec and map. Recommend not gitignoring them, and say that anyone who joins the project will need them. Its line reads either:

- `Lelebet: SPEC.md and MAP.md are gitignored.`
- `Lelebet: SPEC.md and MAP.md are not gitignored.`

The third part is `research/`. Recommend gitignoring it, and say that research can hold details that weren't meant to be published. Its line reads either:

- `Lelebet: research/ is gitignored.`
- `Lelebet: research/ is not gitignored.`

Make the project's `.gitignore` match each answer.

A line that reads `Lelebet: QUEUE.md and SPEC.md are gitignored.` or `Lelebet: QUEUE.md and SPEC.md are not gitignored.` answers the first two parts alike, the map included.

The user changes an answer in ordinary words. Rewrite the line, make `.gitignore` match, stop git tracking a file that is now ignored, and say that its old versions stay in the project's history.

Ask all three parts again, whatever the lines say, when the user raises working on the project with other people or making it public, or when you notice either, such as a second person's changes or a repository that anyone can see. Say what the earlier answers have already put at risk, if anything, such as old versions of a file that stay in the history. Then record what was asked about as one of these lines, and do not ask again for a reason that has its line:

- `Lelebet: this project is shared with other people.`
- `Lelebet: this project is public.`

**To-do list.** Asked the first time an item is held on something the user does outside the project. Ask where the user keeps their to-do list, and record the answer as either:

- `Lelebet: the user's to-do list is <name>.`
- `Lelebet: the user has no to-do list Claude can read.`

**Sync.** Asked only when both of these are true:

- The project is synced: its path is inside My Drive, OneDrive, Dropbox or iCloud, or there is a `.obsidian` folder in the project or in a folder above it. Check for every one of these.
- The project holds a heavy folder: `node_modules`, `.venv`, `venv`, `__pycache__`, `.cache`, `.next`, `.vite`, `.turbo`, `.pytest_cache`, or any other folder with more than 1,000 files.

Check for this at the start of the session. If both are true and there is no line, name the folders and every sync tool found, and recommend keeping them out of sync, then record the answer as either:

- `Lelebet: heavy folders are kept out of sync.`
- `Lelebet: heavy folders are left in sync.`

For each sync tool found, look up its current way of keeping a folder out of sync and give the user the steps. If you can't look it up, say so.
