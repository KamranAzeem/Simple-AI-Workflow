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

---
2026-12-12
Grilling settled (4 rounds). These replace the "Decisions to settle" list above:

- Evidence: in the 125 KB diary of 2026-12-10, the copied "Next steps" lists were 37%, narrative 42%, transaction logs 9%, "Current position" 8%, and archived progress entries 3%. `write-checkpoint.md` already says the checkpoint report is printed in chat only.
- Q1: the diary never gets "Current position", "Next steps", or "Transaction log"; they stay in chat.
- Q2: load context reads only the last section (newest `##` heading to the end) of the latest diary.
- Q3: a checkpoint section holds short bullets, each at most 300 characters, with no bullet count; detail goes to the ticket, the review report, or project knowledge.
- Q4: no same-day rollover file and no separate archive file. Archived progress entries and condensed originals go under their own `##` headings written before the checkpoint section, so the last section stays the narrative.
- Q5: archived progress entries stay verbatim (checker CK-01).
- Q6: existing large diaries stay as they are; the last-section boot read makes them cheap.
- Q7 and Q8: a new checker rule fails a bullet over 300 characters in the new checkpoint section only; the archive and condensed-original sections are exempt; no waiver lines.
- Q9: the checker also fails a new section that contains a "Current position", "Next steps", or "Transaction log" heading.
- Delivery: update `load-context.md`, `write-checkpoint.md`, `repair-state-files.md`, the common policy's diary rules where they apply, the checker spec, the Bash and PowerShell 7 checkers (with a `win11` run and a named failing mutant per `ai-customization.md`), an ADR, and a MINOR release `v7.23.0` with a short announcement.
- Out of scope: how often checkpoints run (24 in one day on 2026-12-10); with the last-section boot read, frequency affects file size, not boot cost.

---
2026-12-12
Q2 revised during plan review: a last-section read needs an exception in `AGENTS.md` (Full File Reads) and a project sync, so the user chose that boot does not read the diary at all and reads it only on demand. `AGENTS.md` does not change.

Plan: `ai/plans/bound-latest-diary-read-and-short-diary-sections.md` (APPROVED in round 2 of 3).
