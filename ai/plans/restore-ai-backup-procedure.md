# Plan: Add Restore AI Backup Procedure

## Goal

Add `ai/procedures/restore-ai.md` (`# PROCEDURE RESTORE-AI`) with triggers `restore ai` and `restore ai state` so users can safely locate the latest matching project backup archive (`.tar.gz` or `.zip`) from `[User AI Backups Directory]`, inspect its age and entries, get warned when a backup is stale or would overwrite newer work, restore only missing files by default on confirmation across Linux/Bash, Git Bash, and Windows PowerShell, rewrite `README.md` prose in the user's conversational voice (`<= 250` lines) while keeping its structure, and ship the release as `v7.13.0` (`MINOR`).

## Evidence

- `ai/issues/open/restore-ai-backup-procedure.md` (P2, M): specifies creating `ai/procedures/restore-ai.md`, matching `<parent>_<project>_YYYY-MM-DD_HH-MM` `.tar.gz` and `.zip` archives, inspecting entries before extraction, requiring overwrite confirmation, verifying restored files, updating docs/counts/tests, and verifying PowerShell behavior on `win11`.
- `ai/procedures/create-backup.md`: uses OS-native commands (`tar -czf` on Linux/Bash, `Compress-Archive` on Windows/PowerShell) to write `<parent>_<project>_YYYY-MM-DD_HH-MM.{tar.gz,zip}` into `[User AI Backups Directory]`.
- `support-files/backup-ai.sh` and `support-files/backup-ai.ps1`: sanitize parent/project names (`[^A-Za-z0-9._-]` to `_`) and write `<safe-parent>_<safe-project>_YYYY-MM-DD_HH-MM.tar.gz` (using `tar.exe` on Windows too) into `$HOME/.ai/backups`.
- PowerShell archive inspection: `Expand-Archive` has no list-only mode; `[System.IO.Compression.ZipFile]::OpenRead($zipPath)` (after `Add-Type -AssemblyName System.IO.Compression.FileSystem`) reads `.zip` entries without extracting, while `tar -tzf` / `tar.exe -tzf` reads `.tar.gz` entries.
- `design-docs/protocol-decisions.md` and `ai/policies/ai-policy-meta.md`:
  - `2026-05-21: Backup is a native command, not a script`: interactive backup stays a native-command procedure module rather than a standalone script.
  - `2026-11-26: The repository records executable bits explicitly`: new test script `tests/test-restore-ai.sh` needs `git update-index --chmod=+x`.
  - `2026-11-26: A policy change plan carries the protocol ADR entry`: protocol change adds a dated ADR entry and mirrors it inside `<!-- ADR-INDEX:START -->`..`<!-- ADR-INDEX:END -->` in `design-docs/protocol-decisions.md`.
- Count and anchor surfaces verified by grep and full reads:
  - `support-files/validate-protocol.sh`: anchors `# PROCEDURE CREATE-BACKUP:`; needs `# PROCEDURE RESTORE-AI:`.
  - `tests/test-team-knowledge.sh:127`: asserts `modules=42 policies=26 procedures=16 triggers=55` -> updates to `modules=43 policies=26 procedures=17 triggers=57`.
  - `README.md:156`, `docs/simple-ai-workflow-slides.md:560`, `docs/slides/simple-ai-workflow-slides.html`: state `16 procedures`, `55 triggers`, and `35 tests` -> update to `17 procedures`, `57 triggers`, and `36 tests` (with `tests/test-restore-ai.sh`).
- `ai/knowledge/release-practices.md`: adding a new procedure and triggers is a `MINOR` release (`v7.13.0`), requiring `docs/announcements/v7.13.0.md`, README banner update, annotated tag post-merge, and GitHub Release (drafting announcement/banner/release notes in temp files for human approval before finalizing).
- `ai-customization.md` and `~/.ai/knowledge/windows-win11-vm-powershell-testing.md`: real PowerShell commands in `restore-ai.md` must be executed on `win11` (`pwsh` 7 and `powershell` 5.1) before reporting any Windows result.

