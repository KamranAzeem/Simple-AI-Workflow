Reported: 2026-12-13
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Reduce defects in planning and code review without more cost or time

Description:

Problem: one plan on 2026-12-13 took several review rounds. Round 1 found 2 Critical, 20 Major, and 1 Minor finding, and it needed a user restart of the round count to finish. In the author's own analysis about half the findings were author misses: edge states never tried (interrupted run, second run, shrinking store, old data), a number labeled measured but taken from the wrong range, sections that contradicted each other, an incomplete reference search, and a customization rule applied without checking that it applied. The rest came from the review loop growing the mechanism, because Minor findings block approval and the reviewer was told to report every finding. This analysis is the author's judgment, not a measurement.

Goal: planning and code-review policies that give fewer defects per round and converge faster, with no extra tokens or time per run. The user also asks whether the policies hold back model judgment, and wants that checked.

Ideas to evaluate, none decided:

- A short author self-audit before the plan review that replaces work, not adds it: re-measure every number in Evidence, find references by search, list the interrupted, second-run, legacy, and empty cases for each new rule, check that every acceptance criterion can fail and contradicts no delta, re-read the whole plan after the last edit, and state whether each customization rule applies.
- A reviewer standard that blocks only on data loss, a contradiction, a rule nothing can verify, a missed required update, or a test that would break, and records the rest as notes. This overlaps `restore-lean-workflow-and-simplify-docs-rules.md`; decide who owns it.
- Grilling: when a new stateful mechanism is proposed, ask the interrupted, second-run, shrink, and legacy questions during the grilling.
- A customization rule states its own condition. For example, `ai-customization.md` could say the Windows 11 and PowerShell checks apply only when a change adds or edits an end-user PowerShell script. This change is in a user-owned file.
- Check whether any rule in the planning, plan-review, or code-review policies makes the model follow ceremony over judgment, and cut or merge it.

Decisions to settle while grilling:

- Whether to merge this ticket with `restore-lean-workflow-and-simplify-docs-rules.md` or keep it separate.
- The cost rule: a new step must replace work, so tokens per run stay the same or fall.
- How to know it worked: findings per round and rounds to approval, compared across a few recent plans, using the reports in `ai/code-review-reports/`.

Acceptance criteria:

- The planning and review policies carry the agreed changes with no net increase in the steps a run performs.
- The ticket records, for a sample of recent review reports, how many findings came from author misses, from review scope growth, and from policy-forced ceremony.
- Any new check tests structure, not prose.

Related: `ai/issues/open/plans-detailed-enough-for-a-weaker-model-to-implement.md`, `ai/issues/open/restore-lean-workflow-and-simplify-docs-rules.md`, `ai/issues/closed/plan-quality-rules.md`, `ai/issues/closed/plan-quality-follow-up-rules.md`, `ai/issues/closed/plan-review-loop-budget.md`, `ai/issues/closed/cap-review-and-fix-loops-in-shipped-procedures.md`, `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-code-review.md`, `ai/policies/ai-policy-thinking-modes.md`.

---
2026-12-13
Merged into `restore-lean-workflow-and-simplify-docs-rules.md` at the user's request. That ticket now holds this scope; no work is tracked here.
