Reported: 2026-12-07
Reporter: Kamran Azeem
IssueType: Feature
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Add restore ai procedure to unpack latest project backup archive

Description:

## Problem

`PROCEDURE CREATE-BACKUP` (`"backup ai"`) and `support-files/backup-ai.sh` / `backup-ai.ps1` create timestamped archives of `ai/` and `ai-customization.md` under `[User AI Backups Directory]` (`~/.ai/backups/`), but there is no `"restore ai"` procedure to locate the latest matching archive for the current project and unpack it safely into the project root. The slide deck already introduces `"restore ai"`, so the procedure needs to be implemented next.

## Scope

- Create `ai/procedures/restore-ai.md` (`# PROCEDURE RESTORE-AI`) with triggers (`restore ai`, `restore ai state`).
- Locate `[User AI Backups Directory]` and match archives named `<parent>_<project>_YYYY-MM-DD_HH-MM.tar.gz` (Linux/Bash) or `.zip` (Windows/PowerShell) for the current project root.
- Show the latest matching archive (timestamp and path), validate archive integrity (`tar -tzf` / `Expand-Archive` inspection) without extracting unsafe paths, and require explicit human approval before overwriting existing `ai/` or `ai-customization.md`.
- Unpack cleanly into the project root and run post-restore header/customization verification (`load context` health checks).
- Update `docs/workflow-guide.md`, `docs/setup.md`, `docs/simple-ai-workflow-slides.md` (`Appendix`, procedure count, trigger count), `docs/slides/simple-ai-workflow-slides.html`, `README.md` (procedure/trigger counts), and automated tests (including real Windows PowerShell checks on `win11`).

## Acceptance criteria

- `ai/procedures/restore-ai.md` passes `support-files/validate-policy-authoring.sh` with 0 trigger conflicts.
- `restore ai` finds the latest matching project backup archive, verifies archive entries before extraction, requires confirmation before overwrite, and restores `ai/` and `ai-customization.md` on both Linux/Bash and Windows/PowerShell.
- `README.md`, `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`, and `docs/slides/simple-ai-workflow-slides.html` match the live procedure and trigger counts.
- `markdownlint-cli2`, `support-files/validate-protocol.sh`, `support-files/audit-slides.sh`, and `bash tests/run-all.sh` pass, and PowerShell behavior is verified on `win11`.
