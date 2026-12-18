#!/usr/bin/env bash
set -euo pipefail

source_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
repo_root="$(cd -- "$source_dir/.." && pwd)"
target="${1:-.}"

if [[ ! -d "$target" ]]; then
    printf 'Target directory does not exist: %s\n' "$target" >&2
    exit 1
fi

target="$(cd -- "$target" && pwd)"

mkdir -p "$target/.github/agents"
mkdir -p "$target/.github/skills"
mkdir -p "$target/.github/instructions"

vscode_dir="$source_dir/agent/vscode"
if [[ ! -d "$vscode_dir" ]]; then
    printf 'VS Code agent source directory does not exist: %s\n' "$vscode_dir" >&2
    exit 1
fi

for file in "$vscode_dir"/*.agent.md; do
    [[ -e "$file" ]] || continue
    destination="$target/.github/agents/$(basename "$file")"

    if [[ -e "$destination" ]]; then
        printf 'Refusing to overwrite: %s\n' "$destination" >&2
        exit 1
    fi

    cp -- "$file" "$destination"
done

for skill_dir in "$source_dir"/skills/*; do
    [[ -d "$skill_dir" ]] || continue
    skill_name="$(basename "$skill_dir")"
    destination="$target/.github/skills/$skill_name"

    if [[ "$skill_name" == "handoff" && -e "$destination" ]]; then
        printf 'Preserving existing skill: %s\n' "$destination"
        continue
    fi

    if [[ -e "$destination" ]]; then
        printf 'Refusing to overwrite: %s\n' "$destination" >&2
        exit 1
    fi

    cp -R -- "$skill_dir" "$destination"
done

rules_source="$source_dir/agent/rules.md"
coding_rules_source="$source_dir/agent/coding-rules.md"

install_instruction() {
    local source="$1"
    local destination="$2"
    local name="$3"
    local description="$4"

    if [[ -e "$destination" ]]; then
        printf 'Refusing to overwrite: %s\n' "$destination" >&2
        exit 1
    fi

    {
        printf '%s\n' "---"
        printf "name: '%s'\n" "$name"
        printf "description: '%s'\n" "$description"
        printf "%s\n" "applyTo: '**'"
        printf '%s\n' "---"
        printf '\n'
        cat -- "$source"
    } > "$destination"
}

install_instruction "$rules_source" \
    "$target/.github/instructions/ai-dev-rules.instructions.md" \
    "ai-dev rules" \
    "Shared preservation, scope, and evidence rules"

install_instruction "$coding_rules_source" \
    "$target/.github/instructions/ai-dev-coding-rules.instructions.md" \
    "ai-dev coding rules" \
    "Canonical coding principles for implementers and reviewers"

printf 'Installed VS Code (Copilot) development bundle into:\n  %s/.github\n' "$target"
printf '\nInstalled agents:\n'
find "$target/.github/agents" -maxdepth 1 -type f -printf '  %f\n' | sort
printf '\nInstalled skills:\n'
find "$target/.github/skills" -mindepth 1 -maxdepth 1 -type d -printf '  %f\n' | sort
printf '\nInstalled instructions:\n'
find "$target/.github/instructions" -maxdepth 1 -type f -name '*.instructions.md' -printf '  %f\n' | sort
