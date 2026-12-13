Reported: 2026-12-13
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Retire the PowerShell 7 checkpoint checker, because it is development tooling

Description:

Problem: `tests/test-write-checkpoint-artifacts.ps1` is the PowerShell 7 copy of the Bash checkpoint checker. It only helps develop the protocol, and no end user runs it. The user's direction (2026-12-13): the Windows 11 VM and PowerShell are for end-user scripts only, and no development work needs Windows.

Goal: remove the PowerShell checker and every mention of it, and keep the Bash checker as the only checkpoint checker.

Scope to settle while grilling:

- Delete `tests/test-write-checkpoint-artifacts.ps1`.
- Remove its call from `tests/verify-powershell-scripts.ps1` (line 72 names it), which is an end-user script test, so the edit needs care.
- Remove the PowerShell mentions from `design-docs/specs/write-checkpoint-artifacts.md` (lines 17 and 55). That spec is protected, so the edit needs the user's approval.
- Move the 2026-12-10 ADR "Checkpoint artifact checker provides a PowerShell 7 equivalent for Windows 11" from `design-docs/protocol-decisions.md` to the archive, with its `ADR-INDEX` line, and add a short entry that records the retirement.
- Remove the mention from `docs/protocol-validation-system.md` (line 65).
- Remove the mention from the codebase skeleton map `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` (line 25).
- Leave the history lines in `ai/state/progress.md` and the daily diary as they are.

Already done: the two mentions in `ai-customization.md` (the Windows rule and the checkpoint rule) were removed on 2026-12-13.

Acceptance criteria:

- The PowerShell checker file is gone and nothing in the repository names it, apart from history lines.
- `bash tests/run-all.sh` and `bash support-files/validate-protocol.sh` pass.
- `tests/verify-powershell-scripts.ps1` still covers the end-user PowerShell scripts.

Related: `ai-customization.md`, `design-docs/protocol-decisions.md`, `design-docs/specs/write-checkpoint-artifacts.md`.
