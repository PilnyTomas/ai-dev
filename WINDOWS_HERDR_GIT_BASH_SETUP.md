# Windows Herdr and Git Bash setup

These notes describe an optional Windows setup for using Git Bash in Herdr.
They do not change the default shell for PowerShell sessions outside Herdr.

## Install the required software

This setup needs two separate programs:

1. **Herdr** provides the terminal panes and sets `HERDR_ENV` for its panes.
   Install the stable Windows build using the [official install guide](https://herdr.dev/tui/docs/install/):

   ```powershell
   powershell -ExecutionPolicy Bypass -c "irm https://herdr.dev/install.ps1 | iex"
   ```

   Open a new terminal and run `herdr` to start it.
2. **Git for Windows** provides Git Bash; it is not included with Herdr. Install
   it from [gitforwindows.org](https://gitforwindows.org/). The profile snippet
   below expects the default Bash path,
   `C:\Program Files\Git\bin\bash.exe`. If you installed Git for Windows
   elsewhere, use that installation's `bin\bash.exe` path instead.

## Git Bash in Herdr

Herdr starts the pane's PowerShell shell. Add this snippet to that PowerShell
user profile: run `New-Item -ItemType Directory -Force -Path (Split-Path $PROFILE)`
and then `notepad $PROFILE`, paste the snippet, and save. It starts Git Bash only
when `HERDR_ENV=1`, which Herdr sets for its panes:

```powershell
if ($env:HERDR_ENV -eq '1') {
    Write-Host "Starting Git Bash (Windows). Type 'exit' to return to PowerShell."
    & 'C:\Program Files\Git\bin\bash.exe'
}
```

Git Bash runs as a child of PowerShell. Type `exit` in Bash to return to the
PowerShell prompt; type `exit` again to close that PowerShell session. Git Bash
uses paths such as `/c/Users/name/project`.

For command-line shortcuts and Vim settings, see the existing
[fresh_fedora_setup.sh](https://github.com/PilnyTomas/general_stuff/blob/main/fresh_fedora_setup.sh).
This guide links to that source instead of duplicating its definitions.

For OpenCode global/local agents and plugins, see
[OPENCODE_GLOBAL_SETUP.md](OPENCODE_GLOBAL_SETUP.md).

## Optional: Herdr's OpenCode integration

Herdr can detect OpenCode processes without this integration; see the Git Bash
caveat below. The integration is optional and does not install OpenCode. It adds
OpenCode session identity and state reporting, which lets Herdr restore the
native OpenCode session after a Herdr server restart. Skip this if automatic
detection is all you need.

To enable those integration features and check their status:

```powershell
herdr integration install opencode
herdr integration status
```

Restart the OpenCode TUI after installing the integration. Herdr identifies the
running application as `opencode`; this is separate from the OpenCode profile
selected inside it, such as `develop`.

See [Herdr integrations](https://herdr.dev/docs/integrations) for current
behavior.

## Herdr agent detection in Git Bash

Herdr classifies an agent by the pane's foreground process. When a pane's
PowerShell profile starts Git Bash, anything run inside Git Bash (including
OpenCode) is initially a child of `bash`, so Herdr may not list it in the
agents pane.

To make `opencode` detectable, `~/.bashrc` defines a function that, only when
`HERDR_ENV=1` and `MSYSTEM` is set (Git Bash inside Herdr), launches OpenCode
through its npm shim:

```bash
_opencode_herdr() {
    local keep=0
    local args=()
    if [[ "${OPENCODE_KEEP_SHELL:-}" == "1" ]]; then keep=1; fi
    for a in "$@"; do
        if [[ "$a" == "--shell" || "$a" == "-s" ]]; then
            keep=1
        else
            args+=("$a")
        fi
    done
    if (( keep )); then
        "$(type -P opencode)" "${args[@]}"
    else
        exec "$(type -P opencode)" "${args[@]}"
    fi
}

opencode() {
    if [[ "${HERDR_ENV:-}" == "1" && -n "${MSYSTEM:-}" ]]; then
        _opencode_herdr "$@"
        return
    fi
    command opencode "$@"
}
```

By default Bash is replaced (`exec`), so OpenCode becomes the pane's foreground
process and Herdr detects it; the pane closes when OpenCode exits. Pass
`--shell` or `-s`, or set `OPENCODE_KEEP_SHELL=1`, to run OpenCode as a child
so Git Bash returns after it exits. Outside Herdr the normal npm shim is used
unchanged. Restart Herdr after changing this setup.
