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

---
2026-12-14
Grilling paused after the round 1 form was cancelled. Open questions: split into child tickets; plan review scope for protocol-rule changes in this repo (almost every change here is one, so the settled rule saves little); what replaces the baseline commit (it also lands post-merge state and diary edits); what a docs-only change keeps (implementation review or not).

Problem raised by the user: during planning the AI often says "I missed this in the grilling" or finds a conflict in a policy, procedure, or script. End users likely hit the same, then spend three plan review rounds and may still end with Critical or Major defects. Quality ranks above time and token cost; no ceremony wanted.

Evidence (judgment from two reports, `review-18` plan round 1 with 2 Critical and 21 Major, and `review-24` implementation round 1; one ticket only, confirm on more reports):

- About 11 plan findings were mechanism edge cases (same-minute name collision, store shrinking mid-pass, legacy manifests, interrupted run). Only state questions in the grilling find these.
- About 7 were missed facts about current state (the existing `deep` audit, exempt files, step order in the procedure, a false slide line, a customization rule). A targeted read of the files the change touches finds these.
- About 4 were weak acceptance criteria and 1 was a wrong number. The self-audit covers these.
- Implementation findings were mostly the new policy contradicting the new procedure written by the same author.

Idea examined: a full codebase examination before every grilling. Verdict: do not make it mandatory.

- No relevance filter before the topic is known.
- A summary loses the exact lines where the defects live.
- It goes stale during a long session and can carry a wrong "measured" number into the plan.
- It fills the context early (lost in the middle).
- It does not fit a real end-user codebase.

Accepted instead, to settle in grilling:

1. Targeted evidence read before round 1: the files the ticket names plus a reference search on the topic's identifiers, read in full; each question cites its fact.
2. State questions during grilling for any new stateful mechanism (interrupted, second run, shrink, legacy).
3. Closing impact read after the last round and before writing the plan: read every file the decisions change, list contradictions and missed required updates, ask them to the user as a final round.

Codebase map as the index (user direction):

- The map only helps find where to look. Facts always come from the live files read in full. A stale or wrong map can mislead only the search, so the reference search runs beside it.
- The format is fixed already: `ai-policy-codebase-examination.md` (Phase 1) defines the sections, and `- **Last examined**: YYYY-MM-DD` sits under `## Context`. No header change is needed.
- A hook exists: `ai-policy-issue-management.md` (`### Ticket Content`) already checks any existing map before planning, only to spot resolved work. Extend that check; add no new ceremony.
- No map and the change is M, L, or XL on code or protocol: build one, asked once as a file creation. Skip for S and docs-only, where the ticket's files plus a reference search are enough.
- Map exists: always read it, even for S, after the freshness check.
- Freshness check: `git log --since=<Last examined> --name-only` plus `git status`. The date is a weak watermark (maps may not hold commit hashes), so an over-inclusive `--since` is the safe side. States: fresh; drifted (changes inside mapped areas); stale (a top-level path, build file, or CI file added, removed, or changed). Drifted and stale get an incremental refresh bounded by the delta, so cost follows what changed, not repo size. Thresholds are open.
- For a codebase that changes every commit, refresh lazily at the next grilling, not at each commit or checkpoint, so no work happens when nobody grills.
- Live example: this repo's map is dated 2026-12-10. Since then: 28 commits, one new policy, 15 test files changed. The map says 28 policies; the tree has 29. Counts go stale first; consider dropping volatile counts from the map shape.
- The rule belongs in `ai-policy-thinking-modes.md` (`## Grilling`) so ticket planning and ad hoc grilling share it; `manage-issues.md` `STEP-PLAN` points to it.

Likely child ticket when the split is decided: pre-grilling evidence read and closing impact read.

Related added: `ai/policies/ai-policy-codebase-examination.md`, `ai/procedures/examine-codebase.md`, `ai/procedures/manage-issues.md`, `ai/policies/ai-policy-thinking-modes.md`.

---
2026-12-14
Grilling round 1 settled (user answers):

