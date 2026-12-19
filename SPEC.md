# Lelebet spec

## What it is

- Lelebet is a very simple Claude Code plugin that keeps a project's queue, spec and map trustworthy, because Claude otherwise keeps adding sections, statuses and categories until the queue is hard to read and trust, and keeps making files nobody uses.
- It is a heavier workflow cut down to one rules file, one session-start hook and four commands: adopt, rescan, close and research.
- The name is Lelebet, Solomon Islands Pijin for "a little bit", because it suits how simple the setup is.
- The rules live in the plugin and not in each project's CLAUDE.md, because a copy per project is what the plugin replaces.
- There is no process skill, plan skill, build skill or logging, because those are where a workflow gets heavy.
- Nothing in it needs Python or any other installed runtime, so anyone who can run Claude Code can run it; a shell script is allowed, because the hook already runs in a shell.
- In each project Lelebet keeps `QUEUE.md`, `SPEC.md`, `MAP.md`, `research/`, `queue-attachments/` and `temp/` at the top of the project folder.
- The project list is at `~/.lelebet/projects.md` in the user's home folder, outside the plugin and every repository, because there it survives plugin updates and any other tool the user runs can read it.
- An entry in that list is one bullet holding the project's name and its full folder path, and nothing else, because whether a project is adopted shows from its own files. The name is what the user calls the project, which need not be the folder's name.
- Adopt writes the project's entry, asking the user what they call the project. Rescan and close each check that the project they are run in has an entry with the right path, and add or correct it, so a moved folder's entry is fixed without a command of its own.
- When Claude follows an entry and finds no `QUEUE.md` there, it tells the user and asks where the project went.
- The user renames or removes an entry in ordinary words.
- The session-start hook prints the list's path on a line of its own, and adopt, rescan and close use that same path.
- Lelebet is written for any user, not only its author, and research is part of it and not a separate plugin, so there is one thing to install.
- Lelebet is the author's own working setup, published as a worked example, and the author teaches the ideas in it. It serves two kinds of people. Those who can build their own setup take ideas from it, because they would rather build their own than learn someone else's system. Those who can't build their own yet use it as somewhere to start: they clone or install it as it is and ask Claude about it as they go.

## The rules file and hook

