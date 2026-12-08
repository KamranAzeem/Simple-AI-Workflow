<!-- STATE-FILE-HEADER: next-steps.md START -->
**State-file header. Source: `ai-policy-common.md`, section `## State File Ownership Protocol`, subsection `### Canonical State-File Headers`. Canonical; copy verbatim; do not edit.**

- **Write only:** open items only, oldest first, one item per line; no commands, implementation steps, investigation notes, or rationale.
- **Delete on done:** remove each item when it is finished; never keep completed items or history.
- **Never drop:** an unfinished item stays until it is done.
- **Brevity:** at most three short bullets per item.
- **Size:** counted in the shared state-file budget in `ai-policy-common.md`. Delete completed items; if open items still exceed the budget, keep them and report the overage. Never drop an unfinished item.
- **Writer:** only the project-root orchestrator writes this file; other agents report on the coordination board.
- **Repair:** if this block is missing or does not match the policy, run `repair state files`. Never rewrite it by hand.

<!-- STATE-FILE-HEADER: next-steps.md END -->

## Pending

- Refresh the state-file headers in each existing project after v7.0.0.
- Verify the team publish path against a live store when one is configured.
- Confirm a reliable post-compaction hook; update the manual-recovery docs if one appears.
- Sync AGENTS.md and the v7.7.0 layout into downstream projects.
- Migrate the live User AI Directory with a dry run, then the real sync.
- Plan the young learner policy after folding the locked design into the ticket; Linux first, Windows later. `ai/issues/open/young-learner-programming-teacher-policy.md`
- Decide next step for protected-spec-paths ticket: reconcile design conflicts, re-scope, or grill. `ai/issues/open/protected-specification-paths-and-spec-change-approval.md`
- Reduce the time and token cost of `repair state files` and `repair knowledge files`; users report an hour-plus run and heavy quota use. File a ticket first.
- Decide the progress file window: shorten it below 14 days or let the budget trigger trimming again; the boot cost is the reason. Measure boot tokens first.
- Resolve the slim-edition request using `ai/knowledge/boot-baseline-token-cost-levers.md`.
- Evaluate replacing `Start-Job` in `Test-BoundedPath` inside `support-files/sync-agents-md.ps1` (raised during v7.12.5; out of path-probe scope).
- Decide whether to close or narrow `validator-checks-for-banned-modals-and-tables.md` (largely superseded by `test-common-prose-shape.sh`). `ai/issues/open/validator-checks-for-banned-modals-and-tables.md`
- Re-scope or close `protocol-procedure-tdd-spec-driven-verification.md` (`/tests/` and 36 fixtures shipped; 3 pilot scenarios remain). `ai/issues/open/protocol-procedure-tdd-spec-driven-verification.md`
- Remove remaining ceremonial heading and prose assertions from documentation tests. `ai/issues/open/retire-ceremonial-prose-assertions-in-doc-tests.md`
- Plan and implement peer-review pipeline, blast-radius, testing, and waiver-tracking updates. `ai/issues/open/peer-review-pipeline-blast-radius-and-testing-gaps.md`
- Plan and implement issue-management dedup, dependency, and tracker-CLI updates. `ai/issues/open/issue-management-dedup-dependencies-and-tracker-cli.md`
- Plan and implement codebase-examination map refresh and CI-entrypoint updates. `ai/issues/open/codebase-examination-map-refresh-and-ci-entrypoints.md`
- Plan and implement thinking-modes contradiction re-ask and interactive-mode guard. `ai/issues/open/thinking-modes-contradiction-reask-and-interactive-mode-guard.md`
- Plan and implement shapes for unstructured workflow items (exempting notes and pending). `ai/issues/open/define-shapes-for-unstructured-workflow-items.md`
