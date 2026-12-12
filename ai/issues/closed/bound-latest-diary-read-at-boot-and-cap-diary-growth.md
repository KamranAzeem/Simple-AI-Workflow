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

Plan attached below. (APPROVED in round 2 of 3. The implementation review took 4 rounds after the user raised the max from 3 to 4; it changed D3 so archive and condensed sections are appended after the checkpoint section, and `CK-08` and `CK-09` ignore fenced code blocks.)

## Implementation Plan

### Plan: Stop reading the diary at boot and keep diary sections short

Max review rounds: 3

#### Goal

- Boot does not read the diary at all; it reads the diary only on demand. The diary sections stay short, so an on-demand read is cheap too.

#### Evidence

- Decisions: this ticket, section 2026-12-12 (grilling, Q1 to Q10). Q2 was revised during plan review round 1: boot does not read the diary at all, because a last-section read needs an `AGENTS.md` exception (Full File Reads) and a project sync.
- Measured: the 2026-12-10 diary is 124,790 bytes; copied "Next steps" lists 37%, narrative 42%, transaction logs 9%, "Current position" 8%, archived progress entries 3%.
- Boot read: `ai/procedures/load-context.md` `STEP-LOADING` loaded the latest checkpoint in full, and `STEP-STATE-FILE-PROOF-OF-READ` checked today's diary header and title. `ai/policies/ai-policy-common.md` `### Source-of-Truth Order` listed the latest daily checkpoint second when resuming.
- `AGENTS.md` does not change: not reading a file at boot needs no exception. The canonical daily-checkpoint header stays unchanged, so existing diaries stay valid. Today's diary header is still verified before each append and by `support-files/validate-protocol.sh`.
- No test pins the boot diary read.
- Write rules: `ai/procedures/write-checkpoint.md` `STEP-DAILY-CHECKPOINT-FILE`, `STEP-STATE-FILE-TRIMMING`, `STEP-CHECKPOINT-REPORT` (chat only); `ai/procedures/repair-state-files.md`.
- Checker: `tests/test-write-checkpoint-artifacts.sh` and `.ps1` implemented `CK-01` to `CK-07`; waiver lines live in appended diary content; `design-docs/specs/write-checkpoint-artifacts.md` lists the IDs, and the checker fails when they differ.
- Tests that pin touched text: `tests/test-state-file-budget.sh` (`Archived progress entries (>14 days)`), `tests/test-issue-policy.sh` (`Current position` in the chat report).
- Docs: `docs/workflow-guide.md` `### Daily Checkpoint File`.
- `win11` is running for the PowerShell 7 checker run.

#### Depth

Size `M`, protocol-rule change: context, decisions, and acceptance criteria. Final wording is written at implementation.

#### Context

The diary is the archive and must stay complete, but boot only needs its latest narrative. Most of the size is copied report blocks, which no rule asks for.

#### Decisions (ADR)

- D1: Boot does not read the diary. `STEP-LOADING` loads the three state files and the coordination file only; the proof-of-read step drops the diary header and title checks and keeps the newest-progress-date versus newest-diary-filename check. The common policy's Source-of-Truth order reads the latest diary only on demand, when the state files do not answer the question.
- D2: A checkpoint section holds short narrative bullets of at most 300 characters each; the "Current position", "Next steps", and "Transaction log" blocks stay in chat.
- D3: Archived progress entries go under `## Archived progress entries (>14 days)` and condensed originals under `## Condensed originals`, so `CK-08` can exempt them. Archived entries stay verbatim. (Implementation: appended after the checkpoint section.)
- D4: New checker rule `CK-08`: a line in an appended section that is not one of the two D3 sections, not a heading, and not a waiver line fails when it exceeds 300 characters.
- D5: New checker rule `CK-09`: an appended section fails when it contains a `Current position`, `Next steps`, or `Transaction log` heading.
- D6: Existing diaries stay as they are; no separate archive file and no same-day rollover file.
- D7: The spec's fixture counts become "the control trees" and "the known-bad mutants", so new fixtures do not change the spec text.

#### Deltas

- `ai/procedures/load-context.md` `STEP-LOADING` and `STEP-STATE-FILE-PROOF-OF-READ`: D1.
- `ai/policies/ai-policy-common.md` `### Source-of-Truth Order`: D1; the canonical daily-checkpoint header stays unchanged.
- `ai/procedures/write-checkpoint.md`: `STEP-DAILY-CHECKPOINT-FILE` (D2), `STEP-STATE-FILE-TRIMMING` archive and condense steps (D3), `STEP-CHECKPOINT-REPORT` (chat only, never the diary).
- `ai/procedures/repair-state-files.md`: archive and condense steps (D3).
- `design-docs/specs/write-checkpoint-artifacts.md`: `CK-08`, `CK-09`, D7.
- `tests/test-write-checkpoint-artifacts.sh` and `.ps1`: `CK-08` and `CK-09`, with a control fixture (long archived entry, long condensed original, long waiver line all pass), a `CK-08` mutant (301-character bullet), and a `CK-09` mutant (`### Next steps` heading).
- `tests/test-state-file-budget.sh`: keep its anchor working with the `##` heading.
- `design-docs/protocol-decisions.md`: one ADR and its `ADR-INDEX` line.
- `docs/workflow-guide.md` `### Daily Checkpoint File`: boot no longer reads the diary; short sections.
- Release: `docs/announcements/v7.23.0.md`, the README banner, and the GitHub Release body, approved by the user.

#### Acceptance Criteria

- AC1: Boot does not read the diary. Assertion: none by text test; the implementation review checks `STEP-LOADING`, the proof-of-read step, and the Source-of-Truth order.
- AC2: A long checkpoint bullet fails. Assertion: the `CK-08` mutant exits 1 with `FAIL CK-08` in both the Bash and PowerShell 7 checkers.
- AC3: Copied report blocks fail. Assertion: the `CK-09` mutant exits 1 with `FAIL CK-09` in both checkers.
- AC4: The archive stays complete. Assertion: the control trees exit 0, and every existing `CK-01` to `CK-07` case still passes.
- AC5: Spec and checker agree. Assertion: the spec-consistency check passes with `CK-08` and `CK-09`, and fails when either is missing.
- AC6: The protocol stays valid. Assertion: `validate-policy-authoring.sh` passes on the edited procedures, `validate-protocol.sh` passes, `tests/test-docs-links.sh` passes, `tests/run-all.sh` passes, and the PowerShell 7 checker passes on `win11` (PowerShell only; no Bash on the VM).

#### Peer Review Log

- Plan round 1 of 3: CHANGES REQUESTED (0 Critical, 2 Major). Fixed: boot does not read the diary at all (D1); the common policy is in Deltas.
- Plan round 2 of 3: APPROVED.
- Implementation rounds 1 to 3: CHANGES REQUESTED (7, 4, then 2 findings; fence handling, stale wording, absent diary). Round 4 of 4: APPROVED after the user raised the max to 4.

#### Risks and Rollback

- A question about recent history now needs an on-demand diary read; the state files still answer "where are we and what's next".
- A long narrative now fails the checker; the fix is a shorter bullet or moving detail to the ticket or project knowledge.
- Rollback: revert the squash commit; existing diaries are untouched.
