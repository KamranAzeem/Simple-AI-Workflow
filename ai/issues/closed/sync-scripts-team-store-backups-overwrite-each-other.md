Reported: 2026-12-02
Reporter: Kamran Azeem
IssueType: Defect/Bugfix
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: The sync scripts back up both legacy team stores into one directory, so same-named files overwrite each other

Description:

`Migrate-TeamStore` in `support-files/sync-agents-md.ps1` (lines 674 and 678) and `migrate_team_store` in `support-files/sync-agents-md.sh` (lines 708 and 712) back up the legacy `team-knowledge` and `lessons` stores into the same `backups/scope-migration-<date>/team` directory. A file with the same relative path in both stores overwrites the first copy in the backup.

Verified facts:

- Both scripts pass one `$backup` path to both calls. `Backup-Store` copies the store contents into it with overwrite.
- The per-store verification runs before the second copy, so it passes and the overwrite is silent.
- The migrated originals are kept with unique names, so no live file is lost. The backup is incomplete.
- Found by peer review of the plan for GitHub issue 14. No fixture covers two legacy team stores with a shared filename.

Open decision:

- Back up each store into its own subdirectory in both scripts, and add a shared-filename fixture to the Bash and PowerShell checks. The backup layout changes, so any doc that names it needs a check.

---
2026-12-02
Filed from the issue 14 plan review. Not planned. The deferral out of the issue 14 plan was approved on 2026-12-02.

2026-12-04
Plan attached below. Verified `migrate_team_store` (`sync-agents-md.sh`) and `Migrate-TeamStore` (`sync-agents-md.ps1`) backup helpers support nested subdirectories (`.../team/team-knowledge` and `.../team/lessons`), leaving `README.md`'s parent `.../team/` path accurate. Plan peer review APPROVED (Round 2, `ai/code-review-reports/2026-12-04_18-30_review-227.md`).

Implemented separate backup subdirectories (`.../team/team-knowledge` and `.../team/lessons`) in `support-files/sync-agents-md.sh` (`migrate_team_store`) and `support-files/sync-agents-md.ps1` (`Migrate-TeamStore`). Updated `tests/test-sync-agents-md.sh` Case 8 / Case 8b and added `=== sync team store ===` (`-WhatIf` and real shared-filename collision checks) in `tests/verify-powershell-scripts.ps1`. Added `docs/announcements/v7.12.6.md`, updated the `README.md` banner, and updated `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh`.

Verification:

- Linux: `shellcheck` 0 issues, `markdownlint-cli2` 0 issues, `bash support-files/validate-protocol.sh` 8/8, `bash tests/run-all.sh` 36/36 (including Case 8 shared-filename backup preservation and Case 8b `--dry-run`).
- Windows 11 (`win11` VM, commit `2387d9c`): `tests/verify-powershell-scripts.ps1` passed `ALL CHECKS PASSED` under `pwsh` 7.7.0, and an isolated Windows PowerShell 5.1 team-store migration passed (`PS51_RC=0 B1_OK=True B2_OK=True`).
- Implementation peer review APPROVED (`ai/code-review-reports/2026-12-04_18-36_review-228.md`).

## Implementation Plan

# Plan: Separate team-store backup subdirectories in both sync scripts

Ticket: `ai/issues/open/sync-scripts-team-store-backups-overwrite-each-other.md`

## Goal

Prevent `team-knowledge` and `lessons` pre-migration backups from overwriting same-named files in `support-files/sync-agents-md.sh` and `support-files/sync-agents-md.ps1`.

## Evidence

- `support-files/sync-agents-md.sh` (`migrate_team_store`, lines 701-714): sets `backup="$user_dir/backups/scope-migration-$MIGRATION_DATE/team"` and passes that same `$backup` directory to `backup_store` for both `$old_a` (`team-knowledge`) and `$old_b` (`lessons`), where `cp -a "$src/." "$dest/"` overwrites matching relative paths silently after the first store's verification passes.
- `support-files/sync-agents-md.ps1` (`Migrate-TeamStore`, lines 679-692): sets `$backup = Join-Path -Path $userDir -ChildPath "backups/scope-migration-$migrationDate/team"` and passes that same `$backup` directory to `Backup-Store` for both `$oldA` (`team-knowledge`) and `$oldB` (`lessons`), where `Copy-Item -Force` overwrites matching relative paths silently after the first store's verification passes.
- Helper support verified by source read: `backup_store` (`mkdir -p "$dest"`) and `Backup-Store` (`New-Item -ItemType Directory -Force -Path $Dest`) both create nested target directories automatically.
- Test gap verified by inspection: `tests/test-sync-agents-md.sh` (Case 8, lines 163-173) uses distinct filenames (`team-knowledge/a.md` and `lessons/b.md`) and checks `$HOME/.ai/backups/scope-migration-$DATE/team/a.md`; `tests/verify-powershell-scripts.ps1` has no team-store migration case yet.
- Repo-wide `scope-migration` search: `README.md` (line 32) and `docs/announcements/v7.7.0.md` (lines 38, 51) name `<User AI Directory>/backups/scope-migration-<date>/team/` as the parent folder; `tests/test-scope-migration.sh` (line 117) checks `scope-migration-<date>/user/`.
- Release cone of influence: `tests/test-readme-shape.sh` (line 85) pins `| **v7.12.5`, and `tests/test-docs-audit.sh` (lines 206-209) pins `docs/announcements/v7.12.5.md` and the `README.md` banner link.

