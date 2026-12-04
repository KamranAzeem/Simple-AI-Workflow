Reported: 2026-12-03
Reporter: Kamran Azeem
IssueType: Defect/Bugfix
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: test-sync-init.sh aborts on the dangling-symlink fixture in Git Bash for Windows

Description:

The full `tests/test-sync-init.sh` run reaches the dangling `AGENTS.md` fixture and aborts before the later PowerShell guard.

Verified VM evidence:

- Git Bash 5.3.15 runs the script from the `win11` clone.
- `ln -s missing <work>/symlink-agents/AGENTS.md` fails with `No such file or directory` even though the destination parent exists.
- A direct smoke test reproduces the same `ln` behavior.
- The failure is unrelated to `sync-agents-md.ps1` and the #14 parser fix.

Expected:

- The test handles platforms where a dangling symlink cannot be created.
- Linux behavior remains covered.
- A Windows skip or equivalent positive check is visible and does not hide later tests.

---
2026-12-04
Plan attached below. Verified live `win11` Git Bash 5.3.15 baseline (`MSYS` unset): Case 6 exits `1` on `ln -s missing` and existing-target `ln -s` creates a regular file copy (`-L` false), so all four symlink cases (6, 7, 7b, and 15 `clone3`) are included. Plan peer review APPROVED (Round 2, `ai/code-review-reports/2026-12-04_17-36_review-221.md`).

Implemented `try_symlink` and `is_windows_shell` in `tests/test-sync-init.sh`, wrapping Cases 6, 7, 7b, and 15 `clone3` and adding Case 19 (stubbed `ln` copy-fallback cleanup and Linux fail-closed assertions). Added `docs/announcements/v7.12.4.md`, updated the `README.md` banner, and updated `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh`.

Verification:

- Linux: `shellcheck` 0 issues, `markdownlint-cli2` 0 issues, `bash support-files/validate-protocol.sh` 8/8, `bash tests/run-all.sh` 36/36.
- Windows 11 (`win11` VM, Git Bash 5.3.15): exact pushed commit `0113aff` exited `0`, printed `SKIP:` for Cases 6, 7, 7b, and 15 `clone3`, and passed Cases 8 through 19 (including the Case 18 `pwsh` parser check).
- Implementation peer review APPROVED (`ai/code-review-reports/2026-12-04_17-44_review-222.md`).

## Implementation Plan

# Plan: Handle Git Bash symlink limitations in test-sync-init.sh

Ticket: `ai/issues/open/git-bash-dangling-symlink-fixture-fails-on-windows.md`

## Goal

Keep `tests/test-sync-init.sh` running cleanly end-to-end on Git Bash for Windows across all four symlink fixture cases without weakening symlink refusal coverage on Linux.

## Evidence

- Ticket evidence (`2026-12-03`): on `win11`, Git Bash 5.3.15 aborts `tests/test-sync-init.sh` at Case 6 (`ln -s missing "$t/AGENTS.md"`) with `No such file or directory`, hiding Cases 7 through 18 (including the Case 18 PowerShell guard).
- Live `win11` baseline (`2026-12-04`, VM clone `8e166b1`): `bash tests/test-sync-init.sh` passed Cases 0 through 5 and exited `1` at Case 6 with `ln: failed to create symbolic link '.../symlink-agents/AGENTS.md': No such file or directory`.
- Live `win11` symlink probe (`2026-12-04`, GNU bash `5.3.15(2)-release`, `MSYS` unset):
  - `ln -s missing "$d/dangling"` exited `1` with `[ -L "$d/dangling" ]` false.
  - `ln -s "$d/real" "$d/existing"` exited `0`, but created a regular file copy (`[ -L "$d/existing" ]` false, `[ -f "$d/existing" ]` true).
- Local Linux run (`tests/test-sync-init.sh`, lines 245-268 and 390-399): Cases 6, 7, 7b, and 15 `clone3` create symlinks (`missing`, `$WORK/real-custom`, `$WORK/real-mixed`, and `$clone3/real-preset`) and require `[ -L ]` symlink refusal behavior.
- Existing precedent: `tests/verify-powershell-scripts.ps1` (lines 242-256) wraps `New-Item -ItemType SymbolicLink` in `try/catch` and emits `SKIP: init symlink case (platform cannot create symlinks)` when the platform blocks symlinks.
- Release cone of influence: `tests/test-readme-shape.sh` (line 90) pins `| **v7.12.3` in `README.md`, and `tests/test-docs-audit.sh` (lines 199-203) pins `docs/announcements/v7.12.3.md` and banner link checks.
- Local working tree before planning: `master` at `e5f4e68` with uncommitted edits in `ai/state/context.md`, `ai/state/progress.md`, and `ai/daily-checkpoints/2026-12-04.md`.

