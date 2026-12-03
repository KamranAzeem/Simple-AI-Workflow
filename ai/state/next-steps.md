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
- Plan a full knowledge repair to merge the 12 under-3KB lessons.
- Decide next step for protected-spec-paths ticket: reconcile design conflicts, re-scope, or grill. `ai/issues/open/protected-specification-paths-and-spec-change-approval.md`
- Reduce the time and token cost of `repair state files` and `repair knowledge files`; users report an hour-plus run and heavy quota use. File a ticket first.
- Decide the progress file window: shorten it below 14 days or let the budget trigger trimming again; the boot cost is the reason. Measure boot tokens first.
- Resolve the slim-edition request using `ai/knowledge/boot-baseline-token-cost-levers.md`.
- Post the approved #14 plan to GitHub issue 14 after the outbound scrub, once the plan is APPROVED.
- Get a `pwsh` 7 run of `tests/verify-powershell-scripts.ps1` on `win11`; it is the #14 close gate.
- Verify Windows PowerShell 5.1 against the sync script on `win11`; the reporter did not test it.
- Plan the team-store backup overwrite fix for both sync scripts. `ai/issues/open/sync-scripts-team-store-backups-overwrite-each-other.md`
- Move or commit `ai/notes/notes.md` before the #14 baseline commit; it is outside the baseline path list.
- Commit the approved #14 planning baseline with the exact path list, then implement the VM-first plan. `ai/plans/sync-agents-md-ps1-parse-error-under-powershell-7.md`
