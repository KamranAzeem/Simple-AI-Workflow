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

Acceptance criteria:

- `ai-policy-code-review.md` defines the four severities with the named Critical and Major cases and states which findings block.
- `ai-policy-issue-management.md` states when a plan needs plan review and the acceptance-criteria rule above.
- A sample of recent review reports in `ai/code-review-reports/` shows how many findings would no longer block, recorded in the ticket before and after.
- Any new check tests structure, not prose.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

Related: `ai/policies/ai-policy-code-review.md`, `ai/policies/ai-policy-issue-management.md`, `ai/procedures/run-peer-review.md`, `ai/procedures/implement-plan.md`, `tests/test-issue-policy.sh`, `tests/test-peer-review-policy.sh`.
