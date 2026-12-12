Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Bound the latest-diary read at boot and cap diary growth

Description:

Problem: `load-context.md` `STEP-LOADING` reads the latest daily checkpoint in full at every boot, and nothing caps a diary file. In this repo the latest diaries reached 125 KB (2026-12-10) and 115 KB (2026-12-08), about 31,000 tokens (estimated at 4 bytes per token). The diary is also where condensed state items and every batch of archived progress entries land (the v7.19.0 batch archive moves everything older than 14 days at once).

Goal: a small, predictable boot read that does not lose the diary as the archive.

Decisions to settle while grilling:

- Boot reads only the headings and the last section of the latest diary, or only its last N bytes.
- A checkpoint section keeps short bullets and does not repeat the full next-steps list.
- A diary that passes a size (for example 40 KB) rolls to a new file for the same day, such as `YYYY-MM-DD-02.md`, and the boot read uses the newest part.
- The archive of `>14 day` progress entries goes to a dedicated file so it does not inflate the latest diary.
- The state-file proof-of-read and the checkpoint checker still pass.

Acceptance criteria:

- A boot on a project with a 125 KB diary reads at most the agreed size of the diary.
- Checkpoint steps and `tests/test-write-checkpoint-artifacts.sh` (and the PowerShell 7 version) pass with the change; no earlier diary section is edited or lost.
- `validate-protocol.sh` and `tests/run-all.sh` pass.

Evidence: `ai/artifacts/2026-12-11_19-15_token-usage-increase-investigation-v7-8-0-to-v7-21-2.md` (local report).

Related: `ai/issues/open/investigate-token-usage-increase-over-recent-releases.md`, `ai/knowledge/boot-baseline-token-cost-levers.md`.

---
2026-12-12
User note (from `ai/notes/notes.md`): the checkpoint copies state-file text into the diary verbatim, which bloats the diary. Load context then reads the latest diary, so a 100 KB diary is dead weight in the context window. Find a way to move entries from the state files to the diary in condensed form without losing their value.