- The rules file is named `skill-nonspecific-rules.md` and holds only rules that belong to no single skill, so a rule one skill owns is written in that skill and the rules file doesn't become the home for everything.
- A session-start hook tells Claude, at the start of every session in an adopted project, to read `skill-nonspecific-rules.md` before answering the first message, and gives the file's path, because a skill only applies when its command is run and these rules apply all session.
- The hook points to the rules file and does not print it, because Claude Code cuts a hook's output past 10,000 characters to a short preview without a warning, and a printed rules file would have no room to grow.
- A session whose permission mode is set to ask is asked to allow the read of the rules file at its start, and this is left as it is, because nearly all users run in auto mode and the other ways cost every user something.
- A project counts as adopted when it has a `QUEUE.md` and its `CLAUDE.md` holds a git answer, meaning the line saying whether the queue is gitignored or the line saying the project doesn't use git, because adopt always settles that answer, other workflows also keep a `QUEUE.md`, and a project never asked the git question can publish its queue and spec unasked.
- Where a project has a `QUEUE.md` and no git answer, the hook names what is missing and points to adopt, and the rules aren't given, so a half-finished setup is seen at the start of a session.
- The hook points to the rules only in an adopted project, so Lelebet can be installed for every project, costs nothing in one that hasn't been adopted, and adopt is the one way in.
- A user stops Lelebet in a project by removing its `QUEUE.md`, or switches the plugin off there with `"lelebet@lelebet": false` in the project's settings.
- Rescan, close and research stop in a project that isn't adopted, name what is missing and point to adopt, and adopt reads the rules file itself, because an unadopted project wasn't pointed to the rules.
- The rules file is short, because it is read in every session.
- The map check's list is cut off at about 1,200 characters with a count of the rest, so the hook's output stays far under the size Claude Code cuts at.
- The same hook runs `hooks/check-map.sh` after those lines, which lists the paths no map line covers.
- Claude reads the queue at the start of the session, before answering the first message.
- Claude reads the whole queue again before it adds an item or says something isn't in it, because another session, or another tool the user runs in the same project, can change the queue after the one read at the start.
- A project has one queue however many tools work in it, because the queue is the user's list of upcoming work and two lists would leave the order between them in the user's head.
- Claude keeps the queue up to date without being asked, because the queue exists so the user never has to hold upcoming work in their head or record it before they can talk.
- Work that comes up during a task is done if the task can't be finished without it, fixed and reported if it is a correction that changes nothing about what the project does or says, and queued otherwise, because without a test Claude either lets small things fall through or builds what wasn't asked for. Anything with a choice in it is queued however small it is, because the choice is the user's.
- The user talks to the queue in ordinary words, such as "queue that".
- When the user shares an idea, Claude talks it through first, then queues it and says where it put it, and builds it only when the user says to; it does not ask whether to build, because the user rarely has the queue in view and may have another idea to share before anything is built.
- The README's habits include asking "what's next?", because Claude doesn't offer to build and that question is how the next piece of work starts.
- Claude may recommend what comes next with a one-line reason and may suggest items; suggestions the user hasn't agreed to go under "Held".
- When a held item moves up because the thing it waited on is built, Claude says where it went.
- When the user asks what's next, Claude first puts the item it would recommend at the top, says what moved and why in a line, and then answers with the top item, so the answer is never one item by the order and another by Claude's advice. It moves without asking, as it does when it places a new item, and the user can say to put it back. Any other reordering is the user's call.
- When Claude sees changes it didn't make, it names them, treats them as the user's own and never undoes them, because the user may not know about the change.
- Claude changes the queue, spec and map only with the editing tools, never through a shell command, because a shell can hold a stale view of a synced file and silently overwrite it.
- If a save to the queue, spec or map fails, Claude tries once more, checks the file is whole, and says a sync tool or open editor is the likely cause.
- There is no hook that checks after every reply that a claimed write happened, because it would be heavier than anything else in Lelebet; the re-read step in rescan and close is the lighter version.

## The queue

