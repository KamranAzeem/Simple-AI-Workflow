# Plan: Fix the PowerShell sync script from verified Windows evidence

Ticket: GitHub issue 14 at <https://github.com/KamranAzeem/Simple-AI-Workflow/issues/14>, mirrored as `ai/issues/open/sync-agents-md-ps1-parse-error-under-powershell-7.md`.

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
- **D5 Windows gate**: do not close the work until the VM passes the parser, `-ListPresets`, `tests/verify-powershell-scripts.ps1`, and the Git Bash suite.
- **D6 Fixture safety**: initialize the verifier's `proj-new`, isolate `HOME` and `USERPROFILE` under `TestRoot`, and prove the real profile is unchanged. Source review confirms these are required before the verifier is safe to run.
- **D7 Out of scope**: leave the shared team-backup destination collision and the `path-probe.ps1` status defect in their own tickets.
- **D8 Release**: ship the fix as PATCH v7.12.3 after the implementation and Windows evidence pass.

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
- **AC-7 Existing suites stay green**: `bash tests/test-sync-init.sh`, `bash tests/run-all.sh`, and the protocol validator pass on Fedora; the test script also passes in Git Bash on the VM after the fix.
- **AC-8 The release ships**: v7.12.3 is merged, tagged, published, and visible through `gh release view`.

## Verification

1. Before the baseline on the VM, run `git rev-parse HEAD`, `git status --porcelain`, and `git log -1 --format=%h`. Stop when `git status --porcelain` is not empty. Confirm the clean clone identifies commit `78ee536a0d781a226f17e1cd888e435e70e34f97` or the explicitly approved later baseline.
2. On that identified VM clone, run these evidence commands before any edit:
   - `pwsh -NoProfile -Command '$PSVersionTable.PSVersion'`
   - `powershell -NoProfile -Command '$PSVersionTable.PSVersion'`
   - `bash --version`
   - `pwsh -NoProfile -File .\support-files\sync-agents-md.ps1 -ListPresets`
   - `pwsh -NoProfile -ExecutionPolicy Bypass -File .\tests\verify-powershell-scripts.ps1`
3. Save the VM output in the issue work context and classify each failure as parse defect, confirmed follow-on defect, fixture defect, or out of scope.
4. Add the failing regression case first and confirm it catches the three live defects.
5. Apply the three braced-variable edits plus the source-confirmed fixture safety changes: initialize `proj-new`, isolate `HOME` and `USERPROFILE` under `TestRoot` for child processes, and add the profile before/after proof. Commit and push that safe diagnostic branch commit.
6. On the clean VM checkout of that exact commit, rerun the verifier to expose hidden follow-on failures. Apply only follow-on changes confirmed by this isolated post-parse-fix run.
7. Run the focused Bash test and the full Fedora suite.
8. Fetch and check out the final pushed branch commit in the VM; record its `HEAD` and clean state. Run the parser, list, verification, and Git Bash checks there.
9. Review the implementation, fix every blocking finding, and rerun the failed checks.
10. Draft the announcement, README banner change, issue close comment, and GitHub release body in a temporary file. Apply the outbound content scrub and category report to the two external texts, show every exact draft for user edits, and wait for approval.
11. Update release files, run markdownlint, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, and the full suite before merge. After the squash merge, run the protocol validator on `master` and require 8/8 before tagging or publishing.

## Peer Review Log

- Superseded: reviews 215-219 covered the large pre-evidence plan and are retained in the daily checkpoint and old code-review reports. They do not approve this revision.
- Round 1: CHANGES REQUESTED. Six Major findings covered the dirty-tree baseline, VM source identity, staged hidden failures, fixture safety, release gates, and the GitHub close.
- Round 2: CHANGES REQUESTED. Three High findings remained on the VM worktree, profile isolation, and release gates.
- Round 3: CHANGES REQUESTED. One Major finding required the `feature/` branch prefix.
- Round 4: APPROVED. No blocking finding remains. Live VM and implementation execution remain not checked.
- Round 5: CHANGES REQUESTED. The path-probe exclusion wording narrowed the approved verifier and fixture scope.
- Round 6: APPROVED. The verifier scope is restored, and the independent path-probe defect stays out of #14.

## Risks and Rollback

- The VM baseline may expose more than the parse defect. The plan permits failures in the approved sync, verifier, fixture, and regression-test paths; unrelated findings require a follow-up ticket. The path-probe defect is now such a ticket.
- The Windows fixture currently assumes test shapes that may fail independently of the parser. Only confirmed blockers are changed.
- Windows PowerShell 5.1 and PowerShell 7 can diverge. Both are required for the parser and list-mode checks.
- Rollback is a revert of the squash commit before release. After release, ship a v7.12.4 revert.

## Close Sequence

- Repo: `KamranAzeem/Simple-AI-Workflow`; base `master`; branch `feature/sync-powershell-label-parse`; merge mode `direct`.
- Ticket: local mirror `ai/issues/open/sync-agents-md-ps1-parse-error-under-powershell-7.md` and GitHub #14.
- Baseline: before committing, the human moves or commits `ai/notes/notes.md` and reports the action. The chore commit on `master` then carries exactly `ai-customization.md`, the local issue files, this plan, `ai/state/`, all current untracked daily checkpoints from 2026-11-27 onward, `ai/knowledge/boot-baseline-token-cost-levers.md`, and `ai/knowledge/windows-test-vm-powershell-access.md`. Verify no other dirty path remains.
- Implementation: after the baseline chore commit, verify a clean tree and the baseline path list, then open the branch and move the local ticket to `in-progress/`.
- Verification: collect the Fedora and VM output named in AC-1 through AC-7, plus the implementation review verdict.
- Record: attach this plan to the local ticket, replace the active plan link, move the ticket to `closed/`, delete the plan file, and checkpoint on the branch.
- Commit: one final implementation commit carries the implementation, closed ticket, checkpoint, and carried state.
- Merge: confirm `master` resolves, the branch is ahead, and the tree is clean; then squash-merge, delete the branch, and push. Run `bash support-files/validate-protocol.sh` on the merged `master` and require 8/8, then verify the merged commit before any external update.
- GitHub #14 close: prepare an exact close comment with the merged commit and verification result, apply the outbound content scrub and category report, show it to the user, and wait for explicit approval before closing the issue.
- Release: after separate approval of the scrubbed release text and category report, create and push annotated tag `v7.12.3`, publish the GitHub Release, and verify the tag, release, announcement, and README banner.