## Depth

Context plus acceptance criteria (`S`-sized defect fix).

## Context

Both sync scripts merge legacy `team-knowledge/` and `lessons/` into `<Team AI Directory>/knowledge/` with collision-safe `.migrated-<date>` suffixes, so live files survive, but their pre-migration backup step writes both legacy directories into one flat `.../team/` folder. Placing each legacy source under its own subdirectory (`.../team/team-knowledge/` and `.../team/lessons/`) preserves every backed-up file while keeping the documented `.../team/` parent path intact. `Test-BoundedPath` inside `support-files/sync-agents-md.ps1` stays out of scope under its own backlog item.

## Decisions (ADR)

- **D1 Separate backup subdirectories**: back up `$old_a` (`team-knowledge`) to `.../team/team-knowledge` and `$old_b` (`lessons`) to `.../team/lessons` in both `support-files/sync-agents-md.sh` and `support-files/sync-agents-md.ps1`.
- **D2 Preserve parent doc path**: keep `<User AI Directory>/backups/scope-migration-<date>/team/` in `README.md` (line 32) as the parent backup directory and leave historical `docs/announcements/v7.7.0.md` untouched.
- **D3 Shared-filename Bash and PowerShell fixtures**: update Case 8 in `tests/test-sync-agents-md.sh` for the two subdirectories and add a shared-filename (`shared.md`) collision case with distinct contents in both `tests/test-sync-agents-md.sh` and `tests/verify-powershell-scripts.ps1`.
- **D4 No protocol or policy changes**: keep `AGENTS.md`, policies, procedures, and `Test-BoundedPath` unchanged.
- **D5 Release `v7.12.6`**: ship as `v7.12.6`, drafting `docs/announcements/v7.12.6.md`, updating the `README.md` banner, and updating `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh`.

## Deltas

- `support-files/sync-agents-md.sh`: pass `"$backup/team-knowledge"` and `"$backup/lessons"` in `migrate_team_store`.
- `support-files/sync-agents-md.ps1`: pass `(Join-Path -Path $backup -ChildPath "team-knowledge")` and `(Join-Path -Path $backup -ChildPath "lessons")` in `Migrate-TeamStore`.
- `tests/test-sync-agents-md.sh`: update Case 8 to run `--dry-run` first (asserting `.../team/team-knowledge` and `.../team/lessons` in output with no disk writes), then run real migration and assert `.../team/team-knowledge/a.md`, `.../team/lessons/b.md`, distinct-content `shared.md` backup copies in both subdirectories, and merged live files under `$team/knowledge/`.
- `tests/verify-powershell-scripts.ps1`: add an isolated `=== sync team store ===` fixture (`-WhatIf` and real run under `$TestRoot` with `$isolatedProfile`) containing `shared.md` in both `team-knowledge` and `lessons`, asserting distinct backup contents, merged live files, removed legacy directories, and unchanged real profile.
- `docs/announcements/v7.12.6.md`: add `v7.12.6` release announcement per `ai/knowledge/release-practices.md`.
- `README.md`: update the top announcement banner to `v7.12.6`.
- `tests/test-readme-shape.sh`: update banner version check from `v7.12.5` to `v7.12.6`.
- `tests/test-docs-audit.sh`: add `v7.12.6` announcement and banner checks and mark the `v7.12.5` banner link absent in `README.md`.

## Acceptance Criteria