- The queue is one list of plain bullets plus "Held", and nothing else, ever: no other sections, tags, statuses or dates.
- The order is the priority and the top item is next.
- Queue items are plain bullets with no numbers, because reordering numbered items costs extra writes and the queue is written for Claude to read.
- A held item starts with why it is held, in plain words; that reason is the only free-form part of the queue.
- An item that doesn't fit goes in the nearest existing part, because adding a part to make it fit is how queues grow.
- An item's long detail, such as a plan or a walkthrough, and any file kept for an item live in `queue-attachments/`, and the item says where the file is, so the queue stays short enough to take in at one read.
- What stays in a queue item is given as a purpose and not as a list of contents: whatever Claude needs to order the queue and see what depends on what without opening the file. A list of contents has no clear edge, so the item would grow back.
- A check, meaning something to confirm before it can be relied on, is an ordinary queue item and not a file or a part of its own, because a new idea that depends on a check is only seen against it if the check is in the queue Claude reads every session.
- Each check is its own item, and its steps go in `queue-attachments/` under the same test as any other item's detail, so checks don't collect into one item that grows.
- An item that depends on a check sits under "Held" and names the check it waits on.
- At the start of a session Claude looks up each held item that waits on something the user does outside the project in the user's to-do list, because no session can see that such a thing happened and the item otherwise sits until the user remembers it. Where it is not done Claude says so and asks nothing, so the user is not nagged each session; where it is done Claude says so and asks how it went. With no list named, or one Claude can't reach, the item is left alone.
- Where the user's to-do list is, is one line in the project's `CLAUDE.md`, asked the first time an item is held on something the user does outside the project and not by adopt, because most projects never hold such an item.
- Claude does a check itself wherever it can, and queues one only when it needs the user (their eyes on a screen, their own accounts or a device Claude can't reach), because a check that waits on the user for no reason is work handed back to them. A queued check says in one line what would be seen if it works.
- The rule names three ways of doing a check, starting a new session in a made-up project, running an app and testing on the user's phone over a cable, because Claude otherwise reads "needs a new session" as "needs the user" and queues it. They name things to do and not tools, so the rule holds wherever Claude runs.
- Claude looks for the cheapest way of doing a check, because permission to check for itself is otherwise taken as permission to use the first way that comes to mind, however costly.
- Where even the cheapest way is costly, such as a full build, the check is queued and checks that share a build or a session are done together, so one build serves several checks and the user decides when it is spent.
- Claude judges a session it started by its record and the files it leaves, never by its own report, because a started session that says all is well proves nothing.
- A check that passes is removed like any finished item; one that fails is replaced by an item for the fix, and anything held on the check is then held on the fix. No record of passed checks is kept, because the queue holds only upcoming work.
- A check is queued only for something built or changed in the session that queues it, because with no record of passed checks a later session can't tell what was already confirmed and would queue it again. A later session that doubts something tests it itself, or queues a fix if it sees it go wrong.
- `queue-attachments/` is its own folder at the top of the project and not part of `temp/`, because a folder named temp reads as safe to delete to anyone who hasn't seen the rules.
- It is one folder for plans and every other kept file, because they are all treated the same way.
- The name `queue-attachments/` says that every file in it must be pointed to from the queue.
- Git always ignores `queue-attachments/`, with no question asked, so a plan can't be published through a missed answer.
- From a session in one project, the user can have an item put in another project's queue. Claude opens that queue, places the item in the order as it would in its own project, and says where it went with a one-line reason; the item is a plain bullet with no label saying where it came from, so the queue's shape gains nothing.
- Claude writes an item to another project's queue without a question of Lelebet's own, because Claude Code already asks permission for a change outside the session's folder and shows the change. It asks only when the name the user gave matches no entry in the project list, and never guesses the project.
- An item can wait on an item in another project's queue. The waiting item sits under "Held" with a reason that names the other project and the thing, and the item waited on has words added saying which project waits on it, so the item itself says who to tell and no queue has to be searched.
- When Claude finishes an item that says another project waits on it, it opens that project's queue, moves the waiting item up and tells the user where it went.
- A wait is always on a queue item; if the thing isn't in the other project's queue yet, Claude queues it there first, so there is an item to carry the words.
- The long detail of an item put in another project's queue is written to that project's `queue-attachments/`, because the session that does the work will be in that project.
- When an item is finished and removed, its files in `queue-attachments/` are deleted with it, without a question, so a finished plan doesn't wait for close to be cleared.

## The map

- `MAP.md` gives one line to every folder and every file a person uses, saying what it is for, and for a file who uses it and when, so a file nobody uses is caught when it is made and not weeks later.
- Claude reads the map to choose where a new folder or file goes and writes its line in the same turn, so a folder the session never opened is still in view.
- If Claude can't say who will use a file and when, it tells the user before making the file.
- Scripts, configuration and other machinery get no line, and a set of like files gets one line, so the map stays short.
- A line starts with the path in backticks, because that is what the shell script reads to tell which paths are covered.
- The map puts a folder in view; it does not decide what belongs there.
- The start of each session lists the paths no map line covers, as a fact and not a verdict, because files otherwise pile up unseen between closes.
- The check looks at each top folder and at each document, image or spreadsheet, and skips Lelebet's own pieces, the project's `CLAUDE.md`, anything git ignores and anything whose name starts with a dot.
- Close asks about each uncovered path, one at a time: a line, a move or deletion; a no leaves it, and it is listed again next session.
- Close writes the map from the tree where a project has none, and adopt does the same, so a project adopted before the map existed gains one without a separate command.
- Close corrects the map's lines where the session added, renamed or removed a folder or a file a person uses.
- `MAP.md` follows the gitignore answer given for the spec, so the map has no question of its own.
- The map does not mark which files are co-written and does not say which repository holds a folder, because Lelebet has no build process and no two-repository layout.

## The spec

- Every project gets a spec by default, because offering one would mean asking in every session.
- The spec says only what is true now: one line per decision, with a short "because" where the reason isn't obvious, so a later session doesn't undo a deliberate decision.
- A "because" says what the decision is for or what it guards against; what happened before, what was tried and options that weren't chosen are history and stay out.
- A changed decision replaces the old line; there are no dated entries, no history and no separate section for reasons.
- Claude writes the spec line when the user makes or changes a decision, as it does for the queue and the map, because a spec updated only at close depends on the user remembering to run close; rescan and close look again as a double-check.
- A spec line is written when the decision is made and not when it is built, so a settled design has a home before the build and a later session can't undo it; an idea that isn't settled goes in the queue alone.
- The spec carries no mark for what is built: a decision with a queue item behind it is not yet built, so the queue already says so.
- If a project has no spec, close creates one without asking from decisions already written in the project's files or made in the session, because a project can already hold decisions before its first new one.
- Close never guesses at a decision nobody stated, and creates no spec if nothing is settled.
- The first time close creates a spec, it tells the user in a line or two that Lelebet keeps one and what it is for.

## Adopt

- Adopt sets a project up for Lelebet and works in a full project or an empty one.
- Adopt hunts for anything that already does the job of the queue, spec, map or temp folder and offers to convert it, one piece at a time, because a project that already has a to-do file or design document shouldn't lose it or end up with two.
- Adopt also hunts for research already done and offers to move it into `research/` as it is, without rewriting it.
- Adopt converts, moves and deletes nothing without the user's yes, and leaves a converted source in place until the user agrees to delete it.
- Where nothing is found, or the user says no, adopt puts an empty queue, spec, `research/`, `queue-attachments/` and `temp/` in place; this is the one case where a spec is created with nothing in it.
- When adopt converts a queue, an item's long detail moves as it is into a file in `queue-attachments/` and the item points to it, so converting loses nothing.
- Adopt offers the concise output style once and, on a yes, writes `"outputStyle": "Concise"` to the project's `.claude/settings.local.json`, because replies run longer once a project's rules are loaded; if a style is already set at any level, adopt says nothing.
- The plugin does not force an output style, because that would override the user's own choice.
- Adopt finishes by offering once to talk through the project itself, because an empty or freshly converted project is the natural moment to fill the queue and spec.

## Rescan

- Rescan is its own command and not only a step in close, because it is useful to run before /compact.
- The rescan command, the rescan step in close and the rescan at a commit look for the same things, because a rescan that looks for less misses what the others would catch, and the user can't tell which one ran short.
- Each of the three looks back only as far as the last rescan of any of the three that is still in view, and over the whole conversation where there is none.
- Close keeps its rescan step now that each commit has one, because it covers what was said since the last commit. The list of things to look for is written once, in the rescan skill, and close and the rescan at a commit read it from there, so the three can't drift apart.
- A rescan also looks for a decision the user made or changed that the spec doesn't say yet, and for a reason the user gave that its decision's line doesn't carry, because both drop out of view at /compact just as unqueued work does.
- A rescan takes only a reason the user said and only one that belongs to a decision, because an inferred reason is a guess and a wish for how the project should feel is not a decision.
- Rescan moves an item above "Held" down to "Held" when its own words say it is waiting or shouldn't be done yet, because the top item is read as next and an item that can't be done there makes the order untrustworthy.
- Rescan may warn but never gives an all-clear.
- Rescan and close report with a fixed sentence, word for word, because a paraphrase can drift into saying something untrue.
- The last step of both rescan and close is to open the files it changed again (the queue and spec for rescan; the queue, spec and map for close) and confirm each change is there before reporting, because Claude can report filing something without writing it.

## Close

- Close runs the rescan first, which covers the queue and the spec, then looks at what changed, creates the spec where there is none, updates the map and the project's CLAUDE.md, and makes the final queue moves, so a new session can start from the queue, spec and map alone.
- Commits happen per change, so close names uncommitted work and leaves it for the user's yes.
- Claude offers to commit each finished change and commits only on the user's yes, because the user might not have finished the thought and an early commit is an unnecessary one.
- When the user says yes to a commit, Claude also looks back over the conversation since the last rescan for the same things rescan looks for, and makes those queue and spec changes in the same turn, because a user may clear the session straight after a commit without running close, and the rescan is the one part of close that can't be done later.
- A yes to a commit offer covers the commit only; where the project has a remote, close offers once to push the unpushed commits, so publishing is asked about once a session and not after every change.
- Close fixes queue items that point at files since renamed or moved.
- Close deletes, without a question, any file in `queue-attachments/` that no queue item points to where it can see the file's item was finished. Where it can't tell, it names the file and asks whether it needs an item or can be deleted, because the file may be a plan whose item was never written, and so the folder can't become a second list of upcoming work.
- Close lists what is in `temp/` with dates and offers once to clear it; a file the user edited is deleted only on their yes to that file.
- When the project is synced, close offers to delete folders that tools rebuild on their own (`node_modules`, `.venv`, `venv`, `__pycache__`, `.cache`, `.next`, `.vite`, `.turbo`, `.pytest_cache`), because such folders can hold most of a synced folder's files and stop the sync working.
- For any other folder with more than 1,000 files, close names it and its count and never offers to delete it, because `build`, `dist` and `out` may hold the user's own work and `.git` must never be deleted.
- Close does not warn about unmerged work on a worktree branch, because that has nothing to do with the queue or spec and the app already warns.

## Research

- Research is kept in `research/`, one file per question, so the same question isn't researched twice.
- When research is asked for, by the command or in ordinary words, Claude looks in `research/` first and offers new research only where the answer is missing, inconclusive or possibly out of date.
- The research skill can be started by Claude itself, unlike the other three, because the user asks for research in ordinary words.
- The research skill's header carries the hint `[your question]`, shown after the command name as the user types it, so the user sees the question can go on the same line. The other three skills have no hint, because they take nothing after the command.
- Before offering research, Claude sharpens the question if it could be more complete.
- Claude offers three routes and recommends one: a brief for an outside agent, subagents with a recommended model, or planned web searches in the session.
- The brief for an outside agent stands entirely on its own and names no Claude features, because the user may paste it into Gemini or any other tool.
- A report from an outside agent comes back pasted in or as a file in `temp/`.
- Research files carry a date, unlike queue items, because the date is how Claude judges whether an answer may be stale.
- New research on a question rewrites that question's file and does not add a second one, and the folder has no subfolders or index, so it doesn't grow parts.
- A finding is not a decision: the spec gets a line only when the user decides something from the research.

## Decisions recorded in a project's CLAUDE.md

- Whether the queue is gitignored, and whether the spec and map are, are the user's decisions, asked as the first two parts of one question and each recorded as its own line in the project's CLAUDE.md, because the queue changes nearly every turn and the spec and map are what a collaborator needs.
- Where a project doesn't use git, Claude says so and offers once to set it up, at adopt or at the first finished change, whichever comes first, because the commit rule applies only where git is in use and a user new to git otherwise never learns that no saved steps are being kept. The offer at the first finished change is there for a project adopted before the offer existed. The commit rule in the rules file points to the offer, because a session that finishes a change reads the commit rule and would otherwise stop at finding no git.
- A no to that offer is recorded as a line in the project's `CLAUDE.md`, like every other one-time answer, so the offer doesn't come back.
- When the question is asked again for collaboration or going public, a line saying the project is shared or public is recorded, so the question isn't asked again every session for the same reason.
- Where the project has a remote, Claude checks at the start of a session, and before close offers a push, whether the remote holds changes this copy doesn't have, says in plain words how many, whose and what they touch, and brings them in only on the user's yes, so a user who knows nothing about pulling is never behind without knowing it.
- Where the project has a remote, the start of a session also says, as a fact, how many commits haven't been pushed, because the push offer comes only from close, and a user who commits and clears without closing would otherwise not know that work is only on their computer.
- Where incoming changes collide with the user's own, Claude settles what plainly fits together and asks about the rest in plain words, and never drops either side's work without the user's yes.
- Claude creates or changes a GitHub issue only on the user's yes, because an issue is published to everyone on the project.
- Whether `research/` is gitignored is the third part of that same question, with its own line; gitignoring is the recommended answer, because research can hold details not meant for publishing.
- Where people collaborate on a project over git, each person keeps their own queue, gitignored, and the spec and map are committed and shared, because a queue changes nearly every turn and would clutter the history and collide between two people's sessions, while collaborators need one picture of what the project is meant to be.
- Work that is shared or assigned to a person is kept in GitHub Issues and not in a queue, because a collaborator could be anyone and may not use Lelebet.
- An item that waits on someone else's work goes under "Held" and names the issue it waits on, as an item waiting on the user's to-do list does, so collaboration adds no part to the queue.
- At the start of a session Claude looks up the GitHub issue a held item waits on, as it does a task in the user's to-do list, and tells the user where it is closed, because otherwise the item waits on something nobody is watching. Where Claude can't reach GitHub, it leaves the item alone.
- The README recommends that everyone on a shared project uses Lelebet, and says it isn't required, because the shared spec and map stay true only if every session keeps them.
- There is no baton or turn-taking between collaborators, because git already lets two people work at once where they change different lines.
- A project adopted before Lelebet kept research is asked the research part the first time research is asked for.
- The git question recommends the same answer with or without collaborators: the queue gitignored, the spec and map committed, so nothing has to change on the day someone joins the project.
- A line written when the queue and spec were asked about together keeps working and is read as the answer for the queue, spec and map alike, and the plugin carries no step to convert it, because only the earliest projects have one. The user changes a project's answer in ordinary words, and Claude then rewrites the line, makes `.gitignore` and git's tracking match, and says that old versions stay in the history.
- When collaboration or going public is raised by the user or noticed by Claude, such as a new remote, a repo made public or a second person's commits, Claude asks the git question again whatever the earlier answer was, and says what the earlier answer has already put at risk, if anything, such as old versions of a committed file that stay in the history, because an answer given for a private project worked on alone doesn't cover one that is shared or public.
- Whether heavy folders are kept out of sync is asked once, only when the project is synced and holds heavy folders, and recorded as one line, so it doesn't become a nag.
- A project counts as synced when its path is inside My Drive, OneDrive, Dropbox or iCloud, or a `.obsidian` folder sits in it or above it.
- Every sync tool found is named, because a project can be synced by more than one tool at once.
- Claude looks up each sync tool's current way of keeping a folder out of sync and says so if it can't; the plugin carries no steps of its own, because a tool's menus change and written steps would go out of date.
- `temp/` is for files brought in, read once and thrown away, and git ignores it where the project uses git.

## Process: how this project writes the plugin

- Product means what Lelebet does in a user's project; process means how this project writes and publishes the plugin's files. Every section above this one is product, and this section and "Packaging" are process, so a rule for writing the plugin isn't read as something Lelebet does for users.
- The rules file and the skills give the reason for a rule only where the rule slips without it, and a reason counts in any wording ("because", "so", "to ensure", "in case"); the reasons for decisions are kept here in the spec. This is process only: the spec Lelebet keeps in a user's project has a "because" on its lines.
- A rule in the shipped files is written as a present-tense fact about the project, main clause first, and not as an order to Claude, because a rule stated as what is so needs no second sentence to add force.
- A rule says what is done. A negative statement stays only where `slips.md` has a slip against it or lists the wording as allowed, because a negative is usually an echo stacked after a rule that was already complete, and a rule that can only be said as what not to do hasn't been worked out. The user allows a negative where it is the shortest clear boundary on what Claude may delete, follow or assure, because a positive rewording of such a boundary runs longer and says less. Such a negative guards against something Claude does by habit; one that only says a retired feature is absent is taken out.
- A new rule is written as a change to a rule already there wherever one exists, and stands alone only when it can't be, because a freestanding rule competes for attention with every other rule and an amendment adds nothing to compete.
- Shortening the shipped files starts with deleting repeats and giving each statement one owner, and rewording comes after, because a repeat costs words in every session and rewording alone saves few.
- The rules for writing rules are a few lines in this project's `CLAUDE.md` and not a file of their own, because nothing announces the moment a rule is being written, so they are followed only where they are always in view, and a separate file of them grows.
- Where Claude should tell the user why it recommends or offers something, the shipped file words that as something to say, so the user still hears the reason.
- `slips.md`, kept in this project only and gitignored, lists each time Claude broke a shipped rule and each reason removed from the shipped files; a rule may carry its reason only where `slips.md` has a slip against it or lists the wording as allowed by the user's decision, so the evidence for keeping a reason and the permission to keep it are one list.
- A pre-push skill, kept in this project's `.claude/skills/pre-push/` and not in the plugin, checks the repo before a push for privacy, agreement with this spec, size, reasons and wording; it reads and reports and edits nothing, so a finding is fixed only by the user's decision.
- The size check reports the word count of the rules file and of each skill, and the change in each since the last push, with no target, because a limit with nothing behind it fires against a rule that was worth its words, and the change is enough for the user to judge each push.
- The agreement check reports a spec decision nothing carries out only when no queue item covers it, because a decision waiting to be built is not a mismatch.
- The pre-push skill also reads the shipped files for negative statements and for rules written as orders, and reports each with a suggested wording as a present-tense statement of what is done; it rewrites none itself, because a reworded rule can change what the rule means.
- The reasons check is a read-through by Claude and not a word search, because a reason can be written without any telltale word.
- The pre-push skill never says the repo is safe to push, because one read can miss something.
- The author reads the shipped files through by hand, keeping their place in `reading-list.md`, a gitignored list of the files' sections with a tick box each, because they want to find their place again without asking Claude.
- A post about Lelebet for the Discord server is queued from this project, in the Coughfee Sippers project's queue, and says whether the author or the bot makes it, because the session here has the context the post needs.

## Packaging

- The plugin lives in the `lelebet` folder and is installed from this folder through a local marketplace file.
- Only the Claude Code version is maintained in this repo, because the author can't test a port to a tool they don't find usable, and because Lelebet assumes a model that already carries the conversation, makes offers and asks questions, and rules to make up for a model that doesn't would make it grow. A port to another tool lives outside the repo and belongs to whoever makes it.
- The plugin's version is raised once per push, when the plugin has changed since the last push, because other people only get what is pushed and a number for every commit would name versions nobody has had.
- The author name is its-coughfee.
- The README's opening, the plugin's description and the GitHub description all say what Lelebet is for, in the same words: it keeps a project's documentation trustworthy so the user can keep planning while they build, for intentional builders. They don't lead with the word "queue", because the queue is the author's own invention and a reader would have to guess what it means.
- The README explains the name with one sentence about the author's childhood in Solomon Islands and a Pijin example sentence, then the parts, the habits and the install steps.
- The README and this spec do not name the workflow Lelebet is cut down from, because that repo is private and a reader couldn't open it; they say only that Lelebet is cut down from a heavier workflow.
- Committed files keep names, emails and full machine paths out, and commits are authored as its-coughfee with the account's GitHub noreply address in its its-coughfee form, set in this repo's own git settings, because the repo is public and the machine's global settings carry another name.
- The folder is a public GitHub repo, `its-coughfee/lelebet`, with this project's own `SPEC.md` and `MAP.md` committed, and its `CLAUDE.md`, `QUEUE.md`, `slips.md`, `.claude/`, `research/`, `queue-attachments/` and `temp/` gitignored.
- The repo is under the MIT licence, with its-coughfee named as the copyright holder, so other people have permission to use, change and share the plugin.
