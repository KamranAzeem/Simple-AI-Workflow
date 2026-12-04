Reported: 2026-12-03
Reporter: Kamran Azeem
IssueType: Defect/Bugfix
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: path-probe.ps1 returns incorrect status for missing paths and times out on existing paths

Description:

`support-files/path-probe.ps1` violates its documented exit contract on the Windows VM.

Verified VM evidence:

- `win11` is a clean Windows 11 VM at the current workflow baseline.
- Under PowerShell 7.7.0, an existing directory exits 0, but a missing directory also exits 0.
- Under Windows PowerShell 5.1, the same existing directory exits 124 at the default 3-second timeout.
- With `PATH_PROBE_TIMEOUT=10`, Windows PowerShell 5.1 completes, but the missing directory still exits 0.
- The job error from `Get-ChildItem` is suppressed by `Receive-Job -ErrorAction SilentlyContinue`, and the script exits 0 without checking the completed job's failure state.
- This is separate from GitHub #14 and the `sync-agents-md.ps1` parser defect.

Expected:

- Existing readable directory: exit 0.
- Missing or unreadable directory: exit 1.
- A job that exceeds the configured timeout: exit 124.

---
2026-12-04
Plan attached below. Verified live `win11` baseline at `2df2d6e`: missing directory exited `0` on both `pwsh` 7.7.0 and `powershell` 5.1.26100.7920; `[PowerShell]::Create()` runspace prototype verified `0`/`1`/`124` in both shells. Plan peer review APPROVED (Round 2, `ai/code-review-reports/2026-12-04_17-55_review-224.md`).

Implemented `[PowerShell]::Create()`, `BeginInvoke`, `AsyncWaitHandle.WaitOne`, `EndInvoke` + `$ps.HadErrors`, and `[Environment]::Exit(124)` in `support-files/path-probe.ps1`. Updated `tests/test-path-probe.sh` and added real `path-probe.ps1` behavioral checks across `pwsh` 7 and `powershell` 5.1 plus `$probe` parser coverage in `tests/verify-powershell-scripts.ps1`. Added `docs/announcements/v7.12.5.md`, updated the `README.md` banner, and updated `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh`.

Verification:

- Linux: `shellcheck` 0 issues, `markdownlint-cli2` 0 issues, `bash support-files/validate-protocol.sh` 8/8, `bash tests/run-all.sh` 36/36.
- Windows 11 (`win11` VM, `pwsh` 7.7.0 and `powershell` 5.1.26100.7920): exact pushed commit `b08df58` passed `tests/verify-powershell-scripts.ps1` (`ALL CHECKS PASSED`, parsing all 4 `.ps1` scripts and passing readable/empty `0` and missing/file-as-parent `1` in both shells) and exited `124` in 2.1s (`pwsh`) and 3.9s (`powershell`) on uncached hung UNC targets.
- Implementation peer review APPROVED (`ai/code-review-reports/2026-12-04_17-59_review-225.md`).

## Implementation Plan

# Plan: Fix PowerShell path probe exit status and timeout behavior

Ticket: `ai/issues/open/powershell-path-probe-returns-wrong-status.md`

## Goal

Make `support-files/path-probe.ps1` honor its documented exit contract (`0` reachable, `1` missing or unreadable, `124` timeout, `2` no bounded mechanism) on both PowerShell 7 and Windows PowerShell 5.1.

## Evidence

- Ticket evidence (`2026-12-03`): on `win11`, `support-files/path-probe.ps1` exited `0` for missing directories on PowerShell 7.7.0 and Windows PowerShell 5.1, and timed out (`124`) on existing paths at 3 seconds under Windows PowerShell 5.1.
- Source inspection (`support-files/path-probe.ps1`, lines 21-36): `Receive-Job -Job $job -ErrorAction SilentlyContinue` suppresses the `Get-ChildItem` error and exits `0` without checking `$job.State` or `$job.ChildJobs`; `Start-Job` spawns a separate `powershell.exe` child process whose startup on Windows PowerShell 5.1 can exceed the 3-second default timeout.
- Live `win11` baseline at `2df2d6e` (`2026-12-04`):
  - Under `pwsh` 7.7.0: readable directory exited `0`, missing directory exited `0` (defect) with both default 3s and `PATH_PROBE_TIMEOUT=10`.
  - Under `powershell` 5.1.26100.7920: readable directory exited `0`, missing directory exited `0` (defect) with both default 3s and `PATH_PROBE_TIMEOUT=10`.
