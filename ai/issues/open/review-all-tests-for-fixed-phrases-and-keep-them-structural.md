Reported: 2026-12-12
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Review all tests and replace fixed-phrase pins with structural checks

Description:

User note (2026-12-12): tests should not pin fixed words or phrases. Where it makes sense, a test checks only the shape or structure of a file, policy, or procedure. Tests must be short, precise, and efficient, and must not add friction, delay, or token use.

Context: v7.22.0 already replaced the sentence pins in `tests/test-issue-policy.sh` (code-review gate) and `tests/test-peer-review-policy.sh`. The review-gate change (v7.27.0) then removed the plan-template pins from `tests/test-issue-policy.sh` and the "Static policy text may assert exact clauses" sentence from `ai-policy-issue-management.md`. The docs-only change (v7.28.0) replaced the whole-sentence approval pin in `tests/test-issue-policy.sh` with a section-token check. The baseline-commit change (v7.29.0) removed the four baseline sentence pins from the same test. Other tests still pin exact sentences, for example `tests/test-common-prose-shape.sh` and the policy fixtures that use `present` with whole sentences.

To discuss with the user before planning:

- Which checks stay: validators, script behavior, fixtures for sync and repair, section and step structure.
- Which pins go: whole sentences, prose words, counts.

Acceptance criteria (to refine):

- No test asserts a whole policy sentence unless the user keeps it on purpose.
- `tests/run-all.sh` passes and runs faster than before.

Related: `ai/issues/closed/cap-review-and-fix-loops-in-shipped-procedures.md`, `ai/issues/closed/remove-documentation-tests-and-count-pins.md`.

---
2026-12-12
User direction (this repository only; tests in end-user repositories are not governed here): the workflow's tests and checks stay simple, efficient, and to the point. They must not pin on prose, and they must not be over-engineered. Avoid shell scripts as tests as much as possible. Open question for the discussion: what replaces the 42 shell test scripts (for example PowerShell 7, which already runs on both hosts), and which scripts move first.
