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

- Release review and final branch close are pending. No runtime blocker remains.
- Post-fix list, migration, and profile-isolation behavior are verified in PowerShell 7; list mode is verified in Windows PowerShell 5.1.

---
2026-12-02
Plan attached below. The plan is not posted to GitHub issue 14 until you approve the scrubbed text.

2026-12-03
The large pre-evidence plan was superseded. Re-examined the live GitHub issue, current source, tests, and v7.7.0 introduction commit. Rewrote the plan as a VM-first, evidence-gated plan using the existing `win11` clone and Git Bash installation. Four review rounds ended with an APPROVED verdict.

Executed the baseline directly over WinRM against the clean VM clone. PowerShell 7.7.0 and Windows PowerShell 5.1.26100.7920 each reported the three expected parse errors; `-ListPresets` exited 1, and the Windows verifier could not proceed past the parser.

Implemented on `feature/sync-powershell-label-parse`. The three variables are braced, `Get-KeyValue` tolerates a missing file, CRLF preset placeholders are accepted, the normal test suite has a static guard and real parser mode, and the Windows verifier isolates the user's profile.

Verification on the exact pushed commit:

- All four PowerShell files parse with zero errors under `pwsh` 7.7.0.
- `tests/verify-powershell-scripts.ps1` reports `ALL CHECKS PASSED`, including the old-layout dry run, real migration, init paths, backup checks, profile isolation, and script parsing.
- `-ListPresets` exits 0 and prints all eight presets under PowerShell 7 and Windows PowerShell 5.1.
- Git Bash 5.3.15 runs the standalone PowerShell guard mode with exit 0.
- The Fedora focused test and the full 36-script suite pass.
- The unrelated Git Bash dangling-symlink and `path-probe.ps1` defects stay in separate open tickets.

## Implementation Plan

# Plan: Fix the PowerShell sync script from verified Windows evidence

Ticket: GitHub issue 14 at <https://github.com/KamranAzeem/Simple-AI-Workflow/issues/14>, mirrored as `ai/issues/in-progress/sync-agents-md-ps1-parse-error-under-powershell-7.md`.

## Goal

Restore `support-files/sync-agents-md.ps1` on Windows, prevent parser regressions in the normal suite, and ship the smallest fix supported by VM evidence.

## Evidence

- GitHub #14 is OPEN, labeled `defect`, and unchanged since 2026-12-01.
- The reporter reproduced three `InvalidVariableReferenceWithDrive` errors under `pwsh` 7.6.10.
- The current file still contains the three parse defects at lines 348, 374, and 415.
- The local `git log -S` trace places all three strings and `Get-KeyValue` in commit `1f1e8cc` from the v7.7.0 scope-normalization change.
- `Get-KeyValue` uses `Get-Content -ErrorAction Stop`, so a missing root customization file can fail before migration preview logic reaches its fallback.
- `bash tests/test-sync-init.sh` passes on Fedora because the suite checks static Bash and PowerShell parity but never parses a `.ps1` file.
- `tests/verify-powershell-scripts.ps1` is Windows-only and currently has no confirmed passing VM baseline.
- Authenticated WinRM works on `win11`. Its default endpoint returned Windows PowerShell 5.1.26100.7920.
- The host has `python3-winrm` 0.5.0. The VM has PowerShell 7 and a user-confirmed manual Git Bash install.
- The VM clone is at `$HOME/Projects/Simple-AI-Workflow`.
- VM baseline on 2026-12-03: the clone was clean at `78ee536a0d781a226f17e1cd888e435e70e34f97`; `pwsh` 7.7.0 and Windows PowerShell 5.1.26100.7920 each reported the same three `InvalidVariableReferenceWithDrive` errors at lines 348, 374, and 415.
- The Git Bash executable is `C:\Program Files\Git\bin\bash.exe`; it is GNU Bash 5.3.15, but it is not on the WinRM process `PATH`.
- `-ListPresets` exited 1 because the parser failed.
- `tests/verify-powershell-scripts.ps1` reached the parser failure, recorded the `-WhatIf` and real-sync failures, then failed at its missing root customization assertion after the old-layout move did not occur.
- The PowerShell inventory contains `backup-ai.ps1`, `path-probe.ps1`, `sync-agents-md.ps1`, and `tests/verify-powershell-scripts.ps1`. The backup script passed isolated VM behavior checks, while the independent `path-probe.ps1` status defect is tracked separately.
- Git Bash 5.3.15 reaches an unrelated pre-existing dangling-symlink fixture failure. The direct #14 parser guard passes, and the symlink fixture is tracked separately.
- The team-store backup collision is a separate ticket and remains out of scope.

