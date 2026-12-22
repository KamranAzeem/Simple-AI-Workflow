Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Feature
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Add a read-only boot and state size report so token cost is measured, not estimated

Description:

Problem: the token investigation had to estimate cost from file sizes. A user cannot tell which part of a project (boot policies, state files, latest diary, knowledge index) uses the most context.

Goal: one read-only helper that prints, for a project, the bytes and estimated tokens (4 bytes per token, stated) of what a boot reads: `AGENTS.md`, the common policy, the loaded policies, the procedure `load-context.md`, the settings, the state files, the latest diary, and the knowledge file count and sizes.

Decisions to settle while grilling:

- Script name and place (`support-files/`, Bash and PowerShell 7 per the cross-platform ticket).
- It writes nothing and reads only the paths the boot reads.
- It flags a diary over a set size, a knowledge store over 50 files, and any file over 15,000 bytes.

Acceptance criteria:

- Running it on this repo prints a per-item table and a total.
- A fixture test covers a small project and one with a large diary and many knowledge files.
- `tests/run-all.sh` passes.

Evidence: `ai/artifacts/2026-12-11_19-15_token-usage-increase-investigation-v7-8-0-to-v7-21-2.md` (local report).

Related: `ai/issues/open/cross-platform-helper-scripts-macos-and-powershell-parity.md`, `ai/issues/open/investigate-token-usage-increase-over-recent-releases.md`.

---
2026-12-22
Won't fix: closed to avoid adding and maintaining a cross-platform helper that mostly duplicates boot and checkpoint size/count reporting (`load-context.md`, `write-checkpoint.md`) for an approximate `bytes / 4` estimate. The motivating investigation is already closed.
