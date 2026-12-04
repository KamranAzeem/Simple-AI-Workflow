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
Planned at `ai/plans/sync-scripts-team-store-backups-overwrite-each-other.md` (depth: Context plus acceptance criteria, S, target release `v7.12.6`). Verified `migrate_team_store` (`sync-agents-md.sh`) and `Migrate-TeamStore` (`sync-agents-md.ps1`) backup helpers support nested subdirectories (`.../team/team-knowledge` and `.../team/lessons`), leaving `README.md`'s parent `.../team/` path accurate. Plan peer review APPROVED (Round 2, `ai/code-review-reports/2026-12-04_18-30_review-227.md`).