## Depth

Size `M` (`ai-policy-issue-management.md`): Context, Decisions, Deltas, Acceptance Criteria with executable behavioral assertions, and Close Sequence.

## Context

The slide deck now introduces `"restore ai"` alongside `"backup ai"`, and existing backups sit in `[User AI Backups Directory]` as `.tar.gz` or `.zip` archives. Adding `ai/procedures/restore-ai.md` closes the recovery loop safely: locate the newest matching archive, inspect every entry against path traversal before extracting, confirm before overwriting existing `ai/` or `ai-customization.md`, extract cleanly, and verify restored state-file headers and customization files.

## Decisions (ADR)

- **ADR-P01: Native-command procedure module without a standalone restore script**
  - Decision: Implement `ai/procedures/restore-ai.md` using OS-native `tar` / `tar.exe` / PowerShell `ZipFile` + `Expand-Archive`, matching `ai/procedures/create-backup.md`.
  - Rationale: Preserves the `2026-05-21` native-command backup decision and keeps `support-files/` free of extra single-project wrappers.
- **ADR-P02: Match both raw and sanitized names across `.tar.gz` and `.zip`**
  - Decision: Match archives in `[User AI Backups Directory]` for both exact `<parent>_<project>_YYYY-MM-DD_HH-MM.*` (`create-backup.md`) and sanitized `<safe-parent>_<safe-project>_YYYY-MM-DD_HH-MM.*` (`backup-ai.sh` / `backup-ai.ps1`) across `.tar.gz` and `.zip`, selecting the newest by filename timestamp (falling back to mtime).
  - Rationale: Ensures backups created by both `"backup ai"` and the out-of-band scripts are discoverable even when folder names contain spaces or special characters.
- **ADR-P03: Inspect-first age/traversal guards, missing-files-only default, and implication warnings**
  - Decision: Before extracting, compute the archive's age (warning whenever it is older than 24 hours or older than existing `ai/` state/checkpoints), inspect every archive entry (`tar -tzf` or `ZipFile::OpenRead`) to reject absolute paths, drive letters, `..` traversal, or entries outside `ai/` and `ai-customization.md`, partition entries into missing vs. already-present files, restore **only missing files by default** (passing the explicit missing-entry list to `tar -xzf -T` or `ZipArchiveEntry.ExtractToFile`), and warn clearly about restore implications (existing/corrupted files stay untouched unless the user explicitly confirms overwrite mode, and any overwritten file loses newer edits).
  - Rationale: Prevents blindly clobbering newer `ai/` files with a weeks-old backup when the user only deleted a few files, avoids GNU/BSD `tar --keep-old-files` exit-code pitfalls, and preserves a confirmation-gated overwrite path when files are corrupted rather than missing.
- **ADR-P04: Release as MINOR `v7.13.0` with protocol ADR and `tests/test-restore-ai.sh`**
  - Decision: Ship as `v7.13.0` (`MINOR`) with a dated ADR + `ADR-INDEX` line in `design-docs/protocol-decisions.md` and a dedicated fixture `tests/test-restore-ai.sh` (updating suite count `35 -> 36`).
  - Rationale: Adding a procedure module and two triggers is a protocol behavior addition per `ai/knowledge/release-practices.md` and `ai-policy-meta.md`.

## Deltas

