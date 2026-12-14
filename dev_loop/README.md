# AI agent Development loop (dev_loop)

Is intended for unattended AI driven software development.
The main Architecture consists of:
- AI cage - a Podman image running our undeterministic untrusted AI implementer (folder `cage`)
- Caretaker - a deterministic Python script managing the podman image and AI beast inside the cage  (folder `caretaker`)
- Principal - another deterministic Python script coordinating the caretakers (folder `principal`)

## Setup and prerequisites

#### Host prerequisites for the intended system:

- Podman for AI cage
- Python 3 for caretaker and principal scripts

#### Additional host requirements for Windows:
Windows runs the Podman on WSL2 machine.

- Hardware virtualization
- Virtual Machine Platform.
- WSL2

### Linux

Podman runs natively on Linux. This project expects rootless
Podman on a cgroups v2 system. **Do not run Podman with `sudo`.**

Podman is not preinstalled on most distributions. Install it with your
distribution's package manager. For example, on Debian/Ubuntu, `sudo` is
used only to install the package:

```sh
sudo apt-get install podman
```

The official Podman installation guidance is maintained by the Podman project
and the Linux distribution. For distributions other than Debian/Ubuntu, use
the official Podman installation documentation rather than assuming the
Debian/Ubuntu command above applies.

`podman --version` prints the version. To verify the rootless setup, run
`podman info` as your normal user. This check refuses to run as root:

```sh
(
  if [ "$(id -u)" -eq 0 ]; then
    echo "ERROR: do not run as root; this repo expects rootless Podman (do not use sudo)." >&2
    exit 1
  fi
  podman info
)
```

Rootless Podman also requires:

- `newuidmap` and `newgidmap` helpers, plus entries for your user in
  `/etc/subuid` and `/etc/subgid` (usually created by the package installer);
- a cgroups v2 system (the default on current distributions);
- `podman system migrate` after changing `/etc/subuid` or `/etc/subgid`.

#### Python 3

Python 3 is required for the caretaker and principal scripts. It is often
preinstalled; if not, install it with your distribution's package manager.
For example, on Debian/Ubuntu:

```sh
sudo apt-get install python3
```

Verify the installation:

```sh
python3 --version
```

### Windows (Windows 11 + WSL2)

All Podman containers run inside shared WSL2 VM. The Podman machine is
named `cage-podman-wsl` (used in all `podman machine` commands); Podman
registers the underlying WSL2 distribution as `podman-cage-podman-wsl`
(`podman-` prefix is added automatically). Separate from your other WSL
distributions. This path requires hardware
virtualization enabled in BIOS/UEFI, WSL2, and Virtual Machine Platform.

**1. Check hardware virtualization.** Run this in PowerShell; no reboot is
needed for the check:

```powershell
$cpu = Get-CimInstance Win32_Processor
$enabled = $cpu.VirtualizationFirmwareEnabled -or
           (Get-CimInstance Win32_ComputerSystem).HypervisorPresent
if ($enabled) {
  "OK: virtualization is already enabled, continue below."
} else {
  "NOT ENABLED: reboot to BIOS/UEFI and enable SVM Mode (AMD) or VT-x (Intel), then re-run this check."
}
```

If it reports `NOT ENABLED`, save your work, reboot to BIOS/UEFI, enable SVM
(AMD) or VT-x (Intel), then rerun the check. After reboot re-run the check above to be sure.

**2. Install WSL2 and Virtual Machine Platform.** Run in Windows PowerShell:

```powershell
wsl --install --no-distribution
```

If that does not install Virtual Machine Platform, enable it directly:

```powershell
dism /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
# Reboot if prompted.
```

**3. Initialize and start Podman's VM.** Reopen PowerShell (and reboot first if
prompted), then run:

```powershell
podman machine init cage-podman-wsl --cpus 4 --memory 8192
podman machine start cage-podman-wsl
podman info
```

`podman machine init` with no name creates a machine called
`podman-machine-default`; passing `cage-podman-wsl` as the name above creates
and uses that machine instead. If `podman info` still targets another machine,
set the default connection with `podman system connection default cage-podman-wsl`.

If a `podman-machine-default` machine/WSL distro already exists from an
earlier setup, remove it before initializing the renamed one (this deletes
that VM and its WSL distro; only do this if it holds no needed data):

```powershell
podman machine stop podman-machine-default
podman machine rm -f podman-machine-default
```

The `--cpus` and `--memory` options size the Podman VM at creation; omit them to
use the defaults. They do not set per-container resource limits.

If PowerShell cannot find `podman`, open a new terminal or refresh PATH in the
current session:

```powershell
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
```

After `podman info` succeeds, the Podman host is ready. This is the general
initial host setup; cage build and run instructions belong with the cage
workflow.
