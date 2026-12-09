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
- Decide the progress file window: shorten it below 14 days or let the budget trigger trimming again; the boot cost is the reason. Measure boot tokens first.
- Resolve the slim-edition request using `ai/knowledge/boot-baseline-token-cost-levers.md`.
- Evaluate replacing `Start-Job` in `Test-BoundedPath` inside `support-files/sync-agents-md.ps1` (raised during v7.12.5; out of path-probe scope).
- Decide whether to close or narrow `validator-checks-for-banned-modals-and-tables.md` (largely superseded by `test-common-prose-shape.sh`). `ai/issues/open/validator-checks-for-banned-modals-and-tables.md`
- Re-scope or close `protocol-procedure-tdd-spec-driven-verification.md` (`/tests/` and 36 fixtures shipped; 3 pilot scenarios remain). `ai/issues/open/protocol-procedure-tdd-spec-driven-verification.md`
- Redraw the 27 legacy diagrams in D2 across six batch tickets to close the readability epic. `ai/issues/open/readable-slide-deck-type-scale-and-diagrams.md`
- Batch 1: redraw `ai-nutshell`, `context-window`, `memory-gap`, `blackbox-state`, `out-of-band`. `ai/issues/open/readable-slide-diagrams-batch-1-assistant-and-memory.md`
- Batch 2: redraw `project-brain`, `is-isnot`, `ai-ladder`, `root-files`, `architect-peer`. `ai/issues/open/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md`
- Batch 3: redraw `architect-solution`, `daily-loop`, `three-roots`, `two-scopes`, `compliance`. `ai/issues/open/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md`
- Batch 4: redraw `knowledge-skills`, `skills-layers`, `quality-loop`, `six-jobs`, `straight-vs-zigzag`. `ai/issues/open/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md`
- Batch 5: redraw `moe-routing`, `git-safety`, `before-after`, `team-gate`, `team-publish`. `ai/issues/open/readable-slide-diagrams-batch-5-routing-safety-and-team.md`
- Batch 6: redraw `road-trip` (move list), `first-loop`, and remove legacy gate exemption. `ai/issues/open/readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md`
