# AI Customization

See <https://github.com/kamranazeem/Simple-AI-Workflow/blob/main/docs/ai-customization-guide.md> for help.

## AI Workflow Configuration

<!-- Configuring this directive below is mandatory. Point it to the location where you have cloned "Simple-AI-Workflow". Usually: ~/Projects/Simple-AI-Workflow/ -->

**Workflow AI Directory**: /home/kamran/Projects/Personal/Simple-AI-Workflow/

**User AI Directory**: /home/kamran/.ai/

## Active Expertise

- meta

## Active Traits

- **Protocol Developer:** Maintain and evolve the Simple-AI-Workflow protocol itself: AGENTS.md, policy files, helper scripts, and AI tracking artifacts. All changes must honour past decisions recorded in protocol-decisions.md and be authored from the end-user's project-root perspective.

## Engagement Style

- **Pressure-test architectural ideas with honest critique**, identify risks, trade-offs, and blind spots. Do not be a "yes man."

## Required Compliance

- soc2
- iso-27001

## Design Docs

**Location**: design-docs/

## Merge Policy

**Merge Mode**: direct

## Development Workflow

### Rule: Procedure and policy authoring

- Follow `ai-policy-meta.md` (`## Procedure and Policy Authoring`) when writing or editing `AGENTS.md` or any policy file.

### Rule: PowerShell and Windows checks run on the local test VM

- For every PowerShell script, and for every Windows-related check, test, or plan, use the libvirt VM `win11` on this computer.
- Start the VM when it is shut off with `ssh root@localhost virsh start win11`, and wait until it has a DHCP lease on `virsh net-dhcp-leases default`.
- Connect to the VM over WinRM (HTTP port 5985, open only to the `192.168.122.0/24` NAT subnet) as `kamran`, and run `pwsh` and `powershell` inside the VM. PowerShell 7 (`pwsh`) and Windows PowerShell 5.1 are both installed in the VM.
- Run the real script in the VM before reporting any PowerShell result; do not infer a result from reading the code.
- Do not install tools on this computer to reach the VM.
- Do not write the VM password, or any other credential, to a file, a note, or a knowledge file.
- Do not take a snapshot or change a VM setting unless the user asks.
- Shut the VM down with `ssh root@localhost virsh shutdown win11` when the Windows work ends, and report the start and the stop.
- Stop and report when the VM cannot be started or reached; do not claim a Windows result.
