# Lelebet

This folder is where the Lelebet plugin is developed. Lelebet is a Claude Code plugin (Solomon Islands Pijin for "a little bit") that keeps a project's queue, spec and map trustworthy with one rules file and four commands: adopt, rescan, close and research.

The queue (`QUEUE.md`) and spec (`SPEC.md`) are kept by the Lelebet plugin itself, which gives its rules at the start of each session. Read `SPEC.md` before changing the plugin.

## Where things are

- `lelebet/` is the plugin: `skill-nonspecific-rules.md`, `hooks/hooks.json`, `hooks/check-map.sh`, `skills/adopt/SKILL.md`, `skills/rescan/SKILL.md`, `skills/close/SKILL.md`, `skills/research/SKILL.md` and `.claude-plugin/plugin.json`.
- `.claude-plugin/marketplace.json` lists the plugin so it can be installed from this folder.
- Claude Code finds the plugin through the "lelebet" entry in `~\.claude\settings.json`, which holds this folder's path. If this folder moves or is renamed, that entry must change.
- Lelebet is switched on for every project on this machine, with `"lelebet@lelebet": true` under `enabledPlugins` in `~\.claude\settings.json`. Its rules load only in a project that has a `QUEUE.md`, which `/lelebet:adopt` creates.

## How to work here

- Do not add to the design. If something doesn't fit, say so in a sentence and leave the structure alone. The whole point of Lelebet is that Claude stops growing things.
- `skill-nonspecific-rules.md` holds only rules that belong to no single skill. A rule that one skill owns goes in that skill's file, and is not repeated in the rules file.
- Build nothing that needs Python or any other installed runtime. A shell script run by the hook is allowed.
- Write the plugin's files for any user ("the user"), not for its-coughfee by name.
- When the plugin changes, raise the version in `lelebet/.claude-plugin/plugin.json`.
- Throughliner's installed copy under `~\.claude\plugins\cache\flintcraft\throughliner\` is a working example of plugin packaging on this machine. Use it for shape only, never content.
- This folder is a git repository, public on GitHub as `its-coughfee/lelebet`. Keep names, emails and full machine paths out of committed files.
- Lelebet: QUEUE.md and SPEC.md are gitignored.
- Lelebet: research/ is gitignored.
