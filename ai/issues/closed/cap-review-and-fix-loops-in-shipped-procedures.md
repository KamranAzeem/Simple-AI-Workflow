Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Cap review and fix-and-verify loops at 3 rounds and narrow the caller and CI search, in every shipped procedure

Description:

Problem: five shipped procedures re-review until the review passes, with no round cap: `implement-plan.md` (`STEP-REVIEW`), `manage-issues.md` (`STEP-REVIEW-PLAN`, automatic for every plan), `create-handoff.md` (`STEP-REVIEW-HANDOFF`), `repair-knowledge-files.md` (`STEP-REVIEW-KNOWLEDGE-REPAIR`), and `repair-user-settings.md` (`STEP-REVIEW-SETTINGS-REPAIR`). The only cap (3 rounds, 2 for tests-only changes, even in autopilot) lives in this repo's own `ai-customization.md`, so no end-user project has it. One unattended session ran review loops for 7 hours (2026-12-10).

Goal: ship the cap to end-user projects through the procedures or the code-review policy.

Decisions to settle while grilling:

- Where the cap lives: `ai-policy-code-review.md` (one rule for all procedures) or each procedure.
- Round limit: 3 for code and plans, 2 for tests-only changes, as in this repo.
- On reaching the cap: stop, list the open findings, and wait for the user; never start the next round autonomously, including in autopilot.
- Whether the cap resets when the user answers.

Acceptance criteria:

- Every procedure that loops on a review names the cap and the stop behavior.
- A fixture test proves the cap text exists in each of the five procedures or in the one owning policy.
- `validate-protocol.sh`, `validate-policy-authoring.sh`, and `tests/run-all.sh` pass.

Evidence: `ai/artifacts/2026-12-11_19-15_token-usage-increase-investigation-v7-8-0-to-v7-21-2.md` (local report).

Related: `ai/issues/open/investigate-token-usage-increase-over-recent-releases.md`, `ai/issues/open/restore-lean-workflow-and-simplify-docs-rules.md`.

---
2026-12-11
Grilling settled (3 rounds):

- Location: one rule in `ai-policy-code-review.md`; the five looping procedures (`implement-plan`, `manage-issues`, `create-handoff`, `repair-knowledge-files`, `repair-user-settings`) point to it. No copy in each procedure.
- Limit: 3 review rounds per artifact, with no tests-only exception. A round is one review report, counted per artifact from its Peer Review Log or report numbers. The count resets only when the user answers at the cap.
- At the cap without `APPROVED`: stop and write a short stuck report: open findings with severity, the pattern behind them (repeating findings, new findings each round, or a step that cannot succeed in this setup), whether to revisit the issue or the approach, and one alternative. Then wait for the user. The approach check runs only at the cap, not earlier.
- Unattended runs (autopilot, handoff receiver): stop work, write the stuck report to the coordination board and chat, never merge, and wait.
- PR or MR review: exactly one review per request, reporting all findings in the changes. A later review happens only when the user asks again as a new request. No cap or loop applies. The Iteration Protocol and `STEP-ITERATE-REVIEW` keep only the user-requested re-review mechanics.
- A knowledge or settings repair that hits the cap leaves the old files unchanged and reports, as its procedure already says.
- Keep the policy text short and direct; no prose without a use.
- This repo's own cap bullet in `ai-customization.md` is proposed for removal after the shipped rule lands (the user edits that file); the "run only the targeted test script while iterating" bullet stays.
- Delivery: ADR entry, one fixture check (cap text in the policy and the pointer in each of the five procedures), a one-line edit to slide 69 ("until `APPROVED`"), and a MINOR release with a short announcement.
- The review-scope narrowing and proportional plan review stay in `restore-lean-workflow-and-simplify-docs-rules.md`.

---
2026-12-11
Gap check (after the first grilling), settled:

- Scope widened: the 3-attempt stop covers any fix-and-verify loop (review, tests, validators, builds), not only reviews. The user's PowerShell example was a failing-test loop that a review-only cap would not have stopped. Same stuck report, same wait.
- Counting: every review report carries `Artifact: <path>` and `Round: N` header lines; the next review reads the latest report for that artifact. Report numbers restart each day (`review-01`), so they cannot be the count. The report format in `ai-policy-code-review.md` gains the two lines.
- Answers at the cap: change the approach (count restarts), accept the open findings as a waiver in `## Accepted Risks / Waivers` and proceed, or drop the work. No bare "continue".
- Autopilot: the rule states it applies in autopilot and that finishing a task is never a reason to start another round. Whether a harness honors this cannot be proven from this repo (not verified).
- Evidence: this repo's own cap rule landed on 2026-12-10 at 21:51, after that day's review bursts, so it has no record of working unattended.
- Known limits: the fixture only checks the rule text, not behavior; each round still runs the repo-wide searches until `restore-lean-workflow-and-simplify-docs-rules.md` narrows them.

---
2026-12-12
Re-evaluated after the paused plan (3 plan-review rounds, all `CHANGES REQUESTED`). The paused plan was deleted. These decisions replace the earlier ones where they differ:

- **First-pass plans:** a plan states the decisions, the files, and the acceptance criteria; it cites the grilling decisions and does not draft final policy wording.
- **Converging reviews:** round 1 is complete. Rounds 2 and 3 check only the earlier findings and the text that changed; a new finding on unchanged text is a non-blocking note.
- **Max rounds travel with the artifact:** the plan template gets a `Max review rounds: 3` header line; every review report gets `Artifact: <path>` and `Round: N of 3`; the Peer Review Log records `Round N of 3`. Only the user can raise the max. This keeps the limit visible after a conversation is compacted.
- **At the cap:** stop, write the stuck report (open findings with severity, the pattern behind them, whether to revisit the issue or the approach, one alternative), and wait for the user's direction. In an unattended run also write it to the coordination board, and never merge while waiting. The count restarts only on the user's explicit instruction. It applies in autopilot; finishing a task is never a reason to start another round.
- **Dropped:** the "accept the open findings" answer and the waiver handling from the gap check. The user's direction at the cap decides.
- **Fix-and-verify:** one rule: when the same check fails 3 times, stop and write the stuck report.
- **Caller and CI search (moved here from `restore-lean-workflow-and-simplify-docs-rules.md`):**
  - Search only when a function, file path, config key, script argument, or interface is renamed, moved, deleted, or changed in shape. Internal logic changes need no caller search.
  - Search with `git grep` for the old name or path. It reads tracked files only and finds references in code, docs, and any CI definition without a provider list.
  - Read only the matching lines, not whole files.
  - Skip `node_modules`, `vendor`, `dist`, and `build` even when tracked.
  - Review a changed CI file like any changed file. Check live CI runs only in a PR or MR review with a provider CLI.
  - The named provider list (`.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Dockerfile`) leaves the code-review policy. The codebase-examination inventory keeps its list.
- **PR or MR review:** once per request, as settled earlier.
- **Delivery:** ADR entry; fixture updates in `tests/test-peer-review-policy.sh` and `tests/test-issue-policy.sh`; docs (`docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`); MINOR release with a short announcement.

---
2026-12-12
Plan attached below. (APPROVED in round 3 of 3; the caller search uses the built-in search instead of `git grep`, to respect `## Tool Selection`.)

## Implementation Plan

### Plan: Cap review and fix-and-verify loops at 3 rounds and narrow the caller and CI search

Max review rounds: 3

#### Goal

- Stop every shipped review loop and fix-and-verify loop after 3 rounds, report why it is stuck, and wait for the user.
- Make reviews converge and cost less: complete first round, later rounds only re-check, and caller or CI search only when a name or path changes.

#### Evidence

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

#### Depth

Size `S`, protocol-rule change: context, decisions, and acceptance criteria. Final wording is written at implementation and follows `ai-policy-meta.md` (one sentence and one action per bullet).

#### Context

A review that keeps finding new things, or a test that can never pass in this setup, turns a small ticket into hours of work. In unattended runs nobody stops it. The ticket settles the rules; this plan names where each one goes.

#### Decisions (ADR)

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

#### Deltas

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

#### Acceptance Criteria