- **Delta-01 (`ai/procedures/restore-ai.md`):**
  - Header: `# PROCEDURE RESTORE-AI: Restore project AI state from the latest backup archive`
  - `## Triggers`: `- restore ai`, `- restore ai state`
  - Steps:
    1. `STEP-RESOLVE-BACKUP-SOURCE`: Resolve `[User AI Backups Directory]` from `ai-customization.md` (default `[HOME]/.ai/backups/`), verify reachability with `support-files/path-probe.sh` / `.ps1`, and compute raw + sanitized `<parent>_<project>` prefixes for PWD.
    2. `STEP-SELECT-AND-INSPECT-ARCHIVE`: Find matching `.tar.gz` and `.zip` archives sorted newest-first by `YYYY-MM-DD_HH-MM` timestamp (mtime tiebreak); stop and report when none exist. Check the archive's age against the current clock and against newest existing `ai/daily-checkpoints/` / `ai/state/` files; if the backup is older than 24 hours or older than current workspace files, warn the user explicitly before proceeding. List all entries (`tar -tzf` / `tar.exe -tzf`, or `[System.IO.Compression.ZipFile]::OpenRead` on `.zip`) and abort if any entry starts with `/`, `\`, a drive letter (`X:`), contains `..`, or sits outside `ai/` and `ai-customization.md`. Partition valid file entries into `missing` vs. `already exists` in PWD.
    3. `STEP-CONFIRM-RESTORE`: Present the selected archive path, timestamp, age warning (if stale), missing-file list (to restore), and existing-file list (left untouched by default). Warn the user about implications: missing-only mode leaves existing/corrupted files untouched, whereas opting into overwrite replaces newer files with the archive snapshot. Stop if zero files are missing unless the user explicitly requests overwrite mode, and require explicit human approval before extracting.
    4. `STEP-UNPACK-AND-VERIFY`: By default, extract **only the missing entries** into PWD (on POSIX/Git Bash via `tar -xzf <archive> -C . -T <missing-list>` or equivalent; on Windows PowerShell via `tar.exe -xzf <archive> -C . -T <missing-list>` for `.tar.gz` or `[System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $dest, $false)` for `.zip`). Only if the user explicitly confirmed overwrite mode, extract over existing files. Verify `ai-customization.md` and `ai/state/{context,progress,next-steps}.md` canonical headers and `ai/daily-checkpoints/` after extraction.
- **Delta-02 (`design-docs/protocol-decisions.md` & `support-files/validate-protocol.sh`):**
  - Append `## 2026-12-07: Restore ai inspects backup age and restores missing files by default` and add `- 2026-12-07: ...` to `ADR-INDEX`.
  - Add `# PROCEDURE RESTORE-AI:` anchor check to `support-files/validate-protocol.sh`.
- **Delta-03 (Docs & Slides):**
  - `docs/workflow-guide.md`: expand `## 8. Backup` to `Backup and Restore` and add `"restore ai"` to `## 25. Common Instructions`.
  - `docs/setup.md`: document `"restore ai"` recovery under setup/maintenance.
  - `docs/protocol-validation-system.md`: update `16` -> `17` procedure modules and add `tests/test-restore-ai.sh`.
  - `docs/simple-ai-workflow-slides.md` & `docs/slides/simple-ai-workflow-slides.html`: update `Solution: Proof` (`17 procedures`, `57 triggers`, `36 tests`), add `restore-ai` to `Appendix: Maintenance, 2 of 2`, and rebuild HTML.
  - `docs/announcements/v7.13.0.md` & `README.md`: draft announcement, README `v7.13.0` banner, and release notes in temp files for human approval per `release-practices.md`; update `README.md` banner and counts (`17 procedures`, `57 triggers`), mention `"restore ai"` alongside `"backup ai"`, and rewrite disconnected/clipped sentences in `## The solution`, `## Quick start` tail, and `## What you get` in the user's natural first-person/conversational voice from `~/.ai/settings/user-settings.md` (`## Communication`) while keeping the current structure, `<= 250` lines, and all mechanical/link checks (`test-readme-shape.sh`, `test-skills-index.sh`, `test-team-knowledge.sh`, `test-azure-exercises.sh`, `test-protocol-references.sh`).
