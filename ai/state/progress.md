<!-- STATE-FILE-HEADER: progress.md START -->
**State-file header. Source: `ai-policy-common.md`, section `## State File Ownership Protocol`, subsection `### Canonical State-File Headers`. Canonical; copy verbatim; do not edit.**

- **Write only:** completed work, one entry per line, newest at the bottom.
- **Never write:** transcripts, rationale, plans, commands, implementation steps, investigation notes, or git metadata. Detail goes to the daily checkpoints or Project Knowledge.
- **Brevity:** at most three short bullets per item.
- **Size:** counted in the shared state-file budget in `ai-policy-common.md`.
- **Archive:** move the oldest completed entries to the daily checkpoints when they are older than 14 days; if the shared budget is still exceeded, let it exceed and report the overage.
- **Writer:** only the project-root orchestrator writes this file; other agents report on the coordination board.
- **Repair:** if this block is missing or does not match the policy, run `repair state files`. Never rewrite it by hand.

<!-- STATE-FILE-HEADER: progress.md END -->

[2026-11-20] Implemented the v7.0.0 state-file total budget: 30,720 bytes shared, ... Diary: 2026-11-26.
[2026-11-20] Added the condense steps to the checkpoint and repair: diary copy, stub, ... Diary: 2026-11-26.
[2026-11-20] Made the load report bytes, the over-300 count, and five line pointers; ... Keys: tests/test-state-file-budget.sh. Diary: 2026-11-26.
[2026-11-20] Migrated this repo's headers and condensed two over-300 items into the ... Diary: 2026-11-26.
[2026-11-20] Squash-merged v7.0.0 to master as `beacc3e`, deleted the feature branch, ... Diary: 2026-11-26.
[2026-11-20] Post-release verification on master: release URL live, #13 closed, working ... Diary: 2026-11-26.
[2026-11-20] Filed the backup defect ticket: the Bash script walks 92,657 directories ... Diary: 2026-11-26.
[2026-11-20] Filed the shared team knowledge store ticket with the full brainstorm: ... Diary: 2026-11-26.
[2026-11-20] Hardened backup-ai.sh and backup-ai.ps1: streamed discovery, per-project ... Diary: 2026-11-26.
[2026-11-20] Extended `tests/test-backup-ai.sh` to 22 cases and the Windows verification ... Diary: 2026-11-26.
[2026-11-20] Squash-merged v7.0.1 to master as `ec0d31c`, deleted the branch, pushed, ... Diary: 2026-11-26.
[2026-11-20] Post-release verification: release URL live, tree clean, and the backup ... Diary: 2026-11-26.
[2026-11-22] Loaded context via AGENTS.md: version up to date at `ec0d31c`, state headers ... Diary: 2026-11-26.
[2026-11-22] Grilled the shared team knowledge store over three rounds: Git plus publish ... Diary: 2026-11-26.
[2026-11-22] Wrote `ai/plans/team-knowledge-store.md` (XL): Evidence, HLD, LLD with 15 ... Diary: 2026-11-26.
[2026-11-22] Peer review: review-75 CHANGES REQUESTED (6 Majors, 5 Minors), all fixed; ... Diary: 2026-11-26.
[2026-11-22] Filed `ai/issues/open/team-skills-scope.md` (P3, L), blocked by the team ... Diary: 2026-11-26.
[2026-11-22] Reviewed the slide deck, README, workflow guide, and comparison doc for the ... Diary: 2026-11-26.
[2026-11-22] Found the deck stale: 495 lines, `ls -R` discovery, the old contact email, ... Diary: 2026-11-26.
[2026-11-22] Filed `slide-deck-refresh.md` (P2, L), `readme-restructure.md` (P2, L), and ... Keys: docs-guide-audit.md. Diary: 2026-11-26.
[2026-11-22] Implemented the optional team knowledge store on ... Diary: 2026-11-26.
[2026-11-22] Peer review: review-77 CHANGES REQUESTED (2 Majors, 3 Minors), all fixed; ... Diary: 2026-11-26.
[2026-11-22] Renamed the publish triggers to `update team knowledge`, `publish team` ... Diary: 2026-11-26.
[2026-11-22] Validation: suite 28/28, protocol 8/8, authoring PASSED, markdownlint 0, ... Diary: 2026-11-26.
[2026-11-22] Closed the team knowledge ticket with the plan attached; removed the plan ... Keys: v7.1.0. Diary: 2026-11-26.
[2026-11-22] Post-release verification: v7.1.0 is live at the GitHub Release; the release ... Diary: 2026-11-26.
[2026-11-22] Grilled the team skills scope over two rounds: read-only third root at ... Diary: 2026-11-26.
[2026-11-22] Team skills decisions: same auto-match, one combined 16 KB bound, removal ... Keys: v7.2.0. Diary: 2026-11-26.
[2026-11-22] Wrote the team skills plan at `ai/plans/team-skills-scope.md`; review-80 ... Diary: 2026-11-26.
[2026-11-22] Implemented the team skills plan: common Skills clause, team policy pointer, ... Keys: v7.2.0. Diary: 2026-11-26.
[2026-11-22] Review-81 APPROVED; suite 28/28, protocol 8/8, authoring PASSED, 53 ... Diary: 2026-11-26.
[2026-11-22] Closed the team skills ticket with the plan attached; removed the plan file; ... Diary: 2026-11-26.
[2026-11-22] Created `/tmp/wbitt-team` as a test team repo with the Wayfinder skill at ... Keys: skills/wayfinder/SKILL.md. Diary: 2026-11-26.
[2026-11-22] Pointed the local `Team AI Knowledge Directory` and `Team AI Knowledge` ... Diary: 2026-11-26.
[2026-11-22] Removed the `/tmp/wbitt-team` test pointer from the local customization ... Diary: 2026-11-26.
[2026-11-22] Released v7.2.0 and published the GitHub Release: the optional team skills ... Diary: 2026-11-26.
[2026-11-22] Implemented the README restructure: the 163-line landing page, the guide ... Diary: 2026-11-26.
[2026-11-22] Review-83 APPROVED; suite 29/29, protocol 8/8, authoring PASSED, ... Diary: 2026-11-26.
[2026-11-22] Closed the README ticket with the plan attached; removed the plan file; the ... Diary: 2026-11-26.
[2026-11-22] Merged the README restructure to master, deleted the branch, and pushed; no ... Diary: 2026-11-26.
[2026-11-22] Post-merge verification: master matches origin; the README ticket is closed; ... Diary: 2026-11-26.
[2026-11-22] Review-85 APPROVED; suite 30/30, protocol 8/8, authoring PASSED, ... Diary: 2026-11-26.
[2026-11-22] Closed the docs audit ticket with the plan attached; removed the plan file; ... Diary: 2026-11-26.
[2026-11-22] Merged the docs audit and the README origin to master, deleted the branch, ... Diary: 2026-11-26.
[2026-11-22] Slide deck requirements: Architect narrative, full coverage, team split, ... Diary: 2026-11-26.
[2026-11-22] Opened the slide deck branch, moved the ticket to in-progress, and wrote the ... Diary: 2026-11-26.
[2026-11-22] Plan reviews 86-89 APPROVED; fixed the axe crop, small type, "every session" ... Diary: 2026-11-26.
[2026-11-22] Delivered the 28-slide deck and assets: axe photo, 7 diagrams, reveal.js ... Diary: 2026-11-26.
[2026-11-22] Expanded the deck to 37 main slides plus a 15-slide catalog; added the AI ... Diary: 2026-11-26.
[2026-11-22] Peer reviews 90-93: 90 CHANGES REQUESTED, 91-93 APPROVED; fixed the team, ... Diary: 2026-11-26.
[2026-11-22] Final deck validation: suite 31/31, protocol 8/8, markdownlint 0, shellcheck ... Diary: 2026-11-26.
[2026-11-22] Wrote the project knowledge lesson on the slide deck visual system; the ... Diary: 2026-11-26.
[2026-11-23] Closed the slide deck ticket on the Markdown scope: 52 slides, review-93 ... Diary: 2026-11-26.
[2026-11-23] Delivered the slide deck refresh: the 52-slide Markdown deck, 25 SVGs, ... Diary: 2026-11-26.
[2026-11-23] Filed three follow-up tickets: presentation policy, sync-script --init ... Diary: 2026-11-26.
[2026-11-24] Delivered the post-compaction manual fix across the procedure, always-on rule, guide, slides, setup, comparison, README, and knowledge note. Full text in the 2026-11-25 diary.
[2026-11-24] Closed the ticket with the plan attached; review-94 CHANGES REQUESTED, review-95 APPROVED; suite 31/31, validator 8/8, markdownlint 0, shellcheck 0.
[2026-11-24] Released v7.2.1 and published the GitHub Release; the announcement and README banner are live.
[2026-11-24] Restored the empty ai/pending directory; release-practices stays at prepared because post-merge commits are forbidden. Diary: 2026-11-26.
[2026-11-24] Delivered notes and slides for one-shot guidance and the core concepts. Full text in the 2026-11-25 diary.
[2026-11-24] Closed the seven Documentation tickets with the plan attached; review-96 CHANGES REQUESTED, review-97 APPROVED; suite 31/31, validator 8/8, markdownlint 0, shellcheck 0.
[2026-11-24] The two Feature tickets, idea intake and the Kanban skill, remain open; no release.
[2026-11-24] Delivered the read-only Kanban example skill at `ai/skills/kanban-board/`; the guide Section 24 and the deck appendix document it.
[2026-11-24] Closed the Kanban ticket with the plan attached; review-98 CHANGES REQUESTED, review-99 APPROVED; suite 31/31, validator 8/8, markdownlint 0, shellcheck 0.
[2026-11-24] Delivered the read-only Kanban skill; the package is live as 1 global skill; no release.
[2026-11-24] Filed the implementation-request and close-sequence wording issue with the observed extra-approval evidence and the proposed two-step wording.
[2026-11-24] Delivered the idea intake: IssueType: Idea, one file an idea trigger, one policy bullet, and the dated Won't fix close.
[2026-11-24] Delivered the two-step close-sequence wording and the docs-describe principle across the guide, README, deck, and common policy; two ADRs.
[2026-11-24] Closed both tickets; review-103 CHANGES REQUESTED, fixes applied; suite 31/31, validator 8/8; the trigger count is 54; v7.3.0 is prepared.
[2026-11-24] Released v7.3.0 and published the GitHub Release; the idea intake and the two-step wording are live.
[2026-11-24] Planned the token slide; reviews 105-107; implemented the slide, the MoE SVG, the JIT slide, and the HTML deck; reviews 108-109; the visual and v7.3.1 approvals are pending.
[2026-11-24] Built docs/slides/simple-ai-workflow-slides.html; updated the renderer, test, README, visual system, plan; JIT slide 32, 1.9rem type, 84/92vh. Full text in the 2026-11-25 diary.
[2026-11-24] Restored the customization-tracking fix from the stash; it is tracked and uncommitted on the token branch.
[2026-11-24] Split the customization-tracking fix into its own change and committed it separately; it awaits review and merge.
[2026-11-24] Closed the token slide ticket as superseded by the full slide deck review; the token work is held; the review ticket and plan are in review. Full text in the 2026-11-25 diary.
[2026-11-24] The full slide deck review plan is APPROVED (review-112); awaiting the implementation approval.
[2026-11-24] Checkpoint before the full deck review implementation; the plan is approved and the state is current.
[2026-11-24] Implemented the full deck review: 59-slide visual pass, 59-note and guide voice rewrite, 24-unit labels, catalog colon, SVG fixes, tests. Full text in the 2026-11-25 diary.
[2026-11-24] Applied the user's 2.4rem choice: 2.4rem story, 1.9rem appendix, 84vh titled and 98vh image-only diagrams; the audit leaves slides 15, 27, and 34 to trim.
[2026-11-24] Updated the visual system and test sizes; the slide fixture failed on four trimmed phrases; filed the slide-deck review speed issue. Full text in the 2026-11-25 diary.
[2026-11-24] Trimmed slides 15, 27, and 34; updated four fixture phrases; rebuilt the HTML; audit 0; suite 31/31. Diary: 2026-11-26.
[2026-11-24] Processed deck notes 93+: six-level ladder with level 2 editor chat, root customer-joe, model card centered; suite 31/31. Full text in the 2026-11-25 diary.
[2026-11-24] Revised the ladder to six levels with level 2 marked and levels 3-5 unlabelled (multiple assistants, MCPs, agentic/swarm); rebuilt; audit 0 overflow; suite 31/31.
[2026-11-24] Refined the daily-loop and quality-loop arrows: 3px strokes, 5-unit markers, edge-connected endpoints, smooth curves; rebuilt; audit 0; suite 31/31.
[2026-11-24] review-115 APPROVED (0 Critical/Major/Minor); re-rendered 59 PNGs; suite 31/31; validator 8/8; audit 0. Diary: 2026-11-26.
[2026-11-24] Prepared v7.3.1; closed the deck review ticket with the plan attached. Diary: 2026-11-26.
[2026-11-24] Delivered v7.3.1: squash-merged, deleted the review and token branches, pushed, tagged, and published the GitHub Release; validator 8/8. Full text in the 2026-11-25 diary.
[2026-11-24] Removed the Report anomalies and Proactive Peer Review rules from the customization at the user's request; 16616ee and 306c3eb; validator 8/8.
[2026-11-24] Loaded context; the workflow clone is up to date; the state headers, the 28,076-byte budget, and the 54-trigger index are healthy.
[2026-11-24] Recommended the presentation split and recorded the visual/build decisions. Diary: 2026-11-25.
[2026-11-24] Attached the config plan to its closed ticket and deleted the loose plan. Diary: 2026-11-25.
[2026-11-24] Filed the team-knowledge directory and repository naming ticket (P3/M) with the rename scope, the live file list, and the migration questions.
[2026-11-24] Grilled the team-named repository decisions. Full text in the 2026-11-25 diary.
[2026-11-24] Fixed the external team fixture lesson with the team frontmatter and body; uncommitted there; the skills root was left empty.
[2026-11-25] Renamed the team store to team-knowledge/ across policy, publish, boot, docs, deck, fixture, validator, and ADR; split the naming check. Full text in the 2026-11-25 diary.
[2026-11-25] Committed the parked backlog and five follow-up tickets; v7.4.0, v7.3.0, and v7.2.1 marked published; suite 31/31, validator 8/8. Full text in the 2026-11-25 diary.
[2026-11-25] Delivered the backlog and release-status correction; the post-merge validator is 8/8; 13 open, 0 in-progress; no release.
[2026-11-25] Repaired release-practices (15,650 to 2,948) and both stores: project 15, global 29 to 27; review-134/135 APPROVED; suite 31/31. Full text in the 2026-11-25 diary.
[2026-11-25] Dropped team-repository-naming-convention.md as Won't fix; a team chooses the repository name and host; the in-repo team-knowledge/ and skills/ layout stays; open issues 13 to 12.
[2026-11-25] Broadened global-to-workflow-policy-terminology.md (owner-prefix scopes, ai/knowledge, no-symlink sync/init); updated the scaffolding and presets tickets. Diary: 2026-11-25.
[2026-11-25] Closed plan-review-loop-budget.md as Won't fix; opened plan-quality-rules.md with the all-findings gate; no implementation.
[2026-11-25] Examined the repo and filled plan-quality-rules.md with the uniform review gate (B); added the codebase skeleton map; recorded the handoff proposal; no implementation.
[2026-11-25] Plan-quality-rules review 143 APPROVED; follow-up rules stayed separate. Diary: 2026-11-25.
[2026-11-25] Recorded the review-sequencing lesson: bind the verdict to the artifact hash, approve only with no open findings, and run one delta verification after fixes.
[2026-11-25] Committed the planning records and bound the plan approval with review-144; moved plan-quality-rules.md to in-progress.
[2026-11-25] Implemented the uniform review gate; review 145 APPROVED; v7.5.0 pending. Diary: 2026-11-25.
[2026-11-25] Released v7.5.0 and published the public GitHub Release; the uniform review gate is live.
[2026-11-25] Implemented the plan-quality follow-up in v7.6.0. Full text in the 2026-11-25 diary.
[2026-11-25] Released v7.6.0 and published the public GitHub Release; the plan-quality follow-up rules are live.
[2026-11-25] Recorded the future same-root multi-assistant read/write scenario and the worktree limitation in the scope-normalization ticket; no parallel assistants or worktrees exist.
[2026-11-25] Implemented the checkpoint Current position block; review-149 APPROVED; suite 31/31, validator 8/8, index 25/16/54; v7.6.1 pending.
[2026-11-25] Released v7.6.1 and published the public GitHub Release; the checkpoint Current position block is live.
[2026-11-25] Moved the review-sequencing rules into the code-review policy and the ADR store; review-151 APPROVED; suite 31/31; v7.6.2 pending.
[2026-11-25] Released v7.6.2 and published the public GitHub Release; the review-sequencing policy/ADR home is live.
[2026-11-25] Created the retire-protocol-verification-toolchain issue and recorded the later knowledge-store audit request.
[2026-11-25] Created the checkpoint-next-steps issue; confirmed the rename decisions: v7.7.0, no alias, keep ai/shared/, user-owned backup, role switch in presets; the rename ticket is plan-ready.
[2026-11-25] Planned the scope normalization; reviews 152-156 APPROVED; plan ready at ai/plans/scope-normalization-and-knowledge-layout.md; v7.7.0; no branch or commit.
[2026-11-25] Implemented v7.7.0 scope normalization; review-157 APPROVED; suite 33/33, validator 8/8, markdownlint 0, shellcheck 0. Full text in the 2026-11-26 diary.
[2026-11-25] Released v7.7.0; review-157 delta verified; validator 8/8, suite 33/33, markdownlint 0, shellcheck 0; PowerShell unrun. Full text in the 2026-11-26 diary.
[2026-11-26] Implemented the checkpoint report split; review-159/160 APPROVED. Full text in the 2026-11-26 diary.
[2026-11-26] Merged the checkpoint report fix; post-merge validator 8/8 and fixtures pass; no release.
[2026-11-26] Replaced the bracketed queue with a plain full Next steps list; reviews 161/162 APPROVED; no release.
[2026-11-26] Merged the plain list; validator 8/8.
[2026-11-26] Retired the verification runbook and verdict-hash rules; reviews 163/164 APPROVED; v7.7.1 released. Full text in the 2026-11-26 diary.
[2026-11-26] Created the slide authoring pipeline ticket; added D2, mmdc, and Chrome paths plus the Puppeteer config to the user settings; D2 and mmdc smoke tests pass; no plan yet.
[2026-11-26] Added the presentation policy and D2/Mermaid pipeline; v7.8.0 prepared. Diary: 2026-11-26.
[2026-11-26] Released v7.8.0 (public URL verified, post-merge validator 8/8); dropped the live Google Slides deck update and physical Gate 2 from the queue at the user's request.
[2026-11-26] Retired the user-space review-verdict-binding lesson; user store 28 to 27; the other 27 unchanged; manifest and backup recorded; reviews 167/168 APPROVED.
[2026-11-26] Fixed the checkpoint transaction log: removed the stale [NEXT-STEPS] line; the plain Next steps is the only queue; reviews 169/170 APPROVED; v7.8.1 prepared.
[2026-11-26] Scoped eight customization presets and three traits. Full text in the 2026-11-26 diary.
[2026-11-26] Delivered the customization presets v7.8.2 (eight roles, three traits, five ADRs); validator 8/8, suite 34/34; reviews 175/176. Diary: 2026-11-26.
[2026-11-26] Released v7.8.2 (public URL 200); post-merge validator 8/8; no post-release code changes.
[2026-11-26] Sync-init plan approved at review 181; coordination reconciliation remained. Diary: 2026-11-26.
[2026-11-26] Implemented sync --init --role (v7.9.0): Bash/PowerShell modes, preset whitelist, Default Shell removal, setup docs, 35-script suite, review-183 APPROVED.
[2026-11-26] Reconciled the sync-init planning handoff: added the coordination board entry, recorded the completion in state, and deleted the handoff.
[2026-11-26] Checkpoint after v7.9.0: state current; the handoff is reconciled; validator 8/8; the queue starts with the User AI Directory migration.
[2026-11-26] Filed sync-list-presets-live-directory.md; accepted the live-directory design and the docs/directory consistency test; supersedes ADR-002.
[2026-11-26] Implemented live --list-presets (v7.10.0): live directory role source, no fixed list, consistency test, docs, 35-script suite, review-190 APPROVED.
[2026-11-26] Released v7.10.0 (public URL 200); live role list shipped; post-merge validator 8/8; no post-release code changes.
[2026-11-26] Loaded context per AGENTS.md: clone up to date; headers healthy; index 42 modules, 59 triggers; 6 open issues; state over the advisory budget.
[2026-11-26] Grilled the young learner ticket and locked the design: distribution policy plus lesson skill, dialect-first, Python-target transpiler, explicit types, Linux-first; plan next.
[2026-11-26] Planned and reviewed the legacy alias retirement: reviews 191/192 APPROVED; v7.11.0 MINOR.
[2026-11-26] Implemented and reviewed the alias retirement: index 55/0/0, suite 35/35, validators and lint clean; reviews 193/194 APPROVED; v7.11.0 prepared.
[2026-11-26] Released v7.11.0 (public URL 200); the alias retirement merged to master; post-merge validator 8/8 and index 55/0/0; no post-release code changes.
[2026-11-26] Planned and reviewed the F2 to F5 docs batch: reviews 195/196 APPROVED; no release.
[2026-11-26] Implemented the F2 to F5 docs batch: workflow token, map refresh, bash usage lines, README index, docs-only release rule; suite 35/35; review 197 APPROVED; no release.
[2026-11-26] Repaired the state files: 83 progress entries condensed into the 2026-11-26 diary; the shared budget is clear.
[2026-11-26] Planned and reviewed the ADR index: reviews 198/199 APPROVED; PATCH v7.11.1.
[2026-11-26] Implemented the ADR index and the docs-audit gate; suite 35/35; review 200 APPROVED; v7.11.1 prepared.
[2026-11-26] Released v7.11.1 (public URL 200); the ADR index merged to master; post-merge validator 8/8 and index 55/0/0; no post-release code changes.
[2026-11-26] Removed the volatile counts from the skeleton map; the map is navigation and the live tree is the count source.
[2026-11-26] Planned and reviewed the grilling sharpening: review 201 APPROVED; MINOR v7.12.0.
[2026-11-26] Implemented the grilling sharpening; review 202 APPROVED; v7.12.0 prepared.
[2026-11-26] Released v7.12.0 (public URL 200); the grilling sharpening merged to master; post-merge validator 8/8 and index 55/0/0; no post-release code changes.
[2026-11-26] Planned and reviewed the plan-review ADR check: reviews 203/204 APPROVED; PATCH v7.12.1.
[2026-11-26] Implemented the plan-review ADR check; suite 35/35; review 205 APPROVED; v7.12.1 prepared.
[2026-11-26] Released v7.12.1 (public URL 200); post-merge validator 8/8 and index 55/0/0; no post-release code changes.
[2026-11-26] Delivered the Azure exercise pack (six labs, two Bicep templates, 36th fixture); reviews 210/211; suite 36/36. Diary: 2026-11-26.
[2026-11-26] Merged the Azure companion-architect exercise pack to master; the post-merge validator is 8/8 and the tree is clean; no release.
[2026-11-26] Audited and repaired project knowledge (findings 1-3; review-212 APPROVED); deleted the stray migration backup. Diary: 2026-11-26.
[2026-11-26] Closed the always-on consolidation ticket as superseded by the 2026-08-31 ADRs and filed `non-negotiables-index-enforcement.md`. Diary: 2026-11-26.
[2026-11-26] Prepared v7.12.2 after enforcing the Non-Negotiables index. Diary: 2026-11-26.
[2026-11-27] Released v7.12.2; post-merge validator 8/8 and suite 36/36. Diary: 2026-11-27.
[2026-11-27] Evaluated protected spec paths: layout exists, mechanical gates remain. Diary: 2026-11-27.
[2026-11-30] Added the repair token-cost note (run outside focus time, use a lower-cost model) to the workflow guide, setup, and README; docs-only, no release. Diary: 2026-11-30.
[2026-12-01] Kept one workflow edition and identified the progress window as the boot-cost lever; no file changes. Diary: 2026-12-01.
[2026-12-02] Loaded context via AGENTS.md; pulled GitHub #14 (the `sync-agents-md.ps1` parse defect) and judged it workable, with a second hidden defect in `Get-KeyValue`. Diary: 2026-12-02.
[2026-12-02] Paused the #14 plan after reviews 215-219 left two Majors; no implementation. Diary: 2026-12-02.
[2026-12-02] Superseded the #14 plan: run real `win11` evidence first, using WinRM because OpenSSH Server is unavailable. Diary: 2026-12-02.
[2026-12-02] Added the `win11` WinRM verification rule to `ai-customization.md`; validation passed. Diary: 2026-12-02.
[2026-12-03] Authenticated WinRM and verified the manual Git Bash install. Diary: 2026-12-03.
[2026-12-03] Ran the #14 VM baseline over WinRM, re-planned it from live evidence, and obtained APPROVED after four review rounds. Diary: 2026-12-03.
[2026-12-03] Implemented and verified the #14 PowerShell sync fix on `win11`; all VM checks and the Fedora 36-script suite passed. Diary: 2026-12-03.
[2026-12-03] Released v7.12.3 and registered the `win11`/WinRM/PowerShell/Git Bash capabilities in User Settings and Project Knowledge without persisting credentials. Diary: 2026-12-03.
[2026-12-04] Cleaned `user-settings.md` and `ai-customization.md`, separated local/cross-project lessons to User Knowledge, ran `repair knowledge files` (`both`), and ran `repair state files`. Diary: 2026-12-04.
[2026-12-04] Cleared obsolete artifacts from `ai/artifacts/`, confirmed 0 design docs in `ai/knowledge/`, ran `update design docs` (no deltas; protocol docs deferred), and published the docs/store repairs. Diary: 2026-12-04.
[2026-12-04] Fixed Git Bash symlink fixtures in `tests/test-sync-init.sh` and prepared v7.12.4; verified on Linux and win11; review-222 APPROVED. Diary: 2026-12-04.
[2026-12-04] Released v7.12.4 and published the GitHub Release; the Git Bash symlink fixture fix is live. Diary: 2026-12-04.
[2026-12-04] Fixed PowerShell path-probe.ps1 exit status and PS 5.1 timeout and prepared v7.12.5; verified on win11 and Linux; review-225 APPROVED. Diary: 2026-12-04.
[2026-12-04] Released v7.12.5 and published the GitHub Release; the PowerShell path-probe fix is live. Diary: 2026-12-04.
[2026-12-04] Fixed team-store backup overwrites in both sync scripts and prepared v7.12.6; verified on Linux and win11; review-228 APPROVED. Diary: 2026-12-04.