- AC1: Every loop is capped. Assertion: `tests/test-peer-review-policy.sh` fails when `## Loop Cap` leaves the policy or when any of the six named steps loses its loop-cap pointer.
- AC2: The max survives compaction. Assertion: the tests fail when the plan template loses `Max review rounds: 3` or the report format loses `Round: N of 3`.
- AC3: Reviews converge. Assertion: none by text test (D10); the implementation review checks that `## Iteration Protocol`, the gate, and `## Scope Discipline` item 2 carry the later-round rule without contradiction.
- AC4: The search is narrowed. Assertion: `tests/test-peer-review-policy.sh` fails when any of the four provider names returns to the review policy.
- AC5: The protocol stays valid. Assertion: `validate-policy-authoring.sh` passes on every edited policy and procedure with `0` trigger conflicts, `validate-protocol.sh` passes, `tests/test-docs-links.sh` passes with the new ADR, and `tests/run-all.sh` passes.

#### Verification

- Targeted while building: `bash tests/test-peer-review-policy.sh`, `bash tests/test-issue-policy.sh`, `bash tests/test-docs-links.sh`, `validate-policy-authoring.sh` on edited files.
- Once at the end: `markdownlint-cli2` on changed `.md` files, `build-slides-html.sh` then `audit-slides.sh`, `validate-protocol.sh`, `bash tests/run-all.sh`. No `.ps1` changes, so no `win11` run.

#### Peer Review Log

- Round 1 of 3, `ai/code-review-reports/2026-12-12_09-43_review-01.md`: CHANGES REQUESTED (0 Critical, 2 Major). Fixed: D3 now names the gate scope sentence and `## Scope Discipline` item 2 as the places that get the later-round exception; D6 states what to search (tracked, non-ignored files) and leaves the tool to `## Tool Selection`, so the common policy needs no change. Also applied the user's 2026-12-12 direction (D10): sentence-level test pins are replaced by section and token checks.
- Round 2 of 3, `ai/code-review-reports/2026-12-12_09-44_review-02.md`: CHANGES REQUESTED (0 Critical, 1 Major). Finding 1 resolved. Finding 2 still open: the `git grep` fallback was conditioned on filter capability, while `## Tool Selection` allows shell search only when the path is unreachable. Fixed: D6 drops `git grep` and uses the built-in search with git-ignored files and the four dependency and build folders excluded.
- Round 3 of 3, `ai/code-review-reports/2026-12-12_09-46_review-03.md`: APPROVED (0 Critical, 0 Major). Round 2 finding resolved.
- Implementation review: round 1 of 3 (`2026-12-12_10-05_review-04.md`) CHANGES REQUESTED, 3 Minor (fixed-3 assumptions, two-action bullets, `STEP-ITERATE-REVIEW` scope); round 2 of 3 (`2026-12-12_10-08_review-05.md`) APPROVED, one non-blocking note applied.

#### Risks and Rollback

- A weak model can still ignore a text rule; the visible `Round: N of 3` makes that less likely, not impossible.
- Narrowing the search can miss a caller of unchanged code; such callers are not affected by the change.
- Rollback: revert the squash commit.

#### Close Sequence

- Repo `KamranAzeem/Simple-AI-Workflow`, base `master`, merge mode `direct` (squash), release `MINOR` `v7.22.0`.
- Baseline under the current `implement-plan.md`: on `"implement the plan"`, commit this plan, both edited tickets, and the uncommitted 2026-12-11 checkpoint (`ai/state/*.md`, `ai/daily-checkpoints/2026-12-11.md`) on `master` after a secrets and `Sensitive Names` scan; ask the user about the unrelated `ai/notes/notes.md` newline first. Open `feature/cap-review-and-fix-loops` and move the ticket to `in-progress/`.
- `STEP-BUILD` (tests first, then policies, procedures, ADR, docs, and the release drafts approved by the user) -> `STEP-REVIEW` (implementation review, 3 rounds max) -> `STEP-RECORD` (attach plan, close ticket, delete plan, checkpoint and checker) -> `STEP-COMMIT` -> terminal gate (branch ahead of `master`, clean tree, checkpoint range check) -> `STEP-SHIP` (squash-merge, delete branch, push, annotated tag `v7.22.0` pushed, GitHub Release, post-merge `validate-protocol.sh`).
