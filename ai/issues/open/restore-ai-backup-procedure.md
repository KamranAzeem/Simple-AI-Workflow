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
Plan drafted at `ai/plans/restore-ai-backup-procedure.md`.
