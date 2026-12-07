Reported: 2026-12-07
Reporter: Kamran Azeem
IssueType: Feature
Severity: P2
Size: M
Label:
URL:
Summary: Add restore ai procedure to unpack latest project backup archive

Description:

## Problem

`PROCEDURE CREATE-BACKUP` (`"backup ai"`) and `support-files/backup-ai.sh` / `backup-ai.ps1` create timestamped archives of `ai/` and `ai-customization.md` under `[User AI Backups Directory]` (`~/.ai/backups/`), but there is no `"restore ai"` procedure to locate the latest matching archive for the current project and unpack it safely into the project root. The slide deck already introduces `"restore ai"`, so the procedure needs to be implemented next.

## Scope

- Create `ai/procedures/restore-ai.md` (`# PROCEDURE RESTORE-AI`) with triggers (`restore ai`, `restore ai state`).
- Locate `[User AI Backups Directory]` and match archives named `<parent>_<project>_YYYY-MM-DD_HH-MM.tar.gz` (Linux/Bash) or `.zip` (Windows/PowerShell) for the current project root.
- Show the latest matching archive (timestamp, age, and path), warn loudly if the archive is not recent (older than 24 hours or older than existing `ai/` files), validate archive integrity (`tar -tzf` / `[System.IO.Compression.ZipFile]::OpenRead`) without extracting unsafe paths, list missing files vs. existing files, and warn about restore implications.
- Restore **only missing files by default** (leaving existing `ai/` and `ai-customization.md` untouched unless the user explicitly asks for an overwrite restore after reading the stale-state warning), and require explicit human approval before extracting.
- Unpack cleanly into the project root and run post-restore header/customization verification (`load context` health checks).
- Update `docs/workflow-guide.md`, `docs/setup.md`, `docs/simple-ai-workflow-slides.md` (`Appendix`, procedure count, trigger count), `docs/slides/simple-ai-workflow-slides.html`, `README.md` (procedure/trigger counts, `v7.13.0` banner, plus a clarity and voice rewrite of disconnected sentences in `## The solution`, `## Quick start`, and `## What you get` matching user settings while keeping the current structure and `<= 250` lines), and automated tests (including real Windows PowerShell checks on `win11`).

## Acceptance criteria

- `ai/procedures/restore-ai.md` passes `support-files/validate-policy-authoring.sh` with 0 trigger conflicts.
- `restore ai` finds the latest matching project backup archive, warns when the backup is not recent or older than current workspace state, verifies archive entries before extraction, warns on implications, restores only missing files by default (with explicit confirmation required for any extraction or overwrite), and works on both Linux/Bash and Windows/PowerShell.
- `README.md` is rewritten for natural conversational flow in the user's voice (with no abrupt topic jumps, keeping `<= 250` lines and passing `tests/test-readme-shape.sh`), and `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`, and `docs/slides/simple-ai-workflow-slides.html` reflect the live procedure and trigger counts.
- `markdownlint-cli2`, `support-files/validate-protocol.sh`, `support-files/audit-slides.sh`, and `bash tests/run-all.sh` pass, and PowerShell behavior is verified on `win11`.

---
2026-12-07
Plan attached below.

---
2026-12-07
Implemented `PROCEDURE RESTORE-AI` (`ai/procedures/restore-ai.md`), added the protocol ADR and validator anchor, updated docs and slides (`77` slides, `0` overflow), rewrote `README.md` in natural conversational voice (`166` lines), prepared `docs/announcements/v7.13.0.md`, added `tests/test-restore-ai.sh`, and verified on Linux (`36/36` tests, `8/8` validator) and Windows 11 (`pwsh 7.7.0` and `powershell 5.1.26100.9818`). Implementation peer review (`2026-12-07_00-52_review-238.md`) is `APPROVED`.

## Implementation Plan

### Plan: Add Restore AI Backup Procedure

#### Goal

Add `ai/procedures/restore-ai.md` (`# PROCEDURE RESTORE-AI`) with triggers `restore ai` and `restore ai state` so users can safely locate the latest matching project backup archive (`.tar.gz` or `.zip`) from `[User AI Backups Directory]`, inspect its age and entries, get warned when a backup is stale or would overwrite newer work, restore only missing files by default on confirmation across Linux/Bash, Git Bash, and Windows PowerShell, rewrite `README.md` prose in the user's conversational voice (`<= 250` lines) while keeping its structure, and ship the release as `v7.13.0` (`MINOR`).

#### Evidence