- **Delta-04 (Tests):**
  - `tests/test-restore-ai.sh` (marked executable via `git update-index --chmod=+x`): validate `ai/procedures/restore-ai.md` with `validate-policy-authoring.sh`, verify trigger uniqueness across all 43 modules, verify required anchors (`STEP-RESOLVE-BACKUP-SOURCE`, `STEP-SELECT-AND-INSPECT-ARCHIVE`, `STEP-CONFIRM-RESTORE`, `STEP-UNPACK-AND-VERIFY`, age warning, missing-files-only default), and test POSIX `.tar.gz` archive matching (newest wins, sanitized names, traversal rejection, missing-only extraction preserving newer existing files, and full extraction into empty root).
  - `tests/test-team-knowledge.sh:127`: update expected summary fields to `modules=43`, `policies=26`, `procedures=17`, `triggers=57`.
  - `tests/test-readme-shape.sh` & `tests/test-docs-audit.sh`: update banner check to `v7.13.0` / `docs/announcements/v7.13.0.md` (keeping `v7.12.6` in `kept doc` and dropping it from README banner).
  - Run Windows PowerShell restore inspection/unpack verification on `win11` (`pwsh` 7 and `powershell` 5.1) for both `.tar.gz` (`tar.exe`) and `.zip` (`ZipFile` + `Expand-Archive`).

## Acceptance Criteria

- **AC-1 (Procedure validity and trigger namespace):** `ai/procedures/restore-ai.md` passes `support-files/validate-policy-authoring.sh`, declares `restore ai` and `restore ai state` with 0 trigger conflicts across all 43 modules, and is anchored in `support-files/validate-protocol.sh`.
  - Behavioral assertion: `bash support-files/validate-policy-authoring.sh ai/procedures/restore-ai.md`, `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`, and `bash support-files/validate-protocol.sh` all exit 0.
- **AC-2 (Cross-platform restore mechanics and safety):** POSIX `.tar.gz` selection, age/stale warning, sanitized name matching, traversal rejection, and missing-files-only non-clobber extraction pass automated tests, and PowerShell `.tar.gz`/`.zip` inspection (`ZipFile::OpenRead`, `tar.exe -tzf`) and missing-only extraction (`ExtractToFile`, `tar.exe -xzf -T`) pass real execution on `win11` (`pwsh` 7 and `powershell` 5.1).
  - Behavioral assertion: `bash tests/test-restore-ai.sh` exits 0 on Linux, and WinRM execution of the PowerShell restore test snippet on `win11` exits 0 under both `pwsh` 7 and `powershell` 5.1.
- **AC-3 (ADR ledger and module count tests):** `design-docs/protocol-decisions.md` records the new ADR and matches `ADR-INDEX`, and `tests/test-team-knowledge.sh` passes with `modules=43`, `policies=26`, `procedures=17`, `triggers=57`.
  - Behavioral assertion: `bash tests/test-team-knowledge.sh` and `bash tests/test-docs-audit.sh` exit 0.
