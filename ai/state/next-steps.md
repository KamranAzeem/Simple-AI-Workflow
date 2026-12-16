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
- Decide the progress file window: shorten it below 14 days or let the budget trigger trimming again; the boot cost is the reason. Measure boot tokens first.
- Resolve the slim-edition request using `ai/knowledge/boot-baseline-token-cost-levers.md`.
- Evaluate replacing `Start-Job` in `Test-BoundedPath` inside `support-files/sync-agents-md.ps1` (raised during v7.12.5; out of path-probe scope).
- Decide whether to close or narrow `validator-checks-for-banned-modals-and-tables.md` (largely superseded by `test-common-prose-shape.sh`). `ai/issues/open/validator-checks-for-banned-modals-and-tables.md`
- Review checkpoint-artifact checker on 2027-01-10: count Diary catches vs waivers; keep, expand, or retire with user approval (no expansion if zero catches).
- Plan `remove-ai-pending-and-ai-secrets-directories.md`. `ai/issues/open/remove-ai-pending-and-ai-secrets-directories.md`
- Revisit or implement `multitool-vs-two-tools-slide.md` once user supplies personal tool photos (grilling decisions recorded). `ai/issues/open/multitool-vs-two-tools-slide.md`
- Review and consider retiring `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md` (user noted it may be stale).
- Plan `knowledge-file-header-says-what-to-write-and-what-not-to-write.md`. `ai/issues/open/knowledge-file-header-says-what-to-write-and-what-not-to-write.md`
- Fix the repair line on the slide deck that says compliant files are skipped, when the deck is next rebuilt (it is wrong at 50 or more files).
- Consider dropping volatile counts from the codebase map shape in `ai/policies/ai-policy-codebase-examination.md`; the counts went stale in four days.
- Measure findings per review report and rounds to approval after v7.27.0, and compare them with the recorded before numbers. `ai/issues/closed/narrow-the-review-gate-and-scope-plan-review.md`
- Ask the user to delete the downvoted Copilot Memory entry in the Copilot Memory settings (only the user can).
- Ask the user to confirm the v7.25.0 announcement and Release wording on the map, which differs from the approved draft.
- Not covered by the baseline change: a branch deleted before its merge loses the `ai/` records it carries, and a trunk pull can conflict with dirty `ai/` files; decide only if either happens.
- Parked by the user (ignore for now): decide whether the prose anchors in `support-files/validate-protocol.sh` (for example "six or fewer hyphen-separated segments") stay; they are validator checks, outside the test cleanup.
- Plan `trim-the-protocol-decision-store-to-its-size-target.md` (74 KB against a 50 KB target). `ai/issues/open/trim-the-protocol-decision-store-to-its-size-target.md`
- Remove the duplicate `AGENTS.md` and `ai-customization.md` bullets at the top of the directory list in `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` (two-line edit).
- When planning `knowledge-file-header-says-what-to-write-and-what-not-to-write.md`, first ask whether a weaker-model failure has been shown; the sibling weaker-model ticket closed for lack of one. `ai/issues/open/knowledge-file-header-says-what-to-write-and-what-not-to-write.md`
- Before the next `win11` run, ask the user whether "use the Z: drive" means the share source for the pull or the clone location; the VM knowledge file keeps the clone on `C:`.
- Not covered by the helper rule, for the user to decide: a user who runs a maintainer tool on macOS (`index-protocol.sh` needs Bash 4); decide only if someone hits it.
- Check whether `ai/policies/ai-policy-presentation.md` should name this repository's slide scripts (`build-slide-diagrams.sh` and `audit-slides.sh`) and `docs/slides/` paths, which an end user does not have.
- The Bash 3.2 run did not exercise the user-store and team-store branches of `sync-agents-md.sh`; add them only if a failure shows up.
- Decide whether the knowledge lookup caps or ranks matches when many filenames share a project prefix (34 files, 279 KB in a friend's store), and whether repair pass memory reads only the newest manifests.
- Decide whether a review report name takes its time from the system clock; a friend's reports carry invented times.
- Decide whether to check for AI co-author trailers; 21 commits in a friend's repos carry one despite the common policy rule.
- Ask the friend for his clone release (`git describe --tags`), the first usage entry of one helper transcript, and the credit-purchase time; if helpers load the full context, decide a bounded-task helper rule.
- Decide whether the boot step that measures state-file sizes with `wc -c` on POSIX (`ai/procedures/load-context.md`) needs shell-neutral wording for end users on other systems; outside the full-read ticket.
- Ask whether to run `codebase refresh`: the map reports changed since 2026-12-14.
- Rebuild the HTML slide deck when you next ask for it; after the full-read change it still says "full files", and after v7.31.1 it still has the old board line (an accepted lag).
- Plan the slide update when the owner asks for slide edits. `ai/issues/open/update-the-slide-deck-with-the-features-delivered-from-v7-12-to-v7-31-1.md`
- Decide whether `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` needs the new board shape; it only names the board file and the handoff surface, so `codebase refresh` is optional.
