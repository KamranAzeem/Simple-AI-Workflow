Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Narrow the review gate to Critical and Major findings and review a plan only when the change needs it

Description:

Problem: every Critical, Major, and Minor finding blocks approval, and findings from the whole reviewed file count. Small touches turn into multi-round loops over wording and old style nits, and every plan gets a plan review.

Parent: `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14). Ship after `ai/issues/open/read-live-files-before-grilling-and-before-the-plan.md`, because narrowing the gate lowers review strictness and that ticket replaces it with earlier reading.

Decisions (settled in grilling):

- Severity: Critical means security or data loss. Major means a contradiction, a rule nothing can verify, a missed required update, or a test that would break. Only Critical and Major block, and only inside the changed lines or the ticket scope.
- Minor findings and findings in untouched lines are non-blocking notes in the report. The author may fix them. No ticket is filed automatically.
- Security and compliance findings stay blocking until fixed or waived by the user.
- Plan review runs for any `AGENTS.md`, policy, or procedure change, and for L/XL and architectural work. It does not run for S/M non-protocol work or docs-only changes. This repo gets little saving, because nearly every change here is a protocol change.
- Implementation peer review stays mandatory for all non-docs S, M, L, and XL work.
- Acceptance criteria on policy or procedure text are proved by an existing structural check, a new structural check, or the implementation review. A behavioral assertion stays required only when the change touches a script, a validator, or a test. This removes "Static policy text may assert exact clauses" from `ai-policy-issue-management.md`; `ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md` also targets that sentence, so whichever ships first removes it and the other drops that item.
- The 3-round loop cap, the stuck report, and the reference search only on a changed name or path stay as shipped.

Decisions settled in grilling, round 5 (2026-12-14):

- Major also covers a defect that makes the change fail its purpose, such as a logic error, a broken caller, or a broken build or release gate. A broken core build or release gate moves from Critical to Major, and "broken core functionality" leaves the Critical definition.
- A plan that gets no plan review (S or M, not a protocol change, not architectural) is not implementable until the user approves it. The AI says at the end of planning that the plan is ready and unreviewed and asks for the approval; the approval is recorded in the plan's Peer Review Log, and `implement-plan.md` accepts either an APPROVED plan review or that recorded approval.
- Architectural means a change to a boundary between components, a public interface, a data model, or infrastructure. The AI proposes the call and the user confirms it. A plan review runs for L and XL, for protocol changes, and for architectural changes. The AI estimate is the size when `Size` is `Human-to-decide`.
- Security and compliance findings block even in untouched lines of a file the review reads, until fixed or waived by the user. Every other finding outside the changed lines and the ticket scope is a non-blocking note.
- Every caller of the gate inherits the narrower gate: repair knowledge files, repair user settings, create handoff, design docs, refactoring, issue management, and the plan and implementation reviews. The code-review policy stays the only owner.
- Evidence (judgment from a parse of review reports since 2026-12-07): 170 reports, 31 Critical, 418 Major, 60 Minor findings, and 10 reports with Minor findings only. Making Minor non-blocking saves little; the narrow Major list does the work. The "after" numbers can only be measured after the change has been used for a while.
- Plan deltas to carry: the plan-template paragraph, the sentence pins in `tests/test-issue-policy.sh`, `manage-issues.md` `STEP-PLAN` and `STEP-REVIEW-PLAN`, `implement-plan.md` `STEP-PREFLIGHT`, `docs/workflow-guide.md` sections 12 and 16, an ADR that amends the 2026-11-25 and 2026-10-28 decisions, and a note in `review-all-tests-for-fixed-phrases-and-keep-them-structural.md` that this ticket removed the "Static policy text may assert exact clauses" sentence.

Acceptance criteria:

- `ai-policy-code-review.md` defines the four severities with the named Critical and Major cases and states which findings block.
- `ai-policy-issue-management.md` states when a plan needs plan review and the acceptance-criteria rule above.
- A sample of recent review reports in `ai/code-review-reports/` shows how many findings would no longer block, recorded in the ticket before and after.
- Any new check tests structure, not prose.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

Related: `ai/policies/ai-policy-code-review.md`, `ai/policies/ai-policy-issue-management.md`, `ai/procedures/run-peer-review.md`, `ai/procedures/implement-plan.md`, `tests/test-issue-policy.sh`, `tests/test-peer-review-policy.sh`.

---
2026-12-14
Plan written: `ai/plans/narrow-the-review-gate-and-scope-plan-review.md` (size M, protocol-rule change, MINOR release `v7.27.0`). It carries the round 5 decisions and one more from planning: the closing impact read still runs for every plan, reviewed or not.