- **AC-1 Bash dry-run and migration preserve both backups**: in `tests/test-sync-agents-md.sh` Case 8, `--dry-run` names `.../team/team-knowledge` and `.../team/lessons` without writing, and real migration keeps `.../team/team-knowledge/shared.md` and `.../team/lessons/shared.md` with their original distinct contents while merging both into `$team/knowledge/`.
- **AC-2 PowerShell `-WhatIf` and migration preserve both backups**: in `tests/verify-powershell-scripts.ps1` on `win11`, `-WhatIf` previews both subdirectory backup paths without writing, and real migration keeps `...\team\team-knowledge\shared.md` and `...\team\lessons\shared.md` with their original distinct contents while merging both into `$teamDir\knowledge\` and leaving the real user profile unchanged.
- **AC-3 Static and full suites pass**: `shellcheck support-files/sync-agents-md.sh tests/test-sync-agents-md.sh tests/test-readme-shape.sh tests/test-docs-audit.sh`, `markdownlint-cli2` on changed markdown files, `bash support-files/validate-protocol.sh` (8/8), `bash tests/run-all.sh` (36/36), and `tests/verify-powershell-scripts.ps1` (`ALL CHECKS PASSED` on `win11`, including PowerShell parser checks across all `.ps1` files) all exit `0`.
- **AC-4 Release `v7.12.6` ships**: `docs/announcements/v7.12.6.md` and `README.md` banner are committed, `v7.12.6` is squash-merged to `master`, tagged (`git tag -a v7.12.6`), pushed, and published on GitHub Releases (`gh release view v7.12.6`).

## Verification

1. Run `shellcheck`, `bash tests/test-sync-agents-md.sh`, `bash tests/test-sync-init.sh --powershell-guard-only`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` on Linux.
2. Push `feature/sync-team-backup-subdirectories` to `origin`, check out that exact commit SHA on `win11` (`$env:USERPROFILE\Projects\Simple-AI-Workflow`), and run `tests/verify-powershell-scripts.ps1` under `pwsh` 7.7.0 (plus a `powershell` 5.1 team-store migration check with `PATH_PROBE_TIMEOUT=10` if cold `Start-Job` is exercised).
3. Restore the `win11` clone cleanly to `master` (`git status --short` empty).
4. Run `markdownlint-cli2` on `README.md`, `docs/announcements/v7.12.6.md`, and state/ticket/plan files, plus `bash tests/test-readme-shape.sh` and `bash tests/test-docs-audit.sh`.
5. Run `run-peer-review` on the implementation diff and touched files until `APPROVED`.

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-04_18-29_review-226.md`): `CHANGES REQUESTED` (1 Minor: align `tests/test-sync-agents-md.sh` delta with AC-1's Case 8 `--dry-run` check).
- Round 2 (`ai/code-review-reports/2026-12-04_18-30_review-227.md`): `APPROVED`. Round 1 finding resolved; no open Critical, Major, or Minor findings.
- Implementation review (`ai/code-review-reports/2026-12-04_18-36_review-228.md`): `APPROVED`. No Critical, Major, or Minor findings.

## Risks and Rollback

- **Same-day re-run collision**: if a user manually recreates `team-knowledge/` and reruns sync on the same calendar day, `.../team/team-knowledge` is overwritten as before; acceptable because `team-knowledge/` is removed on successful migration and cross-store overwrites are the defect being fixed.
- **Cold PS 5.1 `Test-BoundedPath` timing**: `Migrate-TeamStore` calls `Test-BoundedPath` (`Start-Job`); kept out of scope and covered by setting `PATH_PROBE_TIMEOUT=10` if running an extra PS 5.1 check.
- **Rollback**: revert the squash merge commit on `master` (or ship `v7.12.7` if already tagged and pushed).

## Close Sequence

- **Repo**: `KamranAzeem/Simple-AI-Workflow`; **Base**: `master`; **Branch**: `feature/sync-team-backup-subdirectories`; **Merge Mode**: `direct` (squash merge).
- **Ticket**: `ai/issues/open/sync-scripts-team-store-backups-overwrite-each-other.md`, moved to `ai/issues/in-progress/` when implementation starts on the branch, then moved to `ai/issues/closed/` with this plan attached under `## Implementation Plan` in the final branch commit before deleting `ai/plans/sync-scripts-team-store-backups-overwrite-each-other.md`.
- **Baseline**: commit current planning records (`ai/plans/sync-scripts-team-store-backups-overwrite-each-other.md`, `ai/issues/open/sync-scripts-team-store-backups-overwrite-each-other.md`) and carried state/checkpoint edits (`ai/state/progress.md`, `ai/state/next-steps.md`, `ai/daily-checkpoints/2026-12-04.md`) as a baseline chore commit on `master`, then verify `git status --short` is empty before opening `feature/sync-team-backup-subdirectories`.
- **Implementation and Verification**: open `feature/sync-team-backup-subdirectories`, move ticket to `ai/issues/in-progress/`, apply Bash and PowerShell script and test changes, push branch and verify exact commit SHA on `win11` and Linux (`36/36`, `8/8`), apply outbound-scrubbed `v7.12.6` release records (`docs/announcements/v7.12.6.md`, `README.md`, `tests/test-readme-shape.sh`, `tests/test-docs-audit.sh`), and obtain an `APPROVED` implementation peer review.
- **Record and Commit**: attach this plan to the closed ticket under `ai/issues/closed/`, delete the loose plan file, write the checkpoint (`ai/state/*` and `ai/daily-checkpoints/2026-12-04.md`) on the branch, and commit all branch work cleanly.
- **Merge and Release**: verify terminal gate (branch ahead of `master`, clean tree), squash-merge `feature/sync-team-backup-subdirectories` into `master`, delete the feature branch, push `master`, run `bash support-files/validate-protocol.sh` on `master`, create annotated tag `v7.12.6`, push `v7.12.6`, publish GitHub Release `v7.12.6`, and verify with `gh release view v7.12.6`.
