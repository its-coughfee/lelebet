# Map

- `README.md`: what Lelebet is, its parts and how to install it, read by anyone who finds the repo on GitHub, before they install the plugin.
- `LICENSE`: the MIT licence, read by anyone who wants to know whether they may use, change or share the plugin.
- `slips.md`: each time Claude broke a shipped rule, and the reasons removed from the shipped files, read by Claude and the user when deciding whether a rule may carry its reason. Not part of the plugin.
- `lelebet/`: the plugin itself, which Claude Code loads: the rules file, the hook and its script, and the four skills.
- `.claude-plugin/`: the marketplace file that lets the plugin be installed from this folder.
- `lelebet-codex/`: the Codex port's rules, skills and startup hook.
- `.agents/plugins/`: the marketplace file Codex uses to find the port.
- `codex-slips.md`: slips and wording exceptions for the Codex port, read by the maintainer and Codex when reviewing shipped wording.
