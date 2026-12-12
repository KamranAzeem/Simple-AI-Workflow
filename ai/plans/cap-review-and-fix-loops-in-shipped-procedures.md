# Plan: Cap review and fix-and-verify loops at 3 rounds and narrow the caller and CI search

Max review rounds: 3

## Goal

- Stop every shipped review loop and fix-and-verify loop after 3 rounds, report why it is stuck, and wait for the user.
- Make reviews converge and cost less: complete first round, later rounds only re-check, and caller or CI search only when a name or path changes.

## Evidence

- Decisions: `ai/issues/open/cap-review-and-fix-loops-in-shipped-procedures.md`, sections 2026-12-11 (grilling) and 2026-12-12 (re-evaluation, which replaces earlier decisions where they differ).
- Looping steps with no cap: `implement-plan.md` `STEP-REVIEW`, `manage-issues.md` `STEP-REVIEW-PLAN`, `create-handoff.md` `STEP-REVIEW-HANDOFF`, `repair-knowledge-files.md` `STEP-REVIEW-KNOWLEDGE-REPAIR`, `repair-user-settings.md` `STEP-REVIEW-SETTINGS-REPAIR`.
- Owning policy sentences that repeat the loop: `ai-policy-issue-management.md` (`Re-review after each fix.`), `ai-policy-knowledge.md` (`On CHANGES REQUESTED, fix and re-review`), `ai-policy-user-settings.md` (`Fix every finding and re-review.`).
- Caller and CI search: `ai-policy-code-review.md` `## Scope Discipline` items 3 and 4, added in `v7.16.0` (`f63f1b4`); item 4 names four CI providers. `run-peer-review.md` `STEP-SCAN-SCOPE` repeats both.
- Tests that pin changed text: `tests/test-issue-policy.sh:87-105` pins 19 exact code-review sentences (including `Keep no cap and no demotion.` and the gate scope sentence); `tests/test-peer-review-policy.sh:38-52` pins 15 policy anchors (including the four CI provider names and `untouched files`). Sentence-level pins force the policy wording, so they are replaced by section and token checks (user direction, 2026-12-12).
- Rules D3 must reconcile: the gate scope sentence (`ai-policy-code-review.md:89`) blocks every finding inside ticket scope, and `## Scope Discipline` item 2 (`:37`) examines the full touched files on every review.
- Tool rule D6 must respect: `ai-policy-common.md` `## Tool Selection` (`:172-181`) uses the built-in search first and shell search only when the built-in search cannot reach the path.
- Docs that describe the loop or the search: `docs/workflow-guide.md` (`256`, `266-269`, `292`), `docs/simple-ai-workflow-slides.md` (`665`, `826`).
- Report numbers restart daily, so the round count lives in the report header.
- Not verified: whether a harness honors the cap in autopilot.

## Depth

Size `S`, protocol-rule change: context, decisions, and acceptance criteria. Final wording is written at implementation and follows `ai-policy-meta.md` (one sentence and one action per bullet).

## Context

A review that keeps finding new things, or a test that can never pass in this setup, turns a small ticket into hours of work. In unattended runs nobody stops it. The ticket settles the rules; this plan names where each one goes.

## Decisions (ADR)

- D1: One `## Loop Cap` section in `ai-policy-code-review.md` owns the cap; every looping step and owning policy points to it.
- D2: The max travels with the artifact: `Max review rounds: 3` in the plan template, and `Artifact` plus `Round: N of 3` in every review report. Only the user raises the max.
- D3: Round 1 is complete; rounds 2 and 3 check only earlier findings and changed text; a new finding on unchanged text is a non-blocking note. The gate scope sentence and `## Scope Discipline` item 2 (full-file examination) gain this later-round exception, so the rules do not contradict.
- D4: At the cap: stuck report, wait for direction; unattended runs also write to the coordination board and never merge while waiting. The count restarts only on the user's explicit instruction.
- D5: Fix-and-verify: when the same check fails 3 times, stop and write the stuck report.
- D6: Caller and CI search runs only when a name, path, config key, script argument, or interface changes. It searches the old name or path with the built-in search under `## Tool Selection`, excludes git-ignored files and `node_modules`, `vendor`, `dist`, and `build`, and reads matching lines only. The provider list leaves the review policy. (This replaces the ticket's `git grep` wording with the same intent, so the common policy's tool order stays unchanged.)
- D7: A PR or MR review runs once per request.
- D8: A plan states decisions, files, and acceptance criteria, not final wording.
- D9: `Keep no cap and no demotion.` becomes `Keep no cap on findings and no demotion.` so it does not contradict the round cap.
- D10: Policy tests check sections, step pointers, and short tokens, never whole sentences. Rule quality is checked by the implementation review and `validate-policy-authoring.sh`.

## Deltas

