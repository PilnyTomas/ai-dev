# OpenCode global setup

This guide covers how the `ai-dev` source repository is connected to global
OpenCode configuration while preserving global and project-local agents,
skills, commands, and plugins.

## Connect `ai-dev` as global context

Global OpenCode configuration lives at `~/.config/opencode/opencode.json`.
Point its existing `instructions` and `references.ai-dev.path` entries at the
`main` checkout. If the checkout moves, update those paths rather than
replacing the config file. For example, merge this reference into the existing
configuration:

```jsonc
"references": {
  "ai-dev": {
    "path": "C:/path/to/ai-dev/main/tech_skills",
    "description": "Shared development rules, agents, skills, and standards"
  }
}
```

The reference makes shared repository content available across sessions; it
does not install an OpenCode agent or plugin.

## Keep global and project-local agents separate

OpenCode discovers Markdown agents from both locations:

- Global: `~/.config/opencode/agents/`
- Project-local: `<repo>/.opencode/agents/`

Keep the global `agents` directory as a real directory. Do not replace the
whole directory with a junction or symlink to a repository, because that hides
existing and future global agents and couples the global config to one checkout.
To publish the repository's agent files globally, copy each `.md` file
individually and skip any filename that already exists. Resolve name conflicts
manually; do not overwrite local agents.

The source files in `tech_skills/agent/opencode/` are not discovered directly.
`tech_skills/agent/install-opencode-agents.sh <target-repository>` installs
the bundle into the target repository's `.opencode/` directory and refuses to
overwrite existing files. Use this for project-local installation.

The global `default_agent` selects `develop` for new sessions when that
definition is discoverable. Existing sessions retain their selected agent
until changed.

## Load shared skills through config, not links

Do not replace `~/.config/opencode/skills` with a junction or symlink to the
repository. Instead, add the repository skills directory to the `skills` array
in `~/.config/opencode/opencode.json(c)`:

```jsonc
"skills": [
  "C:/path/to/ai-dev/tech_skills/skills"
]
```

OpenCode merges `skills` arrays from every discovered config file, so this adds
the shared skills without hiding other global skills. Keep
`~/.config/opencode/skills` as a real directory for skills that are not
provided by `ai-dev`. If an older setup replaced that directory with a
junction, remove the junction (rename it to `*.delete`) after confirming the
config entry is present.

## Keep commands as a real directory

OpenCode discovers commands from `~/.config/opencode/commands/`. Keep that
directory real. Publish repository commands by copying each `.md` file
individually and skipping filenames that already exist; do not replace the
whole directory with a junction or symlink.

## Global and project-local plugins

OpenCode auto-loads global plugins from `~/.config/opencode/plugins/` and
project plugins from `<repo>/.opencode/plugins/`. Plugin arrays in applicable
global and project config files are merged, so add entries rather than
replacing the whole list.

To load a plugin directory from a repository globally, add its directory to
the existing global `plugins` array:

```jsonc
"plugins": [
  "{env:AI_DEV_PLUGIN_DIR}"
]
```

Set `AI_DEV_PLUGIN_DIR` to the plugin directory itself, not the repository root.
OpenCode resolves configured local plugin paths relative to the config file
containing the entry. If the repository moves, update the path or environment
variable. A `references` entry only provides supporting context; it does not
register a plugin.

The `ai-dev` repository contains agent, skill, and command Markdown files; it
does not contain a general OpenCode plugin. A repository plugin must be a
separate plugin directory with OpenCode plugin code.

## Global instruction files

Shared rules are loaded through the `instructions` array rather than through
links:

```jsonc
"instructions": [
  "C:/path/to/ai-dev/AGENTS.md",
  "C:/path/to/ai-dev/tech_skills/agent/rules.md",
  "C:/path/to/ai-dev/tech_skills/agent/coding-rules.md"
]
```

See [OpenCode agents](https://opencode.ai/docs/agents),
[OpenCode skills](https://opencode.ai/docs/skills), and
[OpenCode configuration](https://opencode.ai/docs/config) for current behavior.