- Live `win11` runspace prototype (`2026-12-04`):
  - `[PowerShell]::Create()` with `AsyncWaitHandle.WaitOne($timeout * 1000)` completed in ~0.6s on Windows PowerShell 5.1 and ~1.0s on `pwsh` 7.7.0 for readable (`0`) and missing (`1`) directories.
  - Using plain `exit 124` on timeout waited ~22s for the blocked SMB thread during CLR shutdown; using `[Environment]::Exit(124)` returned `124` in 1.9s on `pwsh` 7.7.0 and 3.7s on Windows PowerShell 5.1.
- Test cone of influence: `tests/test-path-probe.sh` (line 49) greps `path-probe.ps1` for `Start-Job` and `Wait-Job`; `tests/verify-powershell-scripts.ps1` does not yet exercise `path-probe.ps1`; `support-files/validate-protocol.sh` (line 439) checks that `support-files/path-probe.ps1` exists.
- Release cone of influence: `tests/test-readme-shape.sh` (line 85) pins `| **v7.12.4`, and `tests/test-docs-audit.sh` (lines 202-205) pins `docs/announcements/v7.12.4.md` and the `README.md` banner link.

## Depth

Context plus acceptance criteria (`S`-sized defect fix).

## Context

`support-files/path-probe.ps1` must complete well under the 3-second default timeout on both PowerShell 7 and Windows PowerShell 5.1, fail with exit `1` when `Get-ChildItem` fails on a missing or unreadable path, and exit `124` promptly without hanging when a network or UNC target stalls. Replacing `Start-Job` / `Wait-Job` with an in-process `[PowerShell]::Create()` runspace removes child-process startup overhead on Windows PowerShell 5.1, checking `EndInvoke` plus `$ps.HadErrors` catches missing and unreadable paths, and calling `[Environment]::Exit(124)` after `BeginStop` exits immediately on timeout. `Test-BoundedPath` inside `support-files/sync-agents-md.ps1` is a separate helper outside this ticket's `path-probe.ps1` scope.

## Decisions (ADR)

- **D1 Bounded in-process runspace**: replace `Start-Job` / `Wait-Job` in `support-files/path-probe.ps1` with `[PowerShell]::Create()` plus `$async.AsyncWaitHandle.WaitOne($timeout * 1000)` so Windows PowerShell 5.1 does not spend seconds spawning a job child process.
- **D2 Check completion errors**: call `[void]$ps.EndInvoke($async)` and inspect `$ps.HadErrors` inside `try/catch` so missing or ACL-denied directories exit `1` instead of `0`.
- **D3 Immediate timeout exit**: on timeout (`-not $async.AsyncWaitHandle.WaitOne(...)`), invoke `[void]$ps.BeginStop($null, $null)` and `[Environment]::Exit(124)` without calling blocking `$ps.Dispose()`, preventing a 21-second CLR shutdown hang on stalled SMB calls.
- **D4 Update static and Windows tests**: update `tests/test-path-probe.sh` to assert `[PowerShell]::Create()` and `AsyncWaitHandle.WaitOne` in `support-files/path-probe.ps1`, and add real `path-probe.ps1` checks (readable, empty, missing, and ACL-denied directories) to `tests/verify-powershell-scripts.ps1`.
- **D5 Release `v7.12.5`**: ship this fix as `v7.12.5` (incrementing the third digit after `v7.12.4`), drafting `docs/announcements/v7.12.5.md`, updating the `README.md` banner, and updating `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh` with no protocol/policy/ADR changes.

## Deltas