## Depth

Context plus acceptance criteria (`S`-sized defect fix).

## Context

`tests/test-sync-init.sh` enables `set -euo pipefail`. On Windows without native symlink support, Git Bash (`MSYS` unset) fails on dangling symlinks (`ln -s missing`) and silently falls back to copying files when the target exists (`ln -s real link`). Because Case 6 aborts immediately, Cases 7, 7b, 15 `clone3`, and all remaining cases (8 through 18) never execute on Windows. Guarding only Case 6 would immediately expose failures in Cases 7, 7b, and 15 `clone3` because copied files fail `test -L` and trigger regular-file or valid-preset paths instead of symlink refusal.

## Decisions (ADR)

- **D1 Scope covers all four symlink cases**: update Cases 6, 7, 7b, and 15 `clone3` in `tests/test-sync-init.sh` through one shared `try_symlink` helper.
- **D2 Verify both `ln -s` and `test -L`**: `try_symlink` returns non-zero if `ln -s` fails or if `[ -L "$link" ]` is false, and deletes any fallback regular copy created at `"$link"`.
- **D3 Fail closed on non-Windows**: when `try_symlink` fails on non-Windows (`uname -s` not matching `MINGW*`, `MSYS*`, or `CYGWIN*`), fail the test case rather than skipping so Linux coverage can never silently drop. On Windows POSIX shims (`MINGW*`, `MSYS*`, `CYGWIN*`), print a visible `SKIP:` message and leave `fail` unchanged so Cases 8 through 18 still run.
- **D4 No production or protocol changes**: keep `support-files/sync-agents-md.sh`, `support-files/sync-agents-md.ps1`, `AGENTS.md`, policies, and procedures unchanged.
- **D5 Release `v7.12.4`**: bump the third version digit by one after `v7.12.3`, drafting `docs/announcements/v7.12.4.md`, updating the `README.md` banner, and updating `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh` with user approval of the release text before merging.

## Deltas

- `tests/test-sync-init.sh`: add a `try_symlink` helper and wrap Cases 6, 7, 7b, and 15 `clone3` (skipping the entire `clone3` block on Windows when `try_symlink` returns non-zero, after cleaning any fallback copy) so Windows Git Bash without symlink support prints visible `SKIP:` lines while Linux runs all four cases and fails closed on any symlink failure.
- `docs/announcements/v7.12.4.md`: add user-approved `v7.12.4` announcement per `ai/knowledge/release-practices.md`.
- `README.md`: update the top announcement banner to `v7.12.4`.
- `tests/test-readme-shape.sh`: update the banner version check from `v7.12.3` to `v7.12.4`.
- `tests/test-docs-audit.sh`: add `v7.12.4` announcement and banner checks and mark the `v7.12.3` banner link absent in `README.md`.

## Acceptance Criteria

- **AC-1 Windows Git Bash completes the full suite**: on `win11` in Git Bash 5.3.15 (`MSYS` unset), `bash tests/test-sync-init.sh` exits `0`, prints `SKIP:` lines for Cases 6, 7, 7b, and 15 `clone3`, and executes Cases 8 through 18 (including Case 18 PowerShell label guard and `pwsh` parser check when `pwsh` is on `PATH`).
- **AC-2 Linux keeps full symlink coverage**: on Linux, `bash tests/test-sync-init.sh` exits `0`, runs Cases 6, 7, 7b, and 15 `clone3` to completion (`PASS:`), emits zero `SKIP:` lines, and fails closed if `try_symlink` cannot create a real `[ -L ]` symlink on Linux.
- **AC-3 Fallback copy cleanup holds**: when `ln -s` creates a regular file copy instead of a symlink (`! -L`), `try_symlink` removes the fallback copy so no stale file remains in `$WORK`, proven by a stubbed `ln` test case that copies instead of symlinking.
- **AC-4 Static and full suites pass**: `shellcheck tests/test-sync-init.sh tests/test-readme-shape.sh tests/test-docs-audit.sh`, `markdownlint-cli2` on changed markdown files, `bash tests/test-readme-shape.sh` (`README.md` at most 250 lines), `bash tests/test-docs-audit.sh`, `bash support-files/validate-protocol.sh` (8/8), and `bash tests/run-all.sh` (36/36) all exit `0`.
- **AC-5 Release `v7.12.4` ships**: `docs/announcements/v7.12.4.md` and `README.md` banner match user-approved text, `v7.12.4` is squash-merged to `master`, tagged (`git tag -a v7.12.4`), pushed, and published on GitHub Releases (`gh release view v7.12.4`).

## Verification

