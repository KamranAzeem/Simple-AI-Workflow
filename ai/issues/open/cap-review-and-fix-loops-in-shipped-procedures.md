Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Cap review and fix-and-verify loops at 3 attempts in every shipped procedure, in autopilot too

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
