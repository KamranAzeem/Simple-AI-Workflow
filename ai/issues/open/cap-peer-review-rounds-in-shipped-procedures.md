Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Cap peer-review rounds in every shipped procedure, in autopilot too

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
