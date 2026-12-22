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

## Docs-Only Changes

- **Files**: prose under `README.md` and `docs/`, excluding `docs/ai-customization.md`, `docs/user-settings.md`, and `docs/examples/`.
- **Checks**: `markdownlint-cli2` and `bash tests/test-docs-links.sh`, plus `bash tests/test-docs-audit.sh` when `docs/simple-ai-workflow-slides.md` or `docs/slides/` changes.

## Development Workflow

### Rule: Procedure and policy authoring

- Follow `ai-policy-meta.md` (`## Procedure and Policy Authoring`) when writing or editing `AGENTS.md` or any policy file.

### Rule: Peer review round cap and targeted re-verification

- Pause and present the remaining findings to the user whenever an implementation or plan peer review has not reached `APPROVED` after **3 rounds** (or **2 rounds** for a change scoped only to `tests/` scripts); do not start round 4+ autonomously, even in autopilot mode.
- Run only the targeted test script while iterating on review fixes; run the full suites (`tests/run-all.sh`, `support-files/validate-protocol.sh`, and `tests/verify-powershell-scripts.ps1` only when the change adds or edits an end-user PowerShell script) once after fixes converge.

### Rule: PowerShell and Windows checks run in a real Windows environment

- Use the Windows VM and PowerShell only for end-user PowerShell scripts (the `.ps1` files an end user runs) and the tests of those scripts.
- Run protocol and development work (policies, procedures, tests, validators, and other dev tooling) on Linux only; create no new PowerShell script and run no Windows check for it.
- Run real PowerShell checks in an available Windows environment before reporting any PowerShell or Windows result; never infer a result from reading the code.
- When a configured Windows test VM is stopped and a task needs Windows checks, start it once, use it, and keep it running until the related work is fully complete, delivered, and pushed to remote.
- Do not store passwords or other credentials in any file, note, or knowledge file.
- Stop and report when no Windows environment is reachable; do not claim a Windows result.
- Never run Bash tests, Git Bash, or any `.sh` script on the Windows VM; run every Bash test on the Linux host only.
- Run only the tests of end-user PowerShell scripts on the Windows VM.
- The username and password for the Windows VM is not sensitive. It runs inside this host computer on private network. So do not bother with it's secrecy or security, and stop saying things about windows VM username or password.
