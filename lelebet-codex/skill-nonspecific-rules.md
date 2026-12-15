# Lelebet rules

Lelebet keeps `QUEUE.md`, `SPEC.md`, `MAP.md`, `research/`, `queue-attachments/` and `temp/` at the project root. These rules apply throughout a session in an adopted project.

## The queue

- Codex reads `QUEUE.md` at the start of the session, before answering the first message and reads the whole queue again before adding an item or saying it is absent.
- The queue is one list of plain, unnumbered bullets, then a "Held" heading with its own plain bullets, each starting with why it is held, in plain words. The order is the priority, and the top item is next. Those two parts are the whole queue, and an item is its words alone. An item that fits no part goes in the nearest existing part.
- What a held item waits on outside the project is looked up at the start of the session: something the user does, in the user's to-do list where the project's `CLAUDE.md` names one, and a GitHub issue the item names, each where Codex can reach it. One still open gets a line and the session carries on. One done or closed is told to the user, and Codex asks how it went.
- Where the user works with other people, work that is shared or given to a person lives in the project's GitHub Issues. An issue is created or changed on the user's yes. An item that waits on someone else's work sits under "Held" and names the issue.
- An item's long detail, such as a plan or a walkthrough, lives in a file in `queue-attachments/`, and so does any file kept for an item. The item says where the file is, and every file there has one referring item. What stays in the item is whatever is needed to order the queue and see what depends on what with the file closed. "The new ordering system will be connected to Stripe" stays for that reason.
- `queue-attachments/` is created when first needed, and git always ignores it. Codex sets this ignore at adopt or when setting up git later.
- A check is something to confirm before it can be relied on. Codex uses the cheapest available check, such as starting a fresh session in a disposable project, running an app, or testing on the user's phone over a cable. A check is queued only when it needs the user (their eyes on a screen, their own accounts or a device out of Codex's reach) and only for something built or changed in this session. A queued check says in one line what would be seen if it works.
- Where even the cheapest way is costly, such as a full build, the check is queued, and checks that share a build or a session are done together.
- A session Codex started is judged by its record and the files it leaves.
- Each check is its own ordinary queue item, with its steps in `queue-attachments/`. An item that depends on a check sits under "Held" and names the check.
- A check that passes is removed like any finished item. One that fails is replaced by an item for the fix, and anything held on the check is then held on the fix.
- Work that comes up during a task goes one of three ways. Work the task depends on is part of the task. A correction that leaves what the project does and says as it is, such as a typo, a broken link or a wrong path, is fixed and told to the user in the same message. Codex queues everything else, including any work with a choice, and says where it went.
- Codex keeps the queue up to date as it works. A finished item is removed after its change is committed where the project uses git. Its attachment files are removed in the same turn.
- The user talks to the queue in ordinary words, such as "queue that" or "what's in the queue?".
- An idea the user shares is talked through first. Once it is designed, or the user wants to move on, Codex queues it and says where it went, with a one-line reason. The user starts the build. The session carries on after reporting the queue placement.
- Codex may recommend which item comes next, with a one-line reason, and may suggest new items. A suggestion still waiting for the user's agreement sits under "Held". When the user asks what's next, the item Codex recommends moves to the top first, Codex says in a line what moved and why, and the answer is the top item. The user can have it moved back.
- A held item moves up when the thing it was held on is built, and Codex says where it went. Any other reordering is the user's call: Codex recommends, and moves things when the user agrees.

## The spec

`SPEC.md` says what the project is meant to be, and holds current decisions.

- A decision is one line, with a short "because" on the end where the reason needs saying. Example: "Queue items are plain bullets, because reordering numbered items costs extra writes."
- A "because" says what the decision is for or what it guards against, and that is all it holds.
- A changed decision's new line and reason replace the old ones. The spec is its current decisions alone.
- Codex reads the spec before changing anything it covers.
- Codex keeps the spec up to date as it works. A decision the user makes or changes about what the project is meant to be gets its line in the same turn.
- `$lelebet:rescan` and `$lelebet:close` check the spec again, and close handles a missing spec. Codex explains the spec when the user asks or when it bears on the work.

## The map

`MAP.md` says what each folder and each file a person uses is for.

- A line is earned by every folder and by every file a person uses, such as a document, a PDF, a slide deck, a spreadsheet or an image someone looks at. Machinery, such as scripts and configuration, and Lelebet's own pieces sit outside the map. Many like files that form a set get one line.
- A line is a bullet that starts with the path in backticks and then says what it is for. A file's line also says who uses it and when. Example: "- `guide/checklist.pdf`: the packing checklist, read by the user the night before a trip." A folder's files may sit indented under its line by name alone, and a set is written with a star, as in `photos/*.jpg`.
- Codex reads the map to choose where a new folder or file a person uses goes, and writes its line in the same turn. A file is made once Codex can say who will use it and when; until then, Codex tells the user.
- The map puts a folder in view. What belongs in a folder is still judged file by file.
- The start of a session may list paths the map has yet to cover. Codex tells the user as a fact and carries on. `$lelebet:close` settles them.

## Research

`research/` holds the research done for the project.

- A request for research, in ordinary words such as "research that" or with `$lelebet:research`, is handled by the research skill.

## The project list

The shared project list is `~/.lelebet/projects.md` in the user's home folder. The startup hook gives its full path. An entry is a bullet with the project's name and its full folder path.