- `ai/policies/ai-policy-code-review.md`: D1, D2 (report header), D3 (`## Iteration Protocol`, the gate scope sentence, and `## Scope Discipline` item 2), D4, D5, D6 (replace `## Scope Discipline` items 3 and 4 with one item), D7, D9.
- `ai/policies/ai-policy-issue-management.md`: D2 (plan template header line), D8 (`### Plan`), loop-cap pointer on `Re-review after each fix.`
- `ai/policies/ai-policy-knowledge.md`, `ai/policies/ai-policy-user-settings.md`: loop-cap pointer on the re-review bullet; touched bullets split to one action each.
- Procedures: loop-cap pointer in the five looping steps and in `implement-plan.md` `STEP-BUILD` (D5); `run-peer-review.md` `STEP-SCAN-SCOPE` (D6), `STEP-WRITE-REVIEW-REPORT` (D2, D7), `STEP-ITERATE-REVIEW` (D3).
- `design-docs/protocol-decisions.md`: one ADR entry and its `ADR-INDEX` line.
- Tests (D10):
  - `tests/test-issue-policy.sh`: replace the 19 code-review sentence pins (`:87-105`) with a check that `### Blocking Review Gate` exists; add a check that the plan template holds `Max review rounds: 3`.
  - `tests/test-peer-review-policy.sh`: replace the 15-anchor list (`:38-52`) with section and token checks (`## Scope Discipline`, `## Loop Cap`, `## Accepted Risks / Waivers`, `**Testing**`, `Round: N of 3`); add an absent check for the four provider names; add a check that each of the six looping steps names the loop cap; keep the validator, mock CLI, and table checks.
- Docs: `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`, rebuilt `docs/slides/simple-ai-workflow-slides.html`; `docs/announcements/v7.22.0.md` and the README banner.
- `ai-customization.md`: show the user the removal of the old cap bullet; the user edits this file.

## Acceptance Criteria

- AC1: Every loop is capped. Assertion: `tests/test-peer-review-policy.sh` fails when `## Loop Cap` leaves the policy or when any of the six named steps loses its loop-cap pointer.
- AC2: The max survives compaction. Assertion: the tests fail when the plan template loses `Max review rounds: 3` or the report format loses `Round: N of 3`.
- AC3: Reviews converge. Assertion: none by text test (D10); the implementation review checks that `## Iteration Protocol`, the gate, and `## Scope Discipline` item 2 carry the later-round rule without contradiction.
- AC4: The search is narrowed. Assertion: `tests/test-peer-review-policy.sh` fails when any of the four provider names returns to the review policy.
- AC5: The protocol stays valid. Assertion: `validate-policy-authoring.sh` passes on every edited policy and procedure with `0` trigger conflicts, `validate-protocol.sh` passes, `tests/test-docs-links.sh` passes with the new ADR, and `tests/run-all.sh` passes.

## Verification

- Targeted while building: `bash tests/test-peer-review-policy.sh`, `bash tests/test-issue-policy.sh`, `bash tests/test-docs-links.sh`, `validate-policy-authoring.sh` on edited files.
- Once at the end: `markdownlint-cli2` on changed `.md` files, `build-slides-html.sh` then `audit-slides.sh`, `validate-protocol.sh`, `bash tests/run-all.sh`. No `.ps1` changes, so no `win11` run.

## Peer Review Log

- Round 1 of 3, `ai/code-review-reports/2026-12-12_09-43_review-01.md`: CHANGES REQUESTED (0 Critical, 2 Major). Fixed: D3 now names the gate scope sentence and `## Scope Discipline` item 2 as the places that get the later-round exception; D6 states what to search (tracked, non-ignored files) and leaves the tool to `## Tool Selection`, so the common policy needs no change. Also applied the user's 2026-12-12 direction (D10): sentence-level test pins are replaced by section and token checks.
- Round 2 of 3, `ai/code-review-reports/2026-12-12_09-44_review-02.md`: CHANGES REQUESTED (0 Critical, 1 Major). Finding 1 resolved. Finding 2 still open: the `git grep` fallback was conditioned on filter capability, while `## Tool Selection` allows shell search only when the path is unreachable. Fixed: D6 drops `git grep` and uses the built-in search with git-ignored files and the four dependency and build folders excluded.
- Round 3 of 3, `ai/code-review-reports/2026-12-12_09-46_review-03.md`: APPROVED (0 Critical, 0 Major). Round 2 finding resolved.

## Risks and Rollback

- A weak model can still ignore a text rule; the visible `Round: N of 3` makes that less likely, not impossible.
- Narrowing the search can miss a caller of unchanged code; such callers are not affected by the change.
- Rollback: revert the squash commit.

## Close Sequence

- Repo `KamranAzeem/Simple-AI-Workflow`, base `master`, merge mode `direct` (squash), release `MINOR` `v7.22.0`.
- Baseline under the current `implement-plan.md`: on `"implement the plan"`, commit this plan, both edited tickets, and the uncommitted 2026-12-11 checkpoint (`ai/state/*.md`, `ai/daily-checkpoints/2026-12-11.md`) on `master` after a secrets and `Sensitive Names` scan; ask the user about the unrelated `ai/notes/notes.md` newline first. Open `feature/cap-review-and-fix-loops` and move the ticket to `in-progress/`.
- `STEP-BUILD` (tests first, then policies, procedures, ADR, docs, and the release drafts approved by the user) -> `STEP-REVIEW` (implementation review, 3 rounds max) -> `STEP-RECORD` (attach plan, close ticket, delete plan, checkpoint and checker) -> `STEP-COMMIT` -> terminal gate (branch ahead of `master`, clean tree, checkpoint range check) -> `STEP-SHIP` (squash-merge, delete branch, push, annotated tag `v7.22.0` pushed, GitHub Release, post-merge `validate-protocol.sh`).