- `ai/issues/open/restore-ai-backup-procedure.md` (P2, M): specifies creating `ai/procedures/restore-ai.md`, matching `<parent>_<project>_YYYY-MM-DD_HH-MM` `.tar.gz` and `.zip` archives, inspecting entries before extraction, requiring overwrite confirmation, verifying restored files, updating docs/counts/tests, and verifying PowerShell behavior on `win11`.
- `ai/procedures/create-backup.md`: uses OS-native commands (`tar -czf` on Linux/Bash, `Compress-Archive` on Windows/PowerShell) to write `<parent>_<project>_YYYY-MM-DD_HH-MM.{tar.gz,zip}` into `[User AI Backups Directory]`.
- `support-files/backup-ai.sh` and `support-files/backup-ai.ps1`: sanitize parent/project names (`[^A-Za-z0-9._-]` to `_`) and write `<safe-parent>_<safe-project>_YYYY-MM-DD_HH-MM.tar.gz` (using `tar.exe` on Windows too) into `$HOME/.ai/backups`.
- PowerShell archive inspection: `Expand-Archive` has no list-only mode; `[System.IO.Compression.ZipFile]::OpenRead($zipPath)` (after `Add-Type -AssemblyName System.IO.Compression.FileSystem`) reads `.zip` entries without extracting, while `tar -tzf` / `tar.exe -tzf` reads `.tar.gz` entries.
- `design-docs/protocol-decisions.md` and `ai/policies/ai-policy-meta.md`: protocol change adds a dated ADR entry mirrored inside `ADR-INDEX`, and new test script `tests/test-restore-ai.sh` records executable mode via `git update-index --chmod=+x`.
- `ai/knowledge/release-practices.md`: adding a new procedure and triggers is a `MINOR` release (`v7.13.0`), requiring `docs/announcements/v7.13.0.md`, README banner update, annotated tag post-merge, and GitHub Release.
- `ai-customization.md` and `~/.ai/knowledge/windows-win11-vm-powershell-testing.md`: real PowerShell commands in `restore-ai.md` executed on `win11` (`pwsh` 7 and `powershell` 5.1).

#### Depth

Size `M` (`ai-policy-issue-management.md`): Context, Decisions, Deltas, Acceptance Criteria with executable behavioral assertions, and Close Sequence.

#### Context

The slide deck introduces `"restore ai"` alongside `"backup ai"`, and existing backups sit in `[User AI Backups Directory]` as `.tar.gz` or `.zip` archives. Adding `ai/procedures/restore-ai.md` closes the recovery loop safely: locate the newest matching archive, warn if stale, inspect every entry against path traversal before extracting, warn on implications, restore only missing files by default on confirmation, and verify restored state-file headers and customization files.

#### Decisions (ADR)

- **ADR-P01: Native-command procedure module without a standalone restore script**: `ai/procedures/restore-ai.md` uses OS-native `tar` / `tar.exe` / PowerShell `ZipFile` + `Expand-Archive`, matching `ai/procedures/create-backup.md`.
- **ADR-P02: Match both raw and sanitized names across `.tar.gz` and `.zip`**: selects newest by filename timestamp (mtime tiebreak).
- **ADR-P03: Inspect-first age/traversal guards, missing-files-only default, and implication warnings**: warns when older than 24 hours or workspace files, rejects unsafe entries, partitions missing vs. existing files, extracts missing entries via explicit `-T` list or `ExtractToFile`, and requires explicit approval before extracting or overwriting.
- **ADR-P04: Release as MINOR `v7.13.0` with protocol ADR and `tests/test-restore-ai.sh`**: updates module counts (`43` modules, `26` policies, `17` procedures, `57` triggers, `36` tests).

#### Deltas

- **Delta-01 (`ai/procedures/restore-ai.md`)**: `# PROCEDURE RESTORE-AI`, triggers `restore ai` and `restore ai state`, four steps (`STEP-RESOLVE-BACKUP-SOURCE`, `STEP-SELECT-AND-INSPECT-ARCHIVE`, `STEP-CONFIRM-RESTORE`, `STEP-UNPACK-AND-VERIFY`).
- **Delta-02 (`design-docs/protocol-decisions.md` & `support-files/validate-protocol.sh`)**: added 2026-12-07 ADR + `ADR-INDEX` entry and `# PROCEDURE RESTORE-AI:` anchor.
- **Delta-03 (Docs & Slides)**: updated `docs/workflow-guide.md`, `docs/setup.md`, `docs/protocol-validation-system.md`, `docs/simple-ai-workflow-slides.md` + rebuilt HTML (`77` slides, `0` overflow), `docs/announcements/v7.13.0.md`, and `README.md` (`166` lines, conversational voice, `v7.13.0` banner, counts).
- **Delta-04 (Tests & Win11)**: created `tests/test-restore-ai.sh` (`+x`), updated `tests/test-team-knowledge.sh`, `tests/test-readme-shape.sh`, and `tests/test-docs-audit.sh`, and ran real `pwsh 7.7.0` and `powershell 5.1.26100.9818` checks on `win11`.

#### Acceptance Criteria

- **AC-1 (Procedure validity and trigger namespace):** `validate-policy-authoring.sh`, `--triggers`, and `validate-protocol.sh` exit 0.
- **AC-2 (Cross-platform restore mechanics and safety):** `bash tests/test-restore-ai.sh` exits 0 and `win11` WinRM `pwsh` 7 + `powershell` 5.1 checks exit 0.
- **AC-3 (ADR ledger and module count tests):** `bash tests/test-team-knowledge.sh` and `bash tests/test-docs-audit.sh` exit 0 (`modules=43`, `policies=26`, `procedures=17`, `triggers=57`).
- **AC-4 (Docs, README clarity, slides, lint, and full suite):** `markdownlint-cli2`, `shellcheck -S warning`, `audit-slides.sh` (`overflow 0`), and `tests/run-all.sh` (`36 test scripts`) exit 0.

#### Peer Review Log

- **Round 1 (`2026-12-07_00-35_review-235.md`)**: `APPROVED`.
- **Round 2 (`2026-12-07_00-38_review-236.md`)**: `APPROVED`.
- **Round 3 (`2026-12-07_00-42_review-237.md`)**: `APPROVED`.

#### Close Sequence

- Repo `KamranAzeem/Simple-AI-Workflow`, base `master`, branch `feature/restore-ai-procedure`, merge mode `direct`, release `v7.13.0` (`MINOR`, tag + GitHub Release after merge), baseline chore commit `7d3a050` on `master`.
