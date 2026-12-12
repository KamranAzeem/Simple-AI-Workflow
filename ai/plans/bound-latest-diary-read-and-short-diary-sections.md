# Plan: Stop reading the diary at boot and keep diary sections short

Max review rounds: 3

## Goal

- Boot does not read the diary at all; it reads the diary only on demand. The diary sections stay short, so an on-demand read is cheap too.

## Evidence

- Decisions: `ai/issues/open/bound-latest-diary-read-at-boot-and-cap-diary-growth.md`, section 2026-12-12 (grilling, Q1 to Q10). Q2 was revised during plan review round 1: boot does not read the diary at all, because a last-section read needs an `AGENTS.md` exception (Full File Reads) and a project sync.
- Measured: the 2026-12-10 diary is 124,790 bytes; copied "Next steps" lists 37%, narrative 42%, transaction logs 9%, "Current position" 8%, archived progress entries 3%.
- Boot read: `ai/procedures/load-context.md` `STEP-LOADING` (`:81`) loads the latest checkpoint in full, and `STEP-STATE-FILE-PROOF-OF-READ` (`:83`) checks today's diary header and title. `ai/policies/ai-policy-common.md` `### Source-of-Truth Order` (`:89-100`) lists the latest daily checkpoint second when resuming.
- `AGENTS.md` does not change: not reading a file at boot needs no exception. The canonical daily-checkpoint header (`ai-policy-common.md:374-386`) stays unchanged, so existing diaries stay valid. Today's diary header is still verified before each append (`write-checkpoint.md` `STEP-DAILY-CHECKPOINT-FILE`) and by `support-files/validate-protocol.sh`.
- No test pins the boot diary read (`tests/test-load-context-boot.sh` only creates a diary file).
- Write rules: `ai/procedures/write-checkpoint.md` `STEP-DAILY-CHECKPOINT-FILE` (`:31`, "expanded with whatever detail … Nothing is dropped"), `STEP-STATE-FILE-TRIMMING` (`:36` archive under `### Archived progress entries (>14 days)`, `:40` full original item), `STEP-CHECKPOINT-REPORT` (chat only); `ai/procedures/repair-state-files.md` (`:33`, `:35-36`).
- Checker: `tests/test-write-checkpoint-artifacts.sh` and `.ps1` implement `CK-01` to `CK-07`; waiver lines `Checkpoint checker accepted: CK-05|CK-07 …` live in appended diary content and carry the full item text; `design-docs/specs/write-checkpoint-artifacts.md` lists the IDs, and the checker fails when they differ.
- Tests that pin touched text: `tests/test-state-file-budget.sh:53-54` (`Archived progress entries (>14 days)`), `tests/test-issue-policy.sh:138` (`Current position` in the chat report).
- Docs: `docs/workflow-guide.md` `### Daily Checkpoint File` (`:350-357`).
- `win11` is running for the PowerShell 7 checker run.

## Depth

Size `M`, protocol-rule change: context, decisions, and acceptance criteria. Final wording is written at implementation.

## Context

The diary is the archive and must stay complete, but boot only needs its latest narrative. Most of the size is copied report blocks, which no rule asks for.

## Decisions (ADR)

- D1: Boot does not read the diary. `STEP-LOADING` loads the three state files and the coordination file only; the proof-of-read step drops the diary header and title checks and keeps the newest-progress-date versus newest-diary-filename check. The common policy's Source-of-Truth order reads the latest diary only on demand, when the state files do not answer the question.
- D2: A checkpoint section holds short narrative bullets of at most 300 characters each; the "Current position", "Next steps", and "Transaction log" blocks stay in chat.
- D3: Archived progress entries go under `## Archived progress entries (>14 days)` and condensed originals under `## Condensed originals`, both written before the checkpoint section, so `CK-08` can exempt them. Archived entries stay verbatim.
- D4: New checker rule `CK-08`: a line in an appended section that is not one of the two D3 sections, not a heading, and not a waiver line fails when it exceeds 300 characters.
- D5: New checker rule `CK-09`: an appended section fails when it contains a `Current position`, `Next steps`, or `Transaction log` heading.
- D6: Existing diaries stay as they are; no separate archive file and no same-day rollover file.
- D7: The spec's fixture counts become "the control trees" and "the known-bad mutants", so new fixtures do not change the spec text.

## Deltas