- `support-files/path-probe.ps1`: replace `Start-Job`/`Wait-Job` with `[PowerShell]::Create()`, `BeginInvoke`, `AsyncWaitHandle.WaitOne`, `EndInvoke` + `$ps.HadErrors` error detection, and `[Environment]::Exit(124)` on timeout (exiting `2` if `[PowerShell]::Create()` is unavailable).
- `tests/test-path-probe.sh`: update line 49 static check from `Start-Job`/`Wait-Job` to `[PowerShell]::Create` and `AsyncWaitHandle.WaitOne`.
- `tests/verify-powershell-scripts.ps1`: add real `path-probe.ps1` behavioral checks (existing directory, empty directory, missing directory, and ACL-denied directory) under `pwsh` 7 and `powershell` 5.1 when available, add `$probe` (`support-files/path-probe.ps1`) to the script's parser loop, and keep the real user profile isolated.
- `docs/announcements/v7.12.5.md`: add `v7.12.5` release announcement per `ai/knowledge/release-practices.md`.
- `README.md`: update the top announcement banner to `v7.12.5`.
- `tests/test-readme-shape.sh`: update banner version check from `v7.12.4` to `v7.12.5`.
- `tests/test-docs-audit.sh`: add `v7.12.5` announcement and banner checks and mark the `v7.12.4` banner link absent in `README.md`.

## Acceptance Criteria

- **AC-1 Readable and empty directories exit 0 fast**: under both `pwsh` 7.7.0 and Windows PowerShell 5.1 on `win11`, `support-files/path-probe.ps1` with default 3-second timeout exits `0` on existing readable and empty directories without timing out.
- **AC-2 Missing and unreadable directories exit 1**: under both `pwsh` 7.7.0 and Windows PowerShell 5.1 on `win11`, `support-files/path-probe.ps1` exits `1` on a missing path and on an ACL-denied directory with both default 3-second timeout and `PATH_PROBE_TIMEOUT=10`.
- **AC-3 Stalled path exits 124 promptly**: under both `pwsh` 7.7.0 and Windows PowerShell 5.1 on `win11`, `support-files/path-probe.ps1` with `PATH_PROBE_TIMEOUT=1` against an uncached blackhole UNC path exits `124` in under 6 seconds (without waiting for the 21-second SMB timeout).
- **AC-4 Static and full suites pass**: `tests/verify-powershell-scripts.ps1` passes `ALL CHECKS PASSED` on `win11` (including profile isolation and PowerShell parser checks across all `.ps1` files), `shellcheck tests/test-path-probe.sh tests/test-readme-shape.sh tests/test-docs-audit.sh` passes, `markdownlint-cli2` reports 0 issues, `bash support-files/validate-protocol.sh` passes 8/8, and `bash tests/run-all.sh` passes all 36 scripts on Linux.
- **AC-5 Release `v7.12.5` ships**: `docs/announcements/v7.12.5.md` and `README.md` banner are committed, `v7.12.5` is squash-merged to `master`, tagged (`git tag -a v7.12.5`), pushed, and published on GitHub Releases (`gh release view v7.12.5`).

## Verification

1. On Linux before and after edits, run `bash tests/test-path-probe.sh`, `bash tests/test-sync-init.sh --powershell-guard-only`, `shellcheck`, and `bash support-files/validate-protocol.sh`.
2. Push `feature/powershell-path-probe-status` to `origin`, check out that exact commit SHA on `win11` (`$env:USERPROFILE\Projects\Simple-AI-Workflow`), and run:
   - `tests/verify-powershell-scripts.ps1` under `pwsh` 7.7.0 (including `path-probe.ps1` readable, empty, missing, and ACL-denied cases plus PS 5.1 checks and `.ps1` parser checks).
   - Direct `pwsh` 7.7.0 and `powershell` 5.1.26100.7920 invocations of `support-files/path-probe.ps1` with `PATH_PROBE_TIMEOUT=1` against distinct uncached TEST-NET UNC paths (`\\203.0.113.11\share` and `\\203.0.113.12\share`), asserting exit `124` and elapsed time under 6 seconds.