1. On Linux before and after the change, run `bash tests/test-sync-init.sh`, `shellcheck tests/test-sync-init.sh`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh`.
2. Verify AC-2 and AC-3 on Linux with a stubbed `ln` in a throwaway directory (`PATH="$stub:$PATH"`, where the stub `ln` copies an existing target or exits `1` on missing target) to confirm `try_symlink` removes any fallback copy (`! -e "$link"`), prints `SKIP:` under an overridden Windows-like branch or fails closed on Linux.
3. Push `feature/git-bash-dangling-symlink-fixture` to `origin`, fetch and check out that exact commit SHA on the `win11` clone (`$env:USERPROFILE\Projects\Simple-AI-Workflow` / `$HOME/Projects/Simple-AI-Workflow`), run `C:\Program Files\Git\bin\bash.exe -lc 'cd "$HOME/Projects/Simple-AI-Workflow" && bash tests/test-sync-init.sh'` over WinRM, capture the full pass output and four `SKIP:` lines, then restore the `win11` clone to clean `master` (`git status --short` empty).
4. Run `markdownlint-cli2` on `README.md`, `docs/announcements/v7.12.4.md`, and state/ticket/plan files, plus `bash tests/test-readme-shape.sh` and `bash tests/test-docs-audit.sh`.
5. Run `run-peer-review` on the implementation diff and touched files until `APPROVED`.

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-04_17-34_review-220.md`): `CHANGES REQUESTED` (3 Major, 2 Minor: ticket move to `in-progress/`, baseline clean-tree wording, unambiguous VM branch-push delivery, AC-2/AC-3 stubbed `ln` verification, portable `$HOME`/`$env:USERPROFILE` path, and Case 15 `clone3` full-block skip).
- Round 2 (`ai/code-review-reports/2026-12-04_17-36_review-221.md`): `APPROVED`. All Round 1 findings resolved; no open Critical, Major, or Minor findings.
- Implementation review (`ai/code-review-reports/2026-12-04_17-44_review-222.md`): `APPROVED`. No Critical, Major, or Minor findings.

## Risks and Rollback

- **Silent skip risk on Linux**: mitigated by failing closed when `uname -s` is not `MINGW*`, `MSYS*`, or `CYGWIN*`.
- **Developer Mode / `winsymlinks:nativestrict` on Windows**: if a Windows host *can* create native symlinks (`ln -s` succeeds and `-L` is true), `try_symlink` succeeds and executes all four symlink assertions normally without skipping.
- **Rollback**: revert the squash merge commit on `master` (or ship `v7.12.5` if already tagged and pushed).

## Close Sequence

- **Repo**: `KamranAzeem/Simple-AI-Workflow`; **Base**: `master`; **Branch**: `feature/git-bash-dangling-symlink-fixture`; **Merge Mode**: `direct` (squash merge).
- **Ticket**: `ai/issues/open/git-bash-dangling-symlink-fixture-fails-on-windows.md`, moved to `ai/issues/in-progress/` when implementation starts on the branch, then moved to `ai/issues/closed/` with this plan attached under `## Implementation Plan` in the final branch commit before deleting `ai/plans/git-bash-dangling-symlink-fixture.md`.
- **Baseline**: commit current planning records (`ai/plans/git-bash-dangling-symlink-fixture.md`, `ai/issues/open/git-bash-dangling-symlink-fixture-fails-on-windows.md`) and current carried state/checkpoint edits (`ai/state/context.md`, `ai/state/progress.md`, `ai/daily-checkpoints/2026-12-04.md`) as a baseline chore commit on `master`, then verify `git status --short` is empty before opening `feature/git-bash-dangling-symlink-fixture`.
- **Implementation and Verification**: open `feature/git-bash-dangling-symlink-fixture`, move the ticket to `ai/issues/in-progress/`, apply `tests/test-sync-init.sh` changes, push the branch and verify the exact pushed commit SHA on Linux and `win11` Git Bash 5.3.15, draft and obtain user approval for `docs/announcements/v7.12.4.md` and `README.md` banner, update `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh`, pass `shellcheck`, `markdownlint-cli2`, `validate-protocol.sh` (8/8), `tests/run-all.sh` (36/36), and obtain an `APPROVED` implementation peer review.
- **Record and Commit**: attach this plan to the closed ticket under `ai/issues/closed/`, delete the loose plan file, write the checkpoint (`ai/state/*` and `ai/daily-checkpoints/2026-12-04.md`) on the branch, and commit all branch work cleanly.
- **Merge and Release**: verify terminal gate (branch ahead of `master`, clean tree), squash-merge `feature/git-bash-dangling-symlink-fixture` into `master`, delete the feature branch, push `master`, run `bash support-files/validate-protocol.sh` on `master`, create annotated tag `v7.12.4`, push `v7.12.4`, publish GitHub Release `v7.12.4` with the approved release notes, and verify with `gh release view v7.12.4`.
