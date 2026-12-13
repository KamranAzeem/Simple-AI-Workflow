Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: L)
Label:
URL:
Blocked by:
Summary: Restore a lean workflow by removing disproportionate plan/review ceremony for small changes, and cut defects per planning and review round at no extra cost (documentation test ceremony was removed separately, see `ai/issues/closed/remove-documentation-tests-and-count-pins.md`)

Description:

Goal: audit and remove the heavy protocol rules that make routine and documentation work slow, restoring a lean, practical workflow.

Observed pain points to audit and simplify:

1. **No lightweight docs-only path (`ai-policy-issue-management.md`, `ai-policy-code-review.md`):** plain `docs/*.md` and `README.md` edits currently go through the same 11-section Plan Template, behavioral-assertion ACs, multi-round `rubber-duck` plan review, baseline chore commit, feature branch, implementation review, plan attachment, and checkpoint cycle as production code.
2. **Zero-demotion / blocking review churn (`ai-policy-code-review.md` `Blocking Review Gate` and `Scope Discipline`):** `No cap and no demotion` plus pulling pre-existing defects from untouched lines in `reviewed-file scope` turns small touches into 4-5+ round whack-a-mole loops over wording or pre-existing script style nits.
3. **Behavioral-assertion requirement for plain prose (`ai-policy-issue-management.md`):** plans require a behavioral assertion per AC, forcing artificial one-time verification scripts for plain prose.
4. **Heavy ceremony in `PROCEDURE IMPLEMENT-PLAN` / `PROCEDURE WRITE-CHECKPOINT`:** baseline chore commit exact file-list pinning across midnight diary boundaries, full-deck slide preview rendering (`render-slides-preview.sh` across ~95 slides) on minor edits, and duplicate bookkeeping across plans, tickets, checkpoints, and state files.

Scope for planning/grilling:

- Audit every policy (`ai/policies/`) and procedure (`ai/procedures/`) rule contributing disproportionate overhead to small changes.
- Define a lightweight path for small and docs-only changes without multi-round plan review.
- Simplify `ai-policy-code-review.md` and `ai-policy-issue-management.md` (distinguish real correctness/security bugs from non-blocking nits) while keeping real safety gates (branch protection on `master`/`main`, secrets/sensitive-names checks, `validate-protocol.sh`, and deterministic unit tests for real code/scripts) intact.
- Keep every change inside the workflow repository; end-user projects must keep working unchanged.

Acceptance criteria (to refine during grilling):

- Lightweight path agreed with the user and documented in the relevant policies/procedures without breaking core safety guardrails.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass cleanly after simplification.

Related: `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-code-review.md`, `ai/policies/ai-policy-presentation.md`, `ai/policies/ai-policy-meta.md`, `ai/procedures/implement-plan.md`.

---
2026-12-11
Grilling settled (3 rounds, scope later narrowed to workflow rules only):

- Keep mandatory implementation peer review on all `S`/`M`/`L`/`XL` non-doc issues; require pre-implementation plan peer review only for `L`/`XL`, architectural, or protocol-rule (`AGENTS.md`, `ai/policies/`, `ai/procedures/`) changes.
- Narrow the blocking gate to `Critical` and `Major` findings inside changed lines/ticket scope, keeping security/compliance findings blocking; `Minor` and untouched pre-existing flaws become non-blocking notes/follow-up tickets.
- Drop the separate `master` baseline chore commit so planning edits ride onto the feature branch.
- Docs-only fast path: skip Plan Template, behavioral-assertion ACs, and `rubber-duck` loops for `docs/` and `README.md` edits; render only changed slides.

2026-12-11
A 7-round plan for the first version of this ticket was dropped: it over-engineered user-project portability of the docs fast path. Re-plan from a small scope when this ticket is picked up.

---
2026-12-11
Token evidence from `investigate-token-usage-increase-over-recent-releases.md`: review loops and review scope are the largest measured cost drivers. This ticket owns these two items; the round cap has its own ticket (`cap-review-and-fix-loops-in-shipped-procedures.md`):

- Block only on Critical and Major findings in the changed lines or the ticket scope; keep security and compliance blocking.
- Run the repo-wide caller, CI/CD, and testing search for code changes only, not for knowledge, settings, or doc reviews.
- Run plan review automatically only for large or protocol-rule plans.

---
2026-12-12
The caller and CI/CD search narrowing moved to `cap-review-and-fix-loops-in-shipped-procedures.md`. This ticket keeps the Critical and Major blocking scope and the proportional plan review.

---
2026-12-13
Merged in `reduce-defects-in-planning-and-code-review-without-more-cost.md` (now closed). Added scope: fewer defects per planning and review round, with no extra tokens or time per run.

Problem: one plan took several review rounds. Round 1 found 2 Critical, 20 Major, and 1 Minor finding, and it needed a user restart of the round count to finish. By the author's own analysis (judgment, not a measurement) about half the findings were author misses: edge states never tried (interrupted run, second run, shrinking store, old data), a number labeled measured but taken from the wrong range, sections that contradicted each other, an incomplete reference search, and a customization rule applied without checking that it applied. The rest came from the review loop growing the mechanism, because Minor findings block approval and the reviewer was told to report every finding.

Ideas to evaluate, none decided:

- A short author self-audit before the plan review that replaces work, not adds it: re-measure every number in Evidence, find references by search, list the interrupted, second-run, legacy, and empty cases for each new rule, check that every acceptance criterion can fail and contradicts no delta, re-read the whole plan after the last edit, and state whether each customization rule applies.
- Grilling: when a new stateful mechanism is proposed, ask the interrupted, second-run, shrink, and legacy questions during the grilling.
- Check whether any rule in the planning, plan-review, or code-review policies makes the model follow ceremony over judgment, and cut or merge it. The user asks whether the policies hold back model judgment.
- The Critical and Major blocking scope already listed above is the reviewer standard: block only on data loss, a contradiction, a rule nothing can verify, a missed required update, or a test that would break, and record the rest as notes.

Decision: any new step must replace work, so tokens per run stay the same or fall.

Acceptance criteria added:

- The planning and review policies carry the agreed changes with no net increase in the steps a run performs.
- For a sample of recent review reports in `ai/code-review-reports/`, record how many findings came from author misses, from review scope growth, and from policy-forced ceremony, and compare findings per round and rounds to approval before and after.
- Any new check tests structure, not prose.

Related added: `ai/issues/open/plans-detailed-enough-for-a-weaker-model-to-implement.md`, `ai/issues/closed/plan-quality-rules.md`, `ai/issues/closed/plan-quality-follow-up-rules.md`, `ai/issues/closed/plan-review-loop-budget.md`, `ai/policies/ai-policy-thinking-modes.md`.
