# VS Code (Copilot) global setup

This guide covers how the `ai-dev` source repository is connected to VS Code
GitHub Copilot customization while preserving workspace and user-level agents,
skills, and instructions.

## Project-local install

Run `bash tech_skills/agent/install-vscode-agents.sh <target-repository>` to
copy the reusable VS Code agents, skills, and rules into that repository:

- Agents: `<repo>/.github/agents/*.agent.md`
- Skills: `<repo>/.github/skills/*`
- Rules: `<repo>/.github/instructions/ai-dev-rules.instructions.md` and
  `ai-dev-coding-rules.instructions.md` (`applyTo: '**'`)

The script refuses to overwrite existing destinations. Review the resulting files
and repository-specific instructions before use.

Copilot also reads `AGENTS.md` at the repository root, so a target repository's
own `AGENTS.md` remains the authoritative project context.

## Global (user-level) install

VS Code/Copilot discovers user-level customizations from native harness folders.
Keep these folders real; do not replace them with junctions or symlinks.

- Agents: copy each `.agent.md` from `tech_skills/agent/vscode/` into
  `~/.copilot/agents/`, skipping filenames that already exist.
- Skills: copy each skill directory from `tech_skills/skills/` into
  `~/.copilot/skills/`, skipping directories that already exist.
- Rules: copy the shared rules into `~/.copilot/instructions/` as
  `*.instructions.md` files with `applyTo: '**'`, or append them to
  `~/.copilot/copilot-instructions.md`. Skip files that already exist and
  resolve conflicts manually.

Global customizations apply across workspaces. Prefer project-local install for
repository-specific rules.

## Notes

- Skills use the open Agent Skills format, but some include harness-specific
  compatibility metadata or instructions. Review and adapt each skill before
  using it with another harness; supported locations vary.
- VS Code settings such as `chat.instructionsFilesLocations` can add search
  locations, but native harness folders are preferred because GitHub Copilot CLI
  and the GitHub Copilot app do not inherit editor settings.
- The `ai-dev` repository contains agent, skill, and instruction Markdown
  files; it does not contain a VS Code extension or plugin.
