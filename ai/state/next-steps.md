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
- Review checkpoint-artifact checker on 2027-01-10: count Diary catches vs waivers; keep, expand, or retire with user approval (no expansion if zero catches).
- Plan `cross-platform-helper-scripts-macos-and-powershell-parity.md`. `ai/issues/open/cross-platform-helper-scripts-macos-and-powershell-parity.md`
- Plan `remove-ai-pending-and-ai-secrets-directories.md`. `ai/issues/open/remove-ai-pending-and-ai-secrets-directories.md`
- Revisit or implement `multitool-vs-two-tools-slide.md` once user supplies personal tool photos (grilling decisions recorded). `ai/issues/open/multitool-vs-two-tools-slide.md`
- Review and consider retiring `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md` (user noted it may be stale).
- Get the friend's state-file, diary, review-report, and usage numbers to confirm the token cause. `ai/issues/open/investigate-token-usage-increase-over-recent-releases.md`
- Plan `knowledge-file-header-says-what-to-write-and-what-not-to-write.md`. `ai/issues/open/knowledge-file-header-says-what-to-write-and-what-not-to-write.md`
- Plan `plans-detailed-enough-for-a-weaker-model-to-implement.md`. `ai/issues/open/plans-detailed-enough-for-a-weaker-model-to-implement.md`
- Plan `retire-the-powershell-checkpoint-checker.md`. `ai/issues/open/retire-the-powershell-checkpoint-checker.md`
- Fix the repair line on the slide deck that says compliant files are skipped, when the deck is next rebuilt (it is wrong at 50 or more files).
- Plan `build-slides-html-only-on-user-request.md` (small: one policy line, one test check, one knowledge line). `ai/issues/open/build-slides-html-only-on-user-request.md`
- Discuss and plan `review-all-tests-for-fixed-phrases-and-keep-them-structural.md`; the user also wants no shell-script tests where possible (repo only). `ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md`
- Consider dropping volatile counts from the codebase map shape in `ai/policies/ai-policy-codebase-examination.md`; the counts went stale in four days.
- When planning `plans-detailed-enough-for-a-weaker-model-to-implement.md`, drop its docs-only-plan lines, because a docs-only change now has no plan. `ai/issues/open/plans-detailed-enough-for-a-weaker-model-to-implement.md`
- Measure findings per review report and rounds to approval after v7.27.0, and compare them with the recorded before numbers. `ai/issues/closed/narrow-the-review-gate-and-scope-plan-review.md`
- Ask the user to delete the downvoted Copilot Memory entry in the Copilot Memory settings (only the user can).
- Ask the user to confirm the v7.25.0 announcement and Release wording on the map, which differs from the approved draft.
- Implement the approved plan `ai/plans/drop-the-baseline-chore-commit-and-carry-dirty-ai-paths.md` for v7.29.0, with one last baseline commit. `ai/issues/open/drop-the-baseline-chore-commit-and-carry-dirty-ai-paths.md`
- Not covered by the baseline change: a branch deleted before its merge loses the `ai/` records it carries, and a trunk pull can conflict with dirty `ai/` files; decide only if either happens.