## Depth

Context plus acceptance criteria. Keep the work at M unless the VM baseline exposes a broader migration failure.

## Context

The old plan was superseded after five review rounds because it designed a large isolation fixture before using the available Windows VM. This revision starts with a real baseline on the VM clone. The first confirmed defect is the parse error. The `Get-KeyValue` concern and the current Windows fixture are tests of suspected follow-on defects, not pre-approved code changes.

## Decisions (ADR)

- **D1 Evidence first**: identify the VM clone's `HEAD` and worktree state, then run the parser, `-ListPresets`, and the Windows verification script before implementation. Repeat the identity check on the final pushed branch commit.
- **D2 Parser fix**: always brace the three `$Label` references because the GitHub report and local source independently confirm the parse error.
- **D3 Staged scope**: first record the parse failure, then apply only the three brace edits and rerun the verifier. Change `Get-KeyValue` only when that post-parse-fix run confirms the missing-file failure.
- **D4 Regression guard**: add one focused case to `tests/test-sync-init.sh`. A portable static scan must catch an unbraced `$Label:` canary on hosts without `pwsh`; when `pwsh` exists, the test also parses every `.ps1` file.
- **D5 Windows gate**: do not close the work until the VM passes the parser, `-ListPresets`, `tests/verify-powershell-scripts.ps1`, and `bash tests/test-sync-init.sh --powershell-guard-only`.
- **D6 Fixture safety**: initialize the verifier's `proj-new`, isolate `HOME` and `USERPROFILE` under `TestRoot`, and prove the real profile is unchanged. Source review confirms these are required before the verifier is safe to run.
- **D7 Out of scope**: leave the shared team-backup destination collision, the `path-probe.ps1` status defect, and the Git Bash dangling-symlink fixture defect in their own tickets.
- **D8 Release**: ship the fix as PATCH v7.12.3 after the implementation and Windows evidence pass.
- **D9 PowerShell 5.1 compatibility**: replace APIs unavailable in .NET Framework and run a populated legacy-store migration under Windows PowerShell 5.1.

## Deltas

- `support-files/sync-agents-md.ps1`: change `$Label:` to `${Label}:` at the three reported lines.
- `support-files/sync-agents-md.ps1`, only if AC-1 reproduces it: return an empty string from `Get-KeyValue` when the customization file does not exist, matching the Bash script's fallback.
- `tests/test-sync-init.sh`: add the smallest static canary guard plus the real `pwsh` parser check.
- `tests/verify-powershell-scripts.ps1`: initialize `proj-new`, isolate `HOME` and `USERPROFILE` under `TestRoot`, and add the smallest migration fixtures needed to reach the affected paths without touching the real profile.
- Protocol or policy files: no change.
- Slides and the suite count: no change.
- Release documentation: draft and approve `docs/announcements/v7.12.3.md`, update the README banner, update `tests/test-docs-audit.sh` and `tests/test-readme-shape.sh`, and run the docs sweep and release validators on the branch.

## Acceptance Criteria

