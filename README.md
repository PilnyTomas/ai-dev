# AI Development Standards

Canonical home for reusable technical agent rules, agent roles, and skills.

## Layout

- `AGENTS.md` — repository instructions for consumers of these standards.
- `LICENSE` — dual license: free personal use or paid commercial use.
- `MODEL-NOTES.html` — model ratings and token prices (sortable, data from `models.json`).
- `models.json` — single source of truth for model ratings and token prices.
- `render-model-notes.mjs` — regenerates `MODEL-NOTES.html` from `models.json`.
- `tech_skills/agent/rules.md` — shared preservation and agent-scope rules.
- `tech_skills/agent/coding-rules.md` — canonical coding principles for implementers and reviewers.
- `tech_skills/agent/opencode/` — reusable OpenCode agent roles and model notes.
- `tech_skills/agent/standards/` — repository-context guidance.
- `tech_skills/commands/` — command definitions.
- `tech_skills/skills/` — reusable procedures.
- [WINDOWS_HERDR_GIT_BASH_SETUP.md](WINDOWS_HERDR_GIT_BASH_SETUP.md) — optional Windows notes for Herdr and Git Bash.
- [OPENCODE_GLOBAL_SETUP.md](OPENCODE_GLOBAL_SETUP.md) — global/local OpenCode references, agents, and plugins.
- [VSCODE_GLOBAL_SETUP.md](VSCODE_GLOBAL_SETUP.md) — global/local VS Code (Copilot) references, agents, skills, and rules.

Consumers can add this repository as a submodule at `.ai/standards/`. The shared
files then live at `.ai/standards/tech_skills/`; each consumer retains its own
repository instructions and context. Review `tech_skills/README.md` before
adopting the technical workflows.

## Support

If this project helps you, you can buy me a coffee — voluntary, no obligation.
Voluntary tips don't change licensing; commercial/professional use still
requires a paid Commercial License (see [LICENSE](LICENSE)).

[![Buy Me A Coffee](https://img.buymeacoffee.com/button-api/?text=Buy+me+a+coffee&emoji=&slug=pilnytomas&button_colour=FFDD00&font_colour=000000&font_family=Cookie&outline_colour=000000&coffee_colour=ffffff)](https://buymeacoffee.com/pilnytomas)
