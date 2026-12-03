Reported: 2026-12-01
Reporter: Kamran Azeem
IssueType: Defect/Bugfix
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL: <https://github.com/KamranAzeem/Simple-AI-Workflow/issues/14>
Summary: sync-agents-md.ps1 does not parse under PowerShell 7: three strings need `${Label}:`

Description:

`support-files/sync-agents-md.ps1` fails at parse time under `pwsh` 7.6.10 on Windows, so `-ListPresets`, `-Init`, and the sync mode all fail. Three `Write-Action` strings contain `"$Label:"`, which PowerShell reads as a drive-qualified variable. The Bash script is unaffected.

Verified facts:

- The three defective lines are 348, 374, and 415, in `Backup-Store`, `Move-TreeMerge`, and `Move-FileUnique`.
- A scan of every `.ps1` file finds no other unbraced `$name:` outside the valid `$env:` and `$script:` scopes.
- The lines arrived with the v7.7.0 commit, after the last Windows verification on 2026-11-19, and shipped in v7.7.0 through v7.12.2.
- The reporter's `${Label}:` fix parses with 0 errors and `-ListPresets` prints the eight presets. The backup and migrate code that uses the lines is not verified.
- `tests/verify-powershell-scripts.ps1` parses both scripts but is manual and Windows-only, and `tests/run-all.sh` never runs it. It has no case for the migrate code, and it cannot pass on the current script: its second project is uninitialized and is refused.
- A second defect sits behind the parse error. `Get-KeyValue` throws on a missing file, so the `-WhatIf` preview of an old-layout project exits 1. The Bash `read_key` tolerates the missing file.
- On 2026-12-03 the VM clone was clean at `78ee536`; `pwsh` 7.7.0 and Windows PowerShell 5.1 each reported exactly three parse errors at lines 348, 374, and 415. `-ListPresets` exited 1.
- The VM's Windows verifier reached the parse failure and later failed a stale assertion because the expected root customization file was not created.
- Git Bash 5.3.15 exists at `C:\Program Files\Git\bin\bash.exe`, but WinRM does not place it on `PATH`.
- The full PowerShell inventory contains four files. `backup-ai.ps1`, `path-probe.ps1`, and the verifier parse except for the sync script. The backup script passed isolated dry-run, real archive, and secrets-exclusion checks. The separate `path-probe.ps1` behavior defect is tracked in `ai/issues/open/powershell-path-probe-returns-wrong-status.md`.
- A separate Bash and PowerShell defect, filed as `sync-scripts-team-store-backups-overwrite-each-other.md`, is outside this ticket. Its deferral was approved on 2026-12-02.

Blockers:

- The approved plan is not implemented. A passing Windows run of `tests/verify-powershell-scripts.ps1` remains the close gate.
- The three parse errors are now verified under Windows PowerShell 5.1; post-fix list and migration behavior remain unverified.

---
2026-12-02
Plan created at `ai/plans/sync-agents-md-ps1-parse-error-under-powershell-7.md`. Peer review is in progress; the plan's Peer Review Log records each round. The plan is not posted to GitHub issue 14 until you approve the scrubbed text.

2026-12-03
The large pre-evidence plan was superseded. Re-examined the live GitHub issue, current source, tests, and v7.7.0 introduction commit. Rewrote the plan as a VM-first, evidence-gated plan using the existing `win11` clone and Git Bash installation. Four review rounds ended with an APPROVED verdict.

Executed the baseline directly over WinRM against the clean VM clone. PowerShell 7.7.0 and Windows PowerShell 5.1.26100.7920 each reported the three expected parse errors; `-ListPresets` exited 1, and the Windows verifier could not proceed past the parser.
