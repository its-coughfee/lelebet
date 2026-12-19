# Lelebet

Lelebet is a small Claude Code plugin for intentional builders. It keeps your project's documentation trustworthy, so you can keep planning while you build. It does that with three files: a queue of upcoming work, a spec of what the project is meant to be, and a map of what each folder and file is for.

## The name

"Lelebet" is Solomon Islands Pijin for "a little bit". I spent part of my childhood in Solomon Islands and grew up speaking Pijin, and the word suits a plugin whose whole point is staying small.

In a sentence: "Mi save long vibe coding lelebet nomoa", which means "I only know a little bit about vibe coding".

## Why it exists

Left alone, Claude keeps adding to a to-do file: new sections, statuses, tags, dates. After a few sessions the file is hard to read and harder to trust. Lelebet is a cut-down version of a heavier workflow I used to run, kept to the pieces that earned their place.

## What it keeps in your project

- `QUEUE.md` is the queue: one list of plain bullets, then a "Held" heading with its own bullets. The order is the priority and the top item is next. It never gets any other parts. Claude confirms what it can itself, and something only the user can confirm is queued as a check, an ordinary item of its own.
- `SPEC.md` is the spec: one line per decision, with a short "because" where the reason isn't obvious. It says only what is true now, so a changed decision replaces the old line. It is about what the project makes. A decision about how you and Claude work goes in the project's `CLAUDE.md`.
- `MAP.md` is the map: one line for each folder and each file a person uses, saying what it is for, who uses it and when. Claude writes a file's line when it makes the file, so a file nobody will use is caught straight away, not weeks later.
- `research/` holds the research done for the project, one file per question, so the same question isn't researched twice.
- `queue-attachments/` holds files that queue items point to, such as a long plan or a walkthrough, so the queue itself stays short. Every file in it belongs to a queue item, and git always ignores it.
- `temp/` is for files that are brought in, read once and thrown away.

## How it works

There are five parts.

- **The rules.** Claude is pointed to a short rules file at the start of every session in a project you have adopted. Claude reads the queue before answering, keeps it up to date without being asked, writes a spec line when you make or change a decision, and reads the spec before changing anything it covers. You talk to the queue in ordinary words, such as "queue that" or "what's in the queue?". You can also have an item put in another adopted project's queue by naming the project, and an item can wait on one in another project. The start of a session also lists any folder, document, image or spreadsheet that the map has no line for. Where the project is on GitHub, Claude also checks at the start of a session whether anyone has sent changes you don't have yet, tells you in plain words what they are, and brings them in on your yes. It also tells you how many of your own commits haven't been pushed yet.
- **`/lelebet:adopt`.** Run once to set a project up, whether it is full or empty. Claude hunts for anything that already does the job of the queue, the spec, the map, the research folder or the temp folder, such as a to-do file or a design document, and offers to convert it. Where it finds nothing, it puts an empty one in place. When it is done it offers to talk through the project itself.
- **`/lelebet:rescan`.** Claude goes back through the conversation and checks it against the queue: work that came up and wasn't written down, finished items still listed, and held items that are no longer held. It also checks the conversation against the spec: decisions you made, and reasons you gave for them, that weren't written down. It then opens the queue and the spec again to confirm each change was really saved.
- **`/lelebet:close`.** Run at the end of a session. It rescans, updates the spec, the map and the project's `CLAUDE.md`, asks what to do with each file the map has no line for, tidies the queue, offers to clear `temp/`, and offers to push your commits. In a synced folder it also offers to delete heavy folders that tools rebuild, such as `node_modules`.
- **`/lelebet:research`.** Run it, or just ask Claude to research something. Claude looks in `research/` first and answers from there if it can. If the answer is missing, inconclusive or possibly out of date, it sharpens the question with you and offers three ways to research it: a brief you paste into an outside research tool such as Gemini, subagents in Claude Code, or planned web searches in the session. The result is saved in `research/`.

Rescan and close never tell you that nothing was missed. Claude can't know what has dropped out of its view, so it says so.

## Habits that make it work

- Run `/lelebet:rescan` before `/compact`, because compacting is when earlier conversation drops out of view.
- Run `/lelebet:close` at the end of each session.
- Let Claude commit a change before you start discussing the next one. Claude offers when a change is finished and commits on your yes. On that yes it also does a small rescan, back to the last one, so a decision you made in passing is written down even if you clear the session straight after. Close doesn't commit, so each change is committed on its own.
- Ask "what's next?" when you've run out of things to say. Claude queues ideas as you talk and doesn't ask whether to build them, so this is how the next piece of work starts.

## Working with other people

Each person keeps their own queue, which git ignores, and everyone shares the spec and the map. Work that is shared or given to a person goes in the project's GitHub Issues, so a collaborator doesn't need Lelebet or Claude to see it. An item in your queue that waits on someone else's work sits under "Held" and names the issue, and Claude tells you at the start of a session once that issue is closed.

It works best when everyone on the project uses Lelebet, because the spec and the map stay true only if every session keeps them. A collaborator without it can still read them, but nothing reminds their Claude to follow the spec or add to it.

## Install

In Claude Code, add the marketplace:

```
/plugin marketplace add its-coughfee/lelebet
```

Then install the plugin:

```
/plugin install lelebet@lelebet
```

That turns Lelebet on for all your projects, but it does nothing in a project until you run `/lelebet:adopt` there. The rules load only where there is a `QUEUE.md` and adopt's question about git has been answered. Where a project has a `QUEUE.md` but was never fully set up, Claude says what is missing and points you to adopt.

To stop using it in a project, delete or rename that project's `QUEUE.md`. To switch the plugin off there completely, so its commands disappear as well, add this to the project's `.claude/settings.local.json`:

```json
{
  "enabledPlugins": {
    "lelebet@lelebet": false
  }
}
```

Claude's replies run longer the more rules it has loaded. Adopt offers to turn on Claude Code's concise output style for the project, and you can do it by hand at any time with `/output-style concise`.

Nothing in Lelebet needs Python or any other installed runtime. Its one hook runs a short shell script.