- **AC-1 Baseline evidence is attributable**: before any fix, the VM clone's `git status --porcelain` is empty, its `HEAD` is recorded, and the three parser errors, failing `-ListPresets` run, current verifier result, and PowerShell/Git Bash versions are recorded.
- **AC-2 Every PowerShell script parses**: `pwsh` 7 reports zero parser errors for every `.ps1` file in `support-files/` and `tests/`, and Windows PowerShell 5.1 reports zero errors for `support-files/sync-agents-md.ps1`.
- **AC-3 List mode works on both Windows shells**: `-ListPresets` exits 0 under `pwsh` 7 and `powershell.exe`, and prints the same eight preset names as the Bash command.
- **AC-4 The portable guard catches the defect**: a temp file containing `"Backup $Label: x"` fails the case, and the fixed repository passes with no live-tree report. A valid `${Label}:` form and real `$env:`, `$script:`, and other scope references do not fail.
- **AC-5 Confirmed migration behavior works**: after the three parse edits, the Windows verifier run records the hidden failures. Confirmed blockers in the changed paths are fixed; when `Get-KeyValue` is confirmed, `-WhatIf` on an old-layout project exits 0 and writes nothing. The final verifier passes under `pwsh` 7.
- **AC-6 Isolation holds**: `proj-new` is initialized, every child PowerShell process uses `HOME` and `USERPROFILE` under `TestRoot`, and before/after snapshots show that the real user profile is unchanged.
- **AC-7 Existing suites stay green**: `bash tests/test-sync-init.sh`, `bash tests/run-all.sh`, and the protocol validator pass on Fedora; the direct #14 parser guard passes in Git Bash on the VM. The unrelated full-script symlink fixture failure is tracked separately.
- A populated project-store migration runs under Windows PowerShell 5.1, preserves file content, and removes the legacy directory.
- **AC-8 The release ships**: v7.12.3 is merged, tagged, published, and visible through `gh release view`.

## Verification

1. Before the baseline on the VM, run `git rev-parse HEAD`, `git status --porcelain`, and `git log -1 --format=%h`. Stop when `git status --porcelain` is not empty. Confirm the clean clone identifies commit `78ee536a0d781a226f17e1cd888e435e70e34f97` or the explicitly approved later baseline.
2. On that identified VM clone, run these evidence commands before any edit.
3. Save the VM output and classify failures.
4. Add the regression test and its standalone entry point, then confirm it catches the three live defects.
5. Apply parser and fixture safety changes, commit, and push.
6. Rerun the verifier on the exact VM commit and fix confirmed follow-ons.
7. Run the focused Bash test and the full Fedora suite.
8. Run the final VM parser, list, verifier, and standalone Git Bash guard.
9. Review the implementation and fix every blocking finding.
10. Draft and approve the release text.
11. Run release validation and post-merge protocol validation.

## Peer Review Log

- Superseded: reviews 215-219 covered the large pre-evidence plan and do not approve this revision.
- Round 1: CHANGES REQUESTED. Six Major findings covered scope, VM identity, staged defects, fixture safety, release gates, and close approval.
- Round 2: CHANGES REQUESTED. Three High findings remained.
- Round 3: CHANGES REQUESTED. One Major finding required the `feature/` prefix.
- Round 4: APPROVED.
- Round 5: CHANGES REQUESTED. The path-probe exclusion narrowed approved scope.
- Round 6: APPROVED.
- Round 7: CHANGES REQUESTED. The Git Bash gate and symlink ticket were inconsistent.
- Round 8: CHANGES REQUESTED. The guard mode was referenced before it existed.
- Round 9: APPROVED.
- Implementation review: APPROVED. No blocking correctness, regression, isolation, or PowerShell compatibility finding.
- Final compatibility review: APPROVED after adding the PS 5.1 relative-path helper and populated-store evidence.

## Risks and Rollback

- The VM baseline may expose more than the parse defect. Approved sync, verifier, fixture, and regression-test failures stay in scope; unrelated findings use separate tickets.
- Windows PowerShell 5.1 and PowerShell 7 can diverge. Both are required for parser and list checks.
- Rollback is a revert before release. After release, ship a later PATCH revert.

## Close Sequence

- Repo: `KamranAzeem/Simple-AI-Workflow`; base `master`; branch `feature/sync-powershell-label-parse`; merge mode `direct`.
- Ticket: local mirror for GitHub #14.
- Baseline: clear `ai/notes/notes.md`, commit planning records, then open the feature branch.
- Implementation: record VM evidence, implement the parser and confirmed follow-ons, and keep independent defects separate.
- Verification: collect Fedora and VM evidence plus the APPROVED implementation review.
- Record: close the local ticket with this plan attached, delete the plan, and checkpoint on the branch.
- Commit: one final implementation commit carries the release records, closed ticket, checkpoint, and carried state.
- Merge: confirm a clean branch, squash merge, delete the branch, push, and run the post-merge protocol validator.
- GitHub #14 close: use the approved scrubbed close comment after merge.
- Release: use the approved v7.12.3 PATCH drafts for the tag and GitHub Release.