- **AC-4 (Docs, README clarity, slides, lint, and full suite):** `README.md` (`<= 250` lines, natural conversational flow in the user's voice with no disconnected topic jumps, mentioning `"restore ai"`), `docs/workflow-guide.md`, `docs/setup.md`, `docs/protocol-validation-system.md`, `docs/announcements/v7.13.0.md`, `docs/simple-ai-workflow-slides.md`, and `docs/slides/simple-ai-workflow-slides.html` reflect `17 procedures`, `57 triggers`, `36 tests`, and `v7.13.0`, with 0 lint errors and 0 slide overflow.
  - Behavioral assertion: `markdownlint-cli2` on changed Markdown, `shellcheck -S warning tests/test-restore-ai.sh tests/test-team-knowledge.sh tests/test-readme-shape.sh tests/test-docs-audit.sh support-files/validate-protocol.sh`, `bash support-files/audit-slides.sh` (`overflow 0`), and `bash tests/run-all.sh` (`36 test scripts`) all exit 0.

## Verification

- `bash support-files/validate-policy-authoring.sh ai/procedures/restore-ai.md`
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`
- `shellcheck -S warning tests/test-restore-ai.sh tests/test-team-knowledge.sh tests/test-readme-shape.sh tests/test-docs-audit.sh support-files/validate-protocol.sh`
- `markdownlint-cli2` on all changed/new Markdown files
- `bash support-files/audit-slides.sh` and selective `render-slides-preview.sh` PNG check + cleanup
- `bash support-files/validate-protocol.sh` (expect `8/8`)
- `bash tests/run-all.sh` (expect `36/36`)
- Real Windows PowerShell 5.1 and `pwsh` 7 execution on `win11` via WinRM (starting and shutting down `win11` cleanly)

## Peer Review Log

- **Round 1 (`2026-12-07_00-35_review-235.md`)**: `APPROVED` (0 Critical, 0 Major, 0 Minor; `markdownlint-cli2` 0 issues; zero em dashes or banned AI-tell words).
- **Round 2 (`2026-12-07_00-38_review-236.md`)**: `APPROVED` (folded backup-age warning, missing-files-only default, implication warning, and portable missing-list extraction mechanics into ADR-P03, Delta-01, Delta-04, and AC-2; `markdownlint-cli2` 0 issues).
- **Round 3 (`2026-12-07_00-42_review-237.md`)**: `APPROVED` (added `README.md` voice/clarity rewrite and `"restore ai"` note to Goal, Delta-03, and AC-4 while keeping structure, `<= 250` lines, and existing test invariants; `markdownlint-cli2` 0 issues).

## Risks and Rollback

- **Risk 1 (Archive path traversal or partial overwrite):** Malformed archive paths or partial extraction over corrupt `ai/` could damage workspace files. Mitigation: inspect every entry before confirmation and prompt before replacing existing `ai/`.
- **Risk 2 (`win11` VM unavailable or password needed):** PowerShell checks cannot be inferred statically (`ai-customization.md`). Mitigation: boot `win11` via `virsh` and run real `pwsh` 7 / `powershell` 5.1 checks over WinRM; stop and report if unreachable.
- **Rollback:** All implementation lives on `feature/restore-ai-procedure`; before merge, `git checkout master && git branch -D feature/restore-ai-procedure` restores trunk cleanly.

## Close Sequence

- **Repo:** `KamranAzeem/Simple-AI-Workflow` (project root)
- **Base ref:** `master`
- **Branch:** `feature/restore-ai-procedure`
- **Merge mode:** `direct` (squash-merge to `master`, delete branch, push `origin/master`)
- **Release:** `v7.13.0` (`MINOR`: draft announcement, README banner, and GitHub release notes in temp files for human approval before finalizing; create annotated tag `v7.13.0` and push tag + publish GitHub Release after merge)
- **Baseline chore commit on `master` (before opening branch):** `ai/daily-checkpoints/2026-12-07.md`, `ai/state/context.md`, `ai/state/next-steps.md`, `ai/state/progress.md`, `ai/issues/open/restore-ai-backup-procedure.md`, `ai/plans/restore-ai-backup-procedure.md`
- **Ticket close:** move `ai/issues/open/restore-ai-backup-procedure.md` to `ai/issues/closed/restore-ai-backup-procedure.md` in the branch commit with `## Implementation Plan` attached, replace the dated plan link with `Plan attached below.`, delete `ai/plans/restore-ai-backup-procedure.md`, and run `checkpoint` on the branch before committing.
- **Terminal gate and evidence:** verify clean tree, branch at least 1 commit ahead of `master`, `APPROVED` implementation peer review, `markdownlint-cli2` 0, `shellcheck` 0, `validate-protocol.sh` 8/8, `audit-slides.sh` 0 overflow, `tests/run-all.sh` 36/36 passed, `win11` PowerShell 5.1 and `pwsh` 7 checks passed, annotated tag `v7.13.0` pushed, and `gh release view v7.13.0` verified post-merge.
