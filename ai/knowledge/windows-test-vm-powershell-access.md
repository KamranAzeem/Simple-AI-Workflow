> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.

# Windows Test VM for PowerShell Access

## Context

PowerShell and other Windows checks run on a local libvirt guest named `win11`. It is Windows 11 with 4 vCPUs, 8 GiB of RAM, one qcow2 disk, and no snapshots. It sits on the libvirt `default` NAT network, `192.168.122.0/24`. The host has 15 GiB of RAM in total, so a running guest takes more than half of it.

## Rule or Fix

- Reach the host's libvirt through root SSH to localhost, then use `virsh start win11`, `virsh domstate win11`, `virsh net-dhcp-leases default`, and `virsh shutdown win11`.
- Wait for a DHCP lease before connecting; the lease can take about a minute after the start.
- Log on with the user's own guest account. Ask the user for the password each session and never write it to any file.
- PowerShell 7 (`pwsh`) and Windows PowerShell 5.1 are both installed in the guest.
- The guest does not offer OpenSSH Server as an optional feature, so use WinRM on HTTP port 5985.
- Set WinRM up from an elevated guest PowerShell with `Enable-PSRemoting -Force -SkipNetworkProfileCheck`. This avoids changing the NAT network from Public.
- Keep the Public-profile WinRM rules disabled. For this personal VM, the user accepts the enabled Domain/Private `WINRM-HTTP-In-TCP-NoScope` rule with `RemoteAddress=Any`; do not narrow it.
- Connect from the host with `pywinrm`. The Fedora host has `python3-winrm` 0.5.0 and authenticated NTLM access works without storing the password.
- Git Bash 5.3.15 is installed at `C:\Program Files\Git\bin\bash.exe`. WinRM does not put it on `PATH`, so invoke its full path.
- Run the real script in the guest before reporting a Windows result.
- Shut the guest down when the Windows work ends.

## Why

- PowerShell syntax and Windows path behavior cannot be proven by reading code or by a Bash-only test suite.
- A local guest gives a repeatable Windows host with no cloud cost and no shared state.
- WinRM needs no extra server feature, and its NTLM messages are encrypted even over HTTP.

## Verify

- `virsh domstate win11` reports `running`, and the DHCP lease lists an address in `192.168.122.0/24`.
- `Test-NetConnection` from the guest side, or a TCP connect from the host to port 5985, succeeds.
- An authenticated `pywinrm` call returned Windows PowerShell 5.1.26100.7920.
- An authenticated VM baseline returned PowerShell 7.7.0 and GNU Bash 5.3.15.
- A clean VM clone at the expected revision reproduced the same three parser errors under PowerShell 7 and Windows PowerShell 5.1.
- Check that Python modules exist with an import that prints a word on success, not an empty one-liner. A silent import means success, not absence.

## Caveats

- A local administrator account can get a filtered token over the network and fail with `Access is denied`. The fix is the `LocalAccountTokenFilterPolicy` registry value, which lowers security. Ask the user before setting it.
- The guest console has Norwegian and UK keyboard layouts. Text sent with `virsh send-key` follows the layout of the focused window.
- The user may type in the console at the same time. Agree who drives before sending keys.
- The guest is the user's own machine and not a disposable one. Make no setting change unless the user asks.