- Split into three child tickets, in this order: (1) review gate plus plan-review scope, (2) docs-only path, (3) baseline commit, self-audit, and the evidence read. This ticket closes as the parent. Round 2 revisits where the evidence read goes.
- Plan review stays as settled: any `AGENTS.md`, policy, or procedure change gets plan review, plus L/XL and architectural work. The saving comes from skipping plan review on S/M non-protocol work and on docs-only changes.
- Drop the baseline chore commit. Dirty `ai/` paths ride onto the feature branch when it opens. Round 2 settles which paths, and the clean-tree terminal gate.
- Docs-only changes get no implementation review. They keep the ticket, a feature branch, `markdownlint-cli2`, `tests/test-docs-links.sh`, and the checkpoint; slide changes also run `tests/test-docs-audit.sh`.

Conflict found while grilling: `ai-policy-common.md` says to open the branch before making any change to the files, but `ai-policy-issue-management.md` says to create the plan under `ai/plans/` and not to open a branch for planning. The implementation must exempt `ai/` planning records from the branch-first rule.

Grilling round 2 settled (user answers):

- The evidence read and closing impact read become their own fourth child ticket, shipped first, before the gate narrowing, because the gate narrowing lowers review strictness and this read is the quality lever.
- All dirty `ai/` paths ride onto the feature branch when it opens (the user chose this over a rule that carries only this ticket's files). Consequence accepted: another ticket's waiting plan and ticket file land in this ticket's commit and squash merge. The clean-tree terminal gate stays valid because every `ai/` path is committed; a dirty file outside `ai/` still fails the gate.
- Severity: Critical means security or data loss. Major means a contradiction, a rule nothing can verify, a missed required update, or a test that would break. Minor findings and findings in untouched lines are non-blocking notes in the report; the author may fix them and no ticket is filed automatically. Security and compliance findings stay blocking.
- Docs-only on a mixed change: any file outside the docs-only set makes the whole change a normal change.

Grilling round 3 settled (user answers):

- Acceptance criteria on policy or procedure text: proved by an existing structural check, a new structural check, or the implementation review. A behavioral assertion stays required only when the change touches a script, a validator, or a test. This rewrites the plan template paragraph in `ai-policy-issue-management.md` and belongs to the gate and plan-review scope child ticket. It removes "Static policy text may assert exact clauses", which `review-all-tests-for-fixed-phrases-and-keep-them-structural.md` also targets; whichever ships first removes it and the other drops that item.
- No separate author self-audit step. The evidence read covers re-measuring, reference search, and edge cases. The three leftover checks (each criterion can fail, re-read the plan after the last edit, customization rules apply) fold into the closing impact read. The baseline-commit ticket then holds only the baseline change.
- Map freshness has two outcomes and no numeric thresholds. Fresh: no change in git history since `Last examined` and no uncommitted change in mapped areas, so read the map. Changed: refresh incrementally, bounded by the changes, and also update the directory map and entrypoints sections when a top-level path or a build or CI file changed.
- The closing impact read runs before every plan that gets a plan review (any protocol-rule change, L/XL, architectural), whether or not a grilling happened. Plans without plan review skip it.

Grilling round 4 settled (user answers):

- Map freshness with no git history compares file modification times: any file in the mapped areas newer than the map file counts as changed.
- This parent ticket closes now.

---
2026-12-14
Closed as split. Grilling is complete (4 rounds, 14 questions, no unresolved branch). Gist: keep one complete workflow, add earlier reading (the live files before the first question and before the plan) as the quality lever, then narrow the review gate and plan review, add a docs-only light path, and drop the baseline commit. Every settled decision is copied into the child tickets, so this ticket holds nothing new. Ship order:

1. `ai/issues/open/read-live-files-before-grilling-and-before-the-plan.md`
2. `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md`
3. `ai/issues/open/docs-only-changes-skip-plan-and-implementation-review.md`
4. `ai/issues/open/drop-the-baseline-chore-commit-and-carry-dirty-ai-paths.md`

Open items carried: confirm the defect-source split (author misses, mechanism edge cases, scope growth) on more review reports, and check the average round count before and after each child ships.