3. Restore the `win11` clone cleanly to `master` (`git status --short` empty).
4. Run `markdownlint-cli2` on `README.md`, `docs/announcements/v7.12.5.md`, and state/ticket/plan files, `bash tests/run-all.sh` (36/36), and `bash support-files/validate-protocol.sh` (8/8).
5. Run `run-peer-review` on the implementation diff and touched files until `APPROVED`.

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-04_17-54_review-223.md`): `CHANGES REQUESTED` (1 Major, 2 Minor: add carried state/checkpoint files to Baseline, include `$probe` in the `verify-powershell-scripts.ps1` parser loop delta, and note `Test-BoundedPath` in `sync-agents-md.ps1` is out of scope).
- Round 2 (`ai/code-review-reports/2026-12-04_17-55_review-224.md`): `APPROVED`. All Round 1 findings resolved; no open Critical, Major, or Minor findings.
- Implementation review (`ai/code-review-reports/2026-12-04_17-59_review-225.md`): `APPROVED`. No Critical, Major, or Minor findings.

## Risks and Rollback

- **In-process caller exit risk**: `[Environment]::Exit(124)` terminates the hosting PowerShell process if `path-probe.ps1` is invoked in-process without a child shell; mitigated because `load-context.md` and `tests/verify-powershell-scripts.ps1` invoke `path-probe.ps1` as a standalone script (`pwsh -File` / `powershell -File`), and documented in the script synopsis.
- **Negative SMB cache in repeated UNC timeout checks**: Windows caches failed SMB host lookups per IP; mitigated by using distinct uncached TEST-NET IPs during manual timeout verification and keeping the deterministic automated verifier free of network dependencies.
- **Rollback**: revert the squash merge commit on `master` (or ship `v7.12.6` if already tagged and pushed).

## Close Sequence

- **Repo**: `KamranAzeem/Simple-AI-Workflow`; **Base**: `master`; **Branch**: `feature/powershell-path-probe-status`; **Merge Mode**: `direct` (squash merge).
- **Ticket**: `ai/issues/open/powershell-path-probe-returns-wrong-status.md`, moved to `ai/issues/in-progress/` when implementation starts on the branch, then moved to `ai/issues/closed/` with this plan attached under `## Implementation Plan` in the final branch commit before deleting `ai/plans/powershell-path-probe-returns-wrong-status.md`.
- **Baseline**: commit current planning records (`ai/plans/powershell-path-probe-returns-wrong-status.md`, `ai/issues/open/powershell-path-probe-returns-wrong-status.md`) and carried state/checkpoint edits (`ai/state/context.md`, `ai/state/progress.md`, `ai/daily-checkpoints/2026-12-04.md`) as a baseline chore commit on `master`, then verify `git status --short` is empty before opening `feature/powershell-path-probe-status`.
- **Implementation and Verification**: open `feature/powershell-path-probe-status`, move ticket to `ai/issues/in-progress/`, update `support-files/path-probe.ps1`, `tests/test-path-probe.sh`, and `tests/verify-powershell-scripts.ps1`, push branch and verify exact commit SHA on `win11` (`pwsh` 7.7.0 and `powershell` 5.1) and Linux (`36/36`, `8/8`), apply outbound-scrubbed `v7.12.5` release records (`docs/announcements/v7.12.5.md`, `README.md`, `tests/test-readme-shape.sh`, `tests/test-docs-audit.sh`), and obtain an `APPROVED` implementation peer review.
- **Record and Commit**: attach this plan to the closed ticket under `ai/issues/closed/`, delete the loose plan file, write the checkpoint (`ai/state/*` and `ai/daily-checkpoints/2026-12-04.md`) on the branch, and commit all branch work cleanly.
- **Merge and Release**: verify terminal gate (branch ahead of `master`, clean tree), squash-merge `feature/powershell-path-probe-status` into `master`, delete the feature branch, push `master`, run `bash support-files/validate-protocol.sh` on `master`, create annotated tag `v7.12.5`, push `v7.12.5`, publish GitHub Release `v7.12.5`, and verify with `gh release view v7.12.5`.
