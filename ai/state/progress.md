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
[2026-12-04] Released v7.12.6 and published the GitHub Release; all three Windows/Git Bash follow-up defects are live. Diary: 2026-12-04.
[2026-12-04] Evaluated all 5 open issues read-only: validator-modals largely superseded; protocol-TDD partially shipped; 3 remain unstarted/blocked. Diary: 2026-12-04.
[2026-12-06] Loaded context via AGENTS.md, processed `ai/notes/notes.md`, filed `ai/issues/open/readme-and-slide-deck-pain-solution-restructure.md`, and cleared `notes.md`. Diary: 2026-12-06.
[2026-12-06] Retired `tests/test-slides.sh` on a maintenance branch, moved four mechanical slide checks into `tests/test-docs-audit.sh`, updated deck/docs/visual-system, and squash-merged. Diary: 2026-12-06.
[2026-12-06] Grilled `ai/issues/open/readme-and-slide-deck-pain-solution-restructure.md` across five rounds and locked the README, slide-deck, test, and docs-only merge decisions. Diary: 2026-12-06.
[2026-12-07] Restructured README and slide deck around Pain, Solution, and How-to-Use, moved `v7.7.0` table to child docs, slimmed doc tests, and closed ticket (`review-233` `APPROVED`). Diary: 2026-12-07.
[2026-12-07] Verified post-merge README and slide-deck restructure on trunk: protocol validator 8/8, 75-slide audit 0 overflow, and 35-script suite passed. Diary: 2026-12-07.
[2026-12-07] Added backup pain and solution slides (77 slides, 0 overflow), filed `ai/issues/open/restore-ai-backup-procedure.md`, and verified post-merge on trunk (`review-234` `APPROVED`). Diary: 2026-12-07.
[2026-12-07] Implemented `PROCEDURE RESTORE-AI`, rewrote `README.md` in user voice, added `tests/test-restore-ai.sh` and ADR, verified on Linux and `win11`, prepared `v7.13.0`, and closed ticket (`review-238` `APPROVED`). Diary: 2026-12-07.
[2026-12-07] Shipped `v7.13.0` on trunk, published the GitHub Release, and recorded the `win11` keep-running, ARP lookup, and WinRM chunked-upload lesson in User Knowledge. Diary: 2026-12-07.
[2026-12-08] Processed `ai/notes/notes.md`, filed `pr-triage-procedure-and-policy.md` and `issue-triage-procedure.md`, cleared `notes.md`, and grilled all triage decisions. Diary: 2026-12-08.
[2026-12-08] Evaluated peer review, issue management, and codebase examination for non-ceremonial gaps (pipeline/blast-radius/testing, dedup/deps/tracker CLI, map refresh/CI entrypoints). Diary: 2026-12-08.
[2026-12-08] Implemented `ai-policy-triage.md` and `PROCEDURE TRIAGE-PRS` (`v7.14.0` prepared), updated validator/tests/docs/slides/ADR, and closed `pr-triage-procedure-and-policy.md` (`review-03` `APPROVED`). Diary: 2026-12-08.
[2026-12-08] Shipped `v7.14.0` on trunk (`adc1cea`), published the GitHub Release, and verified `8/8` validator and `37/37` tests. Diary: 2026-12-08.
[2026-12-08] Implemented `PROCEDURE TRIAGE-ISSUES` (`v7.15.0` prepared), updated validator/tests/docs/slides/ADR, and closed `issue-triage-procedure.md` (`review-05` `APPROVED`). Diary: 2026-12-08.
[2026-12-08] Shipped `v7.15.0` on trunk (`351e14b`), published the GitHub Release, and verified `8/8` validator and `38/38` tests. Diary: 2026-12-08.
[2026-12-08] Processed `notes.md` into 6 open issues, delivered dedicated PR/issue triage sections in README, guide, and 80-slide deck, and closed `triage-features-docs-and-slides.md` (`review-07` `APPROVED`). Diary: 2026-12-08.
[2026-12-08] Removed wave-surfer lines from Slide 1, added `About me` Slide 2 with `docs/slides/assets/kamran-azeem.jpg` and `.about-slide` CSS, rebuilt HTML (`81` slides, `0` overflow), and approved (`review-08` `APPROVED`). Diary: 2026-12-08.
[2026-12-08] Verified Slide 1 cleanup and `About me` Slide 2 post-merge on trunk (`6c08165`): validator `8/8`, `81` slides `0` overflow, suite `38/38`. Diary: 2026-12-08.
[2026-12-08] Ran post-compaction recovery, filed `reduce-repair-state-and-knowledge-time-and-token-cost.md`, and drafted/approved plan for `peer-review-pipeline-blast-radius-and-testing-gaps.md` (`review-10` `APPROVED`). Diary: 2026-12-08.
[2026-12-08] Shipped `v7.16.0` on trunk, published the GitHub Release, verified `8/8` validator, `81/0` slides, and `39/39` tests, and reviewed the `v7.16.0` grilling choices with the user. Diary: 2026-12-08.
[2026-12-08] Shipped `v7.16.1` on trunk, published the GitHub Release, verified `8/8` validator, `39/39` tests, and clean tree, and summarized the 12 issues filed over 2026-12-06 to 2026-12-08. Diary: 2026-12-08.
[2026-12-08] Shipped `v7.17.0` on trunk, published the GitHub Release, and verified post-merge `8/8` validator, `39/39` tests, and clean working tree. Diary: 2026-12-08.
[2026-12-08] Added `codebase refresh` and fixed-shape maps (`codebase-examination-map-refresh-and-ci-entrypoints.md`, `review-19`, `review-20`, `v7.18.0`, `40/40`). Diary: 2026-12-08.
[2026-12-08] Shipped `v7.18.0` on trunk, published the GitHub Release, and verified post-merge `8/8` validator, `81/0` slides, and `40/40` tests. Diary: 2026-12-08.
[2026-12-08] Filed/planned (`review-21` `APPROVED`) and implemented `codebase-maps-nested-multirepo-support.md`: `ai/knowledge/codebase-maps/` layout, knowledge exemptions, triage lookup, `v7.18.1`, and closed (`review-22` `APPROVED`). Diary: 2026-12-08.
[2026-12-08] Shipped `v7.18.1` on trunk, published the GitHub Release, and verified post-merge `8/8` validator, `81/0` slides, `40/40` tests, and clean tree. Diary: 2026-12-08.
[2026-12-08] Grilled/planned (`review-25` `APPROVED`) and implemented `define-shapes-for-unstructured-workflow-items.md`: coordination, `tickets/*.md`, `manifest.md`, `ai/notes/`/`ai/pending/`, `v7.18.2`, and closed (`review-26` `APPROVED`). Diary: 2026-12-08.
[2026-12-08] Shipped `v7.18.2` on trunk, published the GitHub Release, and verified post-merge `8/8` validator, `40/40` tests, and clean tree. Diary: 2026-12-08.
[2026-12-08] Shipped `v7.19.0` on trunk, published the GitHub Release, and verified post-merge `8/8` validator, `81/0` slides, `40/40` tests, and clean tree. Diary: 2026-12-08.
[2026-12-08] Planned (`review-31`) and implemented `retire-ceremonial-prose-assertions-in-doc-tests.md`: removed doc heading/prose pins across 8 tests, added `docs/` link check, updated validation doc (`40/40`, `review-32` `APPROVED`). Diary: 2026-12-08.
[2026-12-08] Verified doc-test cleanup on trunk (`40/40`, `8/8`), confirmed zero live-project migrations for today's releases, and ran `repair knowledge files` (`0` repairs) plus `codebase refresh` (`0` drift). Diary: 2026-12-08.
[2026-12-08] Added `ai-policy-refactoring-and-upgrading.md` (`Mode: trigger`, `refactoring-and-upgrading-policy.md`, `review-34`, `review-35`, `v7.20.0`, `41/41`). Diary: 2026-12-08.
[2026-12-08] Shipped v7.20.0 on trunk, published the GitHub Release, verified 8/8 validator and 41/41 suite, and filed `slide-deck-ordering-and-flow-improvements.md`. Diary: 2026-12-08.
[2026-12-09] Loaded context via AGENTS.md (clone up to date, index 28/19/70) and showed the 2026-12-08 issue triage report. Diary: 2026-12-09.
[2026-12-09] Drafted the four-window compaction diagram with the user, prototyped it in D2 (40-unit labels, straight arrows), and filed `readable-slide-deck-type-scale-and-diagrams.md`. Diary: 2026-12-09.
[2026-12-09] Planned `slide-deck-ordering-and-flow-improvements.md` with a fail-fast check script; reviews 01 to 04 CHANGES REQUESTED, review-05 APPROVED; no implementation. Diary: 2026-12-09.
[2026-12-09] Implementation reviews 06 to 08 requested changes (borders, legend, check strength); review-09 APPROVED; closed the ticket with the plan attached and updated the follow-up readability ticket. Diary: 2026-12-09.
[2026-12-09] Squash-merged the slide-deck change to trunk (`6d9abb1`, docs-only, no release), pushed, and reran the check script on master: 36/36, audit 80/0, clean tree. Diary: 2026-12-09.
[2026-12-09] Planned the readability foundation (`readable-slide-deck-foundation-type-scale-and-gate.md`), split the 27 diagram redraws into 6 batch tickets under the epic; plan review-15 APPROVED. Diary: 2026-12-09.
[2026-12-09] Implemented the readability foundation (`v7.21.0` prepared, 2.4rem scale, gate in `audit-slides.sh`, review-20 APPROVED); closed ticket. Diary: 2026-12-09.
[2026-12-09] Shipped v7.21.0 on trunk, published the GitHub Release, and verified 39/39 checks, 8/8 validator, and 91/0 slides. Diary: 2026-12-09.
[2026-12-10] Reconciled the issue triage report, grilled Batch 1 (no speaker notes; split `context-window` and `out-of-band`), and wrote/approved `ai/plans/readable-slide-diagrams-batch-1-assistant-and-memory.md` (`review-01` APPROVED). Diary: 2026-12-10.
[2026-12-10] Implemented Batch 1 D2 diagrams (6 sources, split slides, no-speaker-notes rule in visual system), passed `audit-slides.sh` (`93/0`), `41/41` suite, and `review-02` APPROVED, and closed ticket. Diary: 2026-12-10.
[2026-12-10] Implemented Batch 2 D2 diagrams (`project-brain`, `is-isnot`, `ai-ladder`, `root-files`, `architect-peer`), passed `audit-slides.sh` (`93/0`, `legacy-exempt 21`), `41/41` suite, and `review-04` APPROVED, and closed ticket. Diary: 2026-12-10.
[2026-12-10] Implemented Batch 3 D2 diagrams (`architect-solution`, `daily-loop`, `three-roots`, `two-scopes`, `compliance`), passed `audit-slides.sh` (`93/0`, `legacy-exempt 15`), `41/41` suite, and `review-06` APPROVED; closed ticket. Diary: 2026-12-10.
[2026-12-10] Shipped Batch 3 diagrams and `(with grilling / brainstorming)` updates (docs-only, no release); verified `93/0` slides (`legacy-exempt 15`) and `8/8` validator. Diary: 2026-12-10.
[2026-12-10] Implemented and shipped Batch 4 D2 slide diagrams (`knowledge-skills`, `skills-layers`, `quality-loop`, `six-jobs`, `straight-vs-zigzag`), docs-only; `audit-slides.sh`, `test-docs-audit.sh`, `test-team-knowledge.sh` passed; `review-08` APPROVED. Diary: 2026-12-10.
[2026-12-10] Implemented Batch 5 D2 diagrams (`moe-routing`, `git-safety`, `before-after`, `team-gate`, `team-publish`), passed `audit-slides.sh` (`93/0`, `legacy-exempt 2`), `41/41` suite, and `review-10` APPROVED; closed ticket. Diary: 2026-12-10.
[2026-12-10] Shipped Batch 5 slide diagrams (`moe-routing`, `git-safety`, `before-after`, `team-gate`, `team-publish`) docs-only; verified `93/0` slides (`legacy-exempt 2`), `8/8` validator, and `test-docs-audit.sh`. Diary: 2026-12-10.
[2026-12-10] Implemented Batch 6 D2 diagrams (`road-trip`, `first-loop`), removed legacy gate exemption, prepared `v7.21.1`, passed `41/41` suite, `8/8` validator, and `review-12` APPROVED; closed Batch 6 and epic. Diary: 2026-12-10.
[2026-12-10] Shipped v7.21.1 on trunk, published the GitHub Release, and verified post-merge audit (93/0, 0 legacy), policy authoring, validator 8/8, docs audit, and README shape. Diary: 2026-12-10.
[2026-12-10] Consolidated `protocol-decisions.md` (230 KB -> 51 KB), archived 138 entries, narrowed `ai-policy-meta.md` ADR rule, prepared `v7.21.2` (`review-15` APPROVED); closed ticket. Diary: 2026-12-10.
[2026-12-10] Shipped v7.21.2 on trunk, published the GitHub Release, and verified post-merge policy authoring, validator 8/8, docs audit, and README shape. Diary: 2026-12-10.
[2026-12-10] Grilled `protocol-procedure-tdd-spec-driven-verification.md` (nine decisions: script-only `tests/` checkers, pilots `WRITE-CHECKPOINT` and `MANAGE-ISSUES`, live replay smoke deferred) and reviewed its ceremony and cost. Diary: 2026-12-10.
[2026-12-10] Chose the slim trim for the TDD verification ticket (one pilot, git-transition check, dev-only red-first rule, stop rule). Diary: 2026-12-10.
[2026-12-10] Implemented `WRITE-CHECKPOINT` artifact spec and checker (`tests/test-write-checkpoint-artifacts.sh` 59/59, `42/42` suite, `review-30` APPROVED, 83-commit replay classified) and closed ticket. Diary: 2026-12-10.
[2026-12-10] Shipped `WRITE-CHECKPOINT` pilot to `origin/master`, filed 3 open issues (pending/secrets removal, cross-platform helpers, PS7 checker), updated `win11` keep-until-pushed rule, and started `win11`. Diary: 2026-12-10.
[2026-12-10] Implemented PowerShell 7 checkpoint-artifact checker (`tests/test-write-checkpoint-artifacts.ps1` 104/104, `verify-powershell-scripts.ps1` and Git Bash 61/61 on `win11`, `review-35` APPROVED, no release) and closed ticket. Diary: 2026-12-10.
[2026-12-10] Pushed PS7 checkpoint checker to `origin/master` (no release), initiated `win11` shutdown, filed 2 `notes.md` slide tickets, updated PowerShell User Knowledge, and wrote the 6-hour/SMB report in `ai/artifacts/`. Diary: 2026-12-10.
[2026-12-10] Added 2/3-round review-cap rule to `ai-customization.md`, configured boot-persistent `virbr0` read-only Samba share on host, mapped `Z:` + cloned on `win11`, and updated `windows-win11-vm-powershell-testing.md`. Diary: 2026-12-10.
[2026-12-10] Added Winston Wolf two-image introduction slide (`.two-image-slide` layout, 94 slides, `audit-slides.sh` 94/0, visual PNG check, `tests/run-all.sh` 42/42, `review-39` APPROVED, no release) and closed ticket. Diary: 2026-12-10.
[2026-12-10] Delivered Winston Wolf slide (docs-only, no release); workspace ready for next open ticket. Diary: 2026-12-10.
[2026-12-10] Ran post-compaction recovery, repaired state files (29,869/30,720 bytes), grilled multitool slide, and dropped the plan after 5 review rounds while keeping ticket open. Diary: 2026-12-10.
[2026-12-11] Grilled `day-2-maintenance-and-vendor-lock-in-doc-and-slides.md` (2 rounds; standalone `docs/why-structured-ai-workflow.md`); archived 43 progress entries. Diary: 2026-12-11.
[2026-12-11] Created docs/why-structured-ai-workflow.md, updated README.md and 19-doc slide count, closed day-2-maintenance-and-vendor-lock-in-doc-and-slides.md, and filed restore-lean-workflow-and-simplify-docs-rules.md. Diary: 2026-12-11.
[2026-12-11] Removed documentation test ceremony (link-only doc checks, volatile counts gone), split the lean-workflow ticket, closed remove-documentation-tests-and-count-pins.md, and merged to master (no release). Diary: 2026-12-11.
[2026-12-11] Investigated the token usage increase (report in ai/artifacts/), filed five follow-up tickets, and paused the loop-cap plan after 3 review rounds; user chose to re-evaluate. Diary: 2026-12-11.
[2026-12-12] Shipped the review loop cap (3 rounds, stuck report, round header), converging later rounds, and narrowed reference search; closed cap-review-and-fix-loops-in-shipped-procedures.md (v7.22.0). Diary: 2026-12-12.
[2026-12-12] Released v7.22.0 (tag and GitHub Release) and filed review-all-tests-for-fixed-phrases-and-keep-them-structural.md and build-slides-html-only-on-user-request.md from notes. Diary: 2026-12-12.
[2026-12-12] Stopped the boot diary read and capped diary bullets at 300 characters (CK-08, CK-09 in both checkers); closed bound-latest-diary-read-at-boot-and-cap-diary-growth.md (v7.23.0). Diary: 2026-12-12.
[2026-12-12] Told the checkpoint writer to keep fenced code, tables, and commands out of the diary; closed no-fenced-code-in-the-diary.md (v7.23.1) and filed the grilling-questions ticket. Diary: 2026-12-12.
[2026-12-13] Added the plain-words question rule to the common policy (`### Questions to the User`) and pointed `## Grilling` at it; closed make-grilling-questions-detailed-plain-and-unambiguous.md (v7.23.2). Diary: 2026-12-13.
[2026-12-13] Five-file repair with `ai-policy-knowledge-repair.md` (v7.24.0); filed 3 tickets, merged the defects ticket into the lean-workflow ticket; Windows VM rule limited to end-user scripts. Diary: 2026-12-13.
[2026-12-13] Shipped v7.24.0: squash-merged, pushed, tagged, and published the GitHub Release; the post-merge validator passed and the tree is clean. Diary: 2026-12-13.
[2026-12-14] Loaded context, listed the open issues from the last four days with a priority order, and started grilling `restore-lean-workflow-and-simplify-docs-rules.md`; the round 1 form was cancelled. Diary: 2026-12-14.
[2026-12-14] Analyzed a full codebase examination before grilling; recorded the verdict (targeted evidence read, state questions, closing impact read) and the map freshness design in the lean-workflow ticket. Diary: 2026-12-14.
[2026-12-14] Ran a fresh codebase examination: overwrote `codebase-skeleton-map-simple-ai-workflow.md` (`Last examined: 2026-12-14`, 10,768 bytes, volatile counts dropped). Diary: 2026-12-14.
[2026-12-14] Grilled `restore-lean-workflow-and-simplify-docs-rules.md` (4 rounds, 14 questions), split it into four child tickets (evidence read first, review gate, docs-only path, baseline commit), and closed the parent. Diary: 2026-12-14.
[2026-12-14] Planned the evidence-read ticket (v7.25.0): 5 review rounds (20, 13, 5, 1, 0 findings; count restarted twice by the user), plan APPROVED, no implementation. Diary: 2026-12-14.
[2026-12-14] Built the evidence-read change (v7.25.0): live-file reads before grilling, a closing read before plan review, and a fresh-or-changed map check that warns and never rewrites; review APPROVED (reports 34 to 45). Diary: 2026-12-14.
[2026-12-14] Shipped v7.25.0 (merge, tag, GitHub Release, post-merge validator), withdrew a Copilot Memory entry that broke the `ai/`-only rule, and filed the universal over-engineering rule idea. Diary: 2026-12-14.
[2026-12-14] Grilled `add-a-universal-rule-against-over-engineering-and-edge-case-chasing.md` (2 rounds, 6 decisions) and recorded them in the ticket; the plan is next. Diary: 2026-12-14.
[2026-12-14] Planned (review-49 APPROVED after the user restarted the count; three bullets chosen over two) and built the universal rule for v7.26.0; implementation review APPROVED (reports 50 and 51); validator 8/8, suite 42/42; ticket closed. Diary: 2026-12-14.
[2026-12-14] Shipped v7.26.0: squash-merged, pushed, tagged, and published the GitHub Release; the post-merge validator passed and the tree was clean. Diary: 2026-12-14.
[2026-12-14] Grilled and planned `narrow-the-review-gate-and-scope-plan-review.md` (round 5: five decisions; plan reviews 52 to 55, count restarted once); the closing read stays for every plan. Diary: 2026-12-14.
[2026-12-14] Built the review gate change for v7.27.0 (blocking only on Critical and Major findings, proportional plan review); implementation review 56 APPROVED; validator 8/8, suite 42/42; ticket closed. Diary: 2026-12-14.
[2026-12-14] Shipped v7.27.0: squash-merged, pushed, tagged, and published the GitHub Release; the post-merge validator passed and the tree was clean. Diary: 2026-12-14.
[2026-12-14] Ran post-compaction recovery and grilled `docs-only-changes-skip-plan-and-implementation-review.md` (four decisions, all recommended); the plan is next. Diary: 2026-12-14.
[2026-12-14] Planned (reviews 57 to 60, count restarted once) and built the docs-only light path for v7.28.0: one definition in `ai-customization.md`, an approval phrase in the common policy, a loosened test pin; review 61 APPROVED; validator 8/8, suite 42/42. Diary: 2026-12-14.
[2026-12-14] Shipped v7.28.0: squash-merged, pushed, tagged, and published the GitHub Release; the post-merge validator passed and the tree was clean. Diary: 2026-12-14.
[2026-12-14] Ran recovery, grilled `drop-the-baseline-chore-commit-and-carry-dirty-ai-paths.md` (the user ruled `ai/` is no end-user concern, so the text stays neutral), and planned it for v7.29.0; reviews 62 and 63, APPROVED in round 2. Diary: 2026-12-14.
[2026-12-14] Built v7.29.0: no baseline commit, dirty `ai/` paths ride onto the branch, and the branch-first rule covers files outside `ai/`; review 64 APPROVED; validator 8/8, suite 42/42; ticket closed. Diary: 2026-12-14.
[2026-12-14] Shipped v7.29.0: squash-merged, pushed, tagged, and published the GitHub Release; the post-merge validator passed and the tree was clean. Diary: 2026-12-14.
[2026-12-14] Closed the token-usage investigation ticket (the friend's data never came) and grilled `review-all-tests-for-fixed-phrases-and-keep-them-structural.md` in two rounds; decisions are in the ticket; no test pins a live count. Diary: 2026-12-14.
[2026-12-14] Planned `review-all-tests-for-fixed-phrases-and-keep-them-structural.md` (size M, no release, plan review not required); the user chose to delete `POLICY_FLOOR` and keep the sentence-pin check a one-time inventory; implementation starts next. Diary: 2026-12-14.
[2026-12-14] Built the test cleanup (no release): nine wording tests deleted, pins and live counts stripped from sixteen, protocol-index test cut to two runs, `POLICY_FLOOR` removed; suite 33/33 in 49 s (was 80 s); reviews 65 and 66 APPROVED; ticket closed. Diary: 2026-12-14.
[2026-12-14] Shipped the test cleanup: squash-merged, branch deleted, pushed, no tag; the post-merge validator passed and the tree was clean. Diary: 2026-12-14.
[2026-12-14] The user parked the validator prose-anchor question (ignore for now); it stays as a note in `next-steps.md`. Diary: 2026-12-14.
[2026-12-14] Ran recovery and grilled `retire-the-powershell-checkpoint-checker.md`: the user approved removing two spec lines, chose no release, and asked to fix the stale CK range in the validation doc. Diary: 2026-12-14.
[2026-12-14] Planned the PowerShell checker retirement (size S, no release); plan reviews 67 and 68 requested changes and 69 APPROVED; the user chose a real `win11` run of the end-user script test. Diary: 2026-12-14.
[2026-12-14] Built the PowerShell checker retirement (no release): checker deleted, end-user script test edited (85 PASS on `win11`), spec lines and doc range fixed, old ADR archived with a retirement entry; review 70 APPROVED; ticket closed. Diary: 2026-12-14.
[2026-12-14] Shipped the PowerShell checker retirement: squash-merged, branch deleted, pushed, no tag; the post-merge validator passed, the tree was clean, and `win11` was shut down. Diary: 2026-12-14.
[2026-12-14] Filed `trim-the-protocol-decision-store-to-its-size-target.md` (the store is 74 KB against a 50 KB target); the user asked to track the map's duplicate bullets too. Diary: 2026-12-14.
[2026-12-14] Grilled `plans-detailed-enough-for-a-weaker-model-to-implement.md`: the user corrected my repository-centred framing (the protocol serves end users on any project), then closed it as Won't fix. Diary: 2026-12-14.
[2026-12-14] Ran recovery and triaged the 11 open local tickets (report in `ai/artifacts/`); the cross-platform helper ticket ranks first, the protected-spec ticket needs a keep, narrow, or close decision. Diary: 2026-12-14.
[2026-12-14] Grilled `cross-platform-helper-scripts-macos-and-powershell-parity.md` in three rounds: the audit found no gap, so the ticket becomes a meta-policy rule, a README split, and a pair test; the plan is next. Diary: 2026-12-14.
[2026-12-14] Planned the helper-script rule (size S, no release, no Windows run); plan reviews 71 and 72 requested changes and 73 APPROVED; the helper classes are defined by purpose, not by what a script operates on. Diary: 2026-12-14.
[2026-12-14] Built the helper-script rule (no release): meta-policy section, README split, classification test with three mutants, ADR; audit found no gap, Bash 3.2 run passed; reviews 74 and 75 APPROVED; suite 34/34; ticket closed. Diary: 2026-12-14.
[2026-12-14] Shipped the helper-script rule: squash-merged, branch deleted, pushed, no tag; the post-merge validator passed and the tree was clean. Diary: 2026-12-14.
[2026-12-14] Wrote a user knowledge note on the Bash 3.2 container check for macOS compatibility; the user store now holds 33 files. Diary: 2026-12-14.
[2026-12-14] Explained `protected-specification-paths-and-spec-change-approval.md` and closed it as Won't fix on the user's decision: a one-line rule would only restate default model behavior and no failure was shown. Diary: 2026-12-14.
[2026-12-14] Grilled and planned `build-slides-html-only-on-user-request.md` (size S, no release); plan reviews 76 requested changes and 77 APPROVED; the review steps now name their gate and drop the bare build bullet. Diary: 2026-12-14.
[2026-12-14] Built the on-request slide rebuild (no release): policy sections, fresh-build check removed, knowledge and doc lines, ADR; review 78 APPROVED; suite 34/34; ticket closed. Diary: 2026-12-14.
[2026-12-14] Shipped the on-request slide rebuild: squash-merged, branch deleted, pushed, no tag; the post-merge validator passed and the tree was clean. Diary: 2026-12-14.
[2026-12-15] Wrote a user knowledge note on multi-line edit mistakes, after four edits dropped content on 2026-12-14; the user store now holds 34 files. Diary: 2026-12-15.
[2026-12-15] Investigated a friend's high token use on the pre-v7.22.0 version from his repos and screenshots; review loops, whole-file reads, and boot size drove it; saved a report in `ai/artifacts/`. Diary: 2026-12-15.
[2026-12-15] Pulled GitHub #15, planned it (reviews 79 to 81) and built it (review 82): load context prints the workflow release; v7.30.0 is merged, tagged, and released; filed the P1 full-read limit ticket. Diary: 2026-12-15.
[2026-12-15] Grilled the P1 full-read ticket in two passes and planned it (reviews 83 to 85, approved in round 3): protocol and store files stay full, other files follow a 15 KB rule; not built. Diary: 2026-12-15.
[2026-12-15] Built the full-read limit for v7.31.0 (`AGENTS.md` bullets, three policies, doc lines, ADR, announcement, banner); review 86 APPROVED in round 1; validator 8/8, suite 34/34; ticket closed; merge, tag, and release await the release-draft approval. Diary: 2026-12-15.
[2026-12-16] Shipped v7.31.0 (squash merge, tag, push, GitHub Release; post-merge validator passed) and filed `narrow-the-coordination-board-to-handoffs-and-give-it-a-fixed-shape.md` after the AI wrote a solo entry to the board. Diary: 2026-12-16.
[2026-12-16] Grilled the coordination board ticket in three rounds: the handoff policy becomes a trigger plug-in that alone owns a verbatim-header board of live claims; v7.31.1; not planned. Diary: 2026-12-16.
[2026-12-16] Planned the coordination board ticket (size M, v7.31.1): plan review 87 requested changes (4 Major), review 88 APPROVED in round 2; not built. Diary: 2026-12-16.
[2026-12-16] Built v7.31.1 on its branch: the handoff policy is a trigger plug-in that owns a fixed-shape board; review 89 APPROVED; validator 8/8, suite 34/34; ticket closed; merge and release await the drafts approval. Diary: 2026-12-16.
[2026-12-16] Shipped v7.31.1 after the owner approved the drafts: squash-merged, branch deleted, pushed, tagged, and published the GitHub Release; the post-merge validator passed and the tree was clean. Diary: 2026-12-16.
[2026-12-16] Read the v7.12.0 to v7.31.1 announcements against `README.md` and `docs/`, updated six doc files (docs-only, no release), and filed the slide-deck ticket; ticket closed. Diary: 2026-12-16.