- `ai/procedures/load-context.md` `STEP-LOADING` and `STEP-STATE-FILE-PROOF-OF-READ`: D1.
- `ai/policies/ai-policy-common.md` `### Source-of-Truth Order`: D1 (the latest daily checkpoint is read on demand); the canonical daily-checkpoint header stays unchanged.
- `ai/procedures/write-checkpoint.md`: `STEP-DAILY-CHECKPOINT-FILE` (D2), `STEP-STATE-FILE-TRIMMING` archive and condense steps (D3), `STEP-CHECKPOINT-REPORT` (chat only, never the diary).
- `ai/procedures/repair-state-files.md`: archive and condense steps (D3).
- `design-docs/specs/write-checkpoint-artifacts.md`: `CK-08`, `CK-09`, D7.
- `tests/test-write-checkpoint-artifacts.sh` and `tests/test-write-checkpoint-artifacts.ps1`: `CK-08` and `CK-09`, with these fixtures:
  - control: a long archived entry under `## Archived progress entries (>14 days)`, a long item under `## Condensed originals`, and a long waiver line; all pass.
  - mutant `CK-08`: a 301-character bullet in a new checkpoint section fails.
  - mutant `CK-09`: a new section with a `### Next steps` heading fails.
- `tests/test-state-file-budget.sh`: keep its anchor working with the `##` heading.
- `design-docs/protocol-decisions.md`: one ADR and its `ADR-INDEX` line.
- `docs/workflow-guide.md` `### Daily Checkpoint File`: boot no longer reads the diary; short sections.
- Release: `docs/announcements/v7.23.0.md`, the README banner, and the GitHub Release body, drafted and approved by the user in `STEP-BUILD`.

## Acceptance Criteria

- AC1: Boot does not read the diary. Assertion: none by text test (D10 of v7.22.0); the implementation review checks `STEP-LOADING`, the proof-of-read step, and the Source-of-Truth order.
- AC2: A long checkpoint bullet fails. Assertion: the `CK-08` mutant exits 1 with `FAIL CK-08` in both the Bash and PowerShell 7 checkers.
- AC3: Copied report blocks fail. Assertion: the `CK-09` mutant exits 1 with `FAIL CK-09` in both checkers.
- AC4: The archive stays complete. Assertion: the D3 control trees, including long archived entries and condensed originals, exit 0, and every existing `CK-01` to `CK-07` case still passes.
- AC5: Spec and checker agree. Assertion: the spec-consistency check passes with `CK-08` and `CK-09`, and fails when either is missing.
- AC6: The protocol stays valid. Assertion: `validate-policy-authoring.sh` passes on the three edited procedures, `validate-protocol.sh` passes, `tests/test-docs-links.sh` passes with the new ADR, `tests/run-all.sh` passes, and `pwsh -NoProfile -File tests/verify-powershell-scripts.ps1` passes on `win11`.

## Verification

- Targeted while building: `bash tests/test-write-checkpoint-artifacts.sh`, `bash tests/test-state-file-budget.sh`, `bash tests/test-load-context-boot.sh`, `validate-policy-authoring.sh` on the edited procedures and the common policy.
- Once at the end: `markdownlint-cli2` on changed `.md` files, `validate-protocol.sh`, `tests/test-docs-links.sh`, `bash tests/run-all.sh`, and the PowerShell 7 checker plus `verify-powershell-scripts.ps1` on `win11`.

## Peer Review Log

- Round 1 of 3, `ai/code-review-reports/2026-12-12_10-28_review-06.md`: CHANGES REQUESTED (0 Critical, 2 Major). Fixed: the last-section read needed an `AGENTS.md` exception, so the user chose that boot does not read the diary at all (D1); the common policy's Source-of-Truth order is now in Deltas, and its canonical diary header stays unchanged.
- Round 2 of 3, `ai/code-review-reports/2026-12-12_10-33_review-07.md`: APPROVED (0 Critical, 0 Major). Both round 1 findings resolved.

## Risks and Rollback

- A question about recent history now needs an on-demand diary read; the state files still answer "where are we and what's next".
- A long narrative now fails the checker; the fix is a shorter bullet or moving detail to the ticket or project knowledge.
- Rollback: revert the squash commit; existing diaries are untouched.

## Close Sequence

- Repo `KamranAzeem/Simple-AI-Workflow`, base `master`, merge mode `direct` (squash), release `MINOR` `v7.23.0`.
- Baseline under the current `implement-plan.md`: on `"implement the plan"`, commit this plan and the ticket on `master` after a secrets and `Sensitive Names` scan, open `feature/bound-diary-read-and-short-sections`, and move the ticket to `in-progress/`.
- `STEP-BUILD` (checker tests first, then procedures, spec, ADR, docs, and the release drafts approved by the user) -> `STEP-REVIEW` (implementation review, 3 rounds max) -> `STEP-RECORD` (attach plan, close ticket, delete plan, checkpoint written in the new diary shape, checker run) -> `STEP-COMMIT` -> terminal gate (branch ahead of `master`, clean tree, checkpoint range check) -> `STEP-SHIP` (squash-merge, delete branch, push, annotated tag `v7.23.0` pushed, GitHub Release, post-merge `validate-protocol.sh`).