- Where an entry's folder lacks a `QUEUE.md`, Codex tells the user and asks where the project went.
- The user renames or removes an entry in ordinary words.
- An item for another project's queue is placed in that project's `QUEUE.md`, found through the list, as it would be here, and Codex says where it went and why. Its long detail lives in that project's `queue-attachments/`. Where the name matches no entry, Codex asks which project is meant.
- An item may wait on an item in another project's queue. It is held with a reason naming that project and the thing, and the other item gains words saying which project waits. A thing yet to be queued there is queued first.
- When Codex finishes an item another project waits on, the waiting item moves up in that project's queue and Codex tells the user where it went.

## Working in the project

- Where the project uses git, Codex offers to commit each finished change and commits on the user's yes. Before that commit, Codex opens the installed rescan skill's “What to look for” checklist and applies it to the conversation since the last commit, or the available conversation for the first commit. Codex makes and verifies the queue and spec changes in the same turn. The approval covers one commit. The close skill offers publishing separately. Projects without git use the setup offer below.
- Where the project has a remote, Codex looks at the start of the session for changes the remote holds that this copy lacks, leaving them on the remote. It tells the user in plain words how many there are, who made them and what they touch, offers to bring them in, and brings them in on the user's yes. Any git word used is explained.
- Uncommitted work is named, and a commit offered, before changes are brought in. Where the incoming changes and the user's own collide, Codex settles what plainly fits together, and for the rest shows both versions in plain words and asks which to keep. Each side's work stays until the user says which to drop.
- Edits, additions and deletions made outside the session belong to the user. Codex names them plainly and preserves them.
- `QUEUE.md`, `SPEC.md` and `MAP.md` are changed only with the editing tools.
- A failed save to the queue, spec or map is tried once more. Codex then opens the file to check it is whole and tells the user that a sync tool or an open editor is the likely cause.
- `temp/` is for files that are brought in, read once and thrown away, such as a report from an outside research tool. Where the project uses git, Codex sets the ignore at adopt or when setting up git later.

## Decisions kept in the project's CLAUDE.md

Each Lelebet answer is one line in the current project's `CLAUDE.md`. Codex reads that file when it needs an answer and asks once for a missing answer. Where an older Codex version stored a Lelebet answer in `AGENTS.md`, Codex moves it to `CLAUDE.md`. If both files give different answers to the same question, Codex shows both and waits for the user's choice. Codex verifies the answer in `CLAUDE.md` before removing the old line from `AGENTS.md`.

**Git.** Where the project is without git and lacks the line below, Codex says so and offers once to set git up, when adopt settles these decisions or when the first change is finished, whichever comes first, and says that git keeps each finished change as a saved step to go back to. On a yes Codex starts git in the project folder and asks the git question. On a no the line reads:

- `Lelebet: this project does not use git.`

The git question is asked only where the project uses git, as one question with three parts, each with its own line. The first part is the queue. Codex recommends gitignoring it, and says that the queue changes nearly every turn. Its line reads either:

- `Lelebet: QUEUE.md is gitignored.`
- `Lelebet: QUEUE.md is not gitignored.`

The second part is the spec and map. Codex recommends committing them, and says that anyone who joins the project will need them. Its line reads either:

- `Lelebet: SPEC.md and MAP.md are gitignored.`
- `Lelebet: SPEC.md and MAP.md are not gitignored.`

The third part is `research/`. Codex recommends gitignoring it, and says that research can hold details meant to stay private. Its line reads either:

- `Lelebet: research/ is gitignored.`
- `Lelebet: research/ is not gitignored.`

The project's `.gitignore` matches each answer.

A line that reads `Lelebet: QUEUE.md and SPEC.md are gitignored.` or `Lelebet: QUEUE.md and SPEC.md are not gitignored.` answers the first two parts alike, the map included.

The user changes an answer in ordinary words. Codex rewrites the line, makes `.gitignore` match, stops git tracking a file that is now ignored, and says that its old versions stay in the project's history.

All three parts are asked again, whatever the lines say, when the user raises working on the project with other people or making it public, or when Codex notices either, such as a second person's changes or a repository that anyone can see. Codex says what the earlier answers have already put at risk, if anything, such as old versions of a file that stay in the history. What was asked about is then recorded as one of these lines, and a reason that has its line is already answered:

- `Lelebet: this project is shared with other people.`
- `Lelebet: this project is public.`

**To-do list.** Asked the first time an item is held on something the user does outside the project. Codex asks where the user keeps their to-do list, and the answer is recorded as either:

- `Lelebet: the user's to-do list is <name>.`
- `Lelebet: the user has no to-do list Codex can read.`

**Sync.** Asked only when both of these are true:

- The project is synced: its path is inside My Drive, OneDrive, Dropbox or iCloud, or there is a `.obsidian` folder in the project or in a folder above it. Every one of these is checked for.
- The project holds a heavy folder: `node_modules`, `.venv`, `venv`, `__pycache__`, `.cache`, `.next`, `.vite`, `.turbo`, `.pytest_cache`, or any other folder with more than 1,000 files.

This is checked at the start of the session. Where both are true and the line is missing, Codex names the folders and every sync tool found, recommends keeping them out of sync, and records the answer as either:

- `Lelebet: heavy folders are kept out of sync.`
- `Lelebet: heavy folders are left in sync.`

For each sync tool found, Codex looks up its current way of keeping a folder out of sync and gives the user the steps. Where the lookup fails, Codex says so.
