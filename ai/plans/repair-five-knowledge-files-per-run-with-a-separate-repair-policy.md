# Plan: Repair five knowledge files per run, with the repair rules in their own policy

Max review rounds: 3

## Goal

- A `repair knowledge files` run does a fixed amount of work (five files per store) however many files need repair.
- The boot-loaded `ai-policy-knowledge.md` stops carrying repair rules that only the repair procedure uses.

## Evidence

- Decisions: `ai/issues/open/make-repair-knowledge-files-cheaper-and-bounded.md`, sections `Decided (2026-12-13)` and the round notes (7 rounds). Cited, not reopened. Planning round: retirements are not counted, folders are named by date and time, the 49, 50, and 51 file checks are removed, the cap is five per store, and `deep` and named targets are also capped at five.
- Correction found while planning: the ticket says a later run skips files the "latest manifest" marks `aborted unchanged` or `cannot be split`. The skipped file is not listed by the next manifest, so the third run would pick it again. The plan uses each file's most recent recorded disposition across all manifests.
- `ai/procedures/repair-knowledge-files.md` (13 steps): step 3 makes every file a Repair Candidate at 50 or more countable files; step 1 loads the repair rules from `ai-policy-knowledge.md`; step 7 names the folders `knowledge-repair-<date>`; step 8 keeps the store at the 50-file threshold.
- `ai/policies/ai-policy-knowledge.md`: 17,569 bytes. `### Knowledge Repair Conservation Contract` plus `### Knowledge Repair Manifest Template` hold 5,741 bytes (measured, lines 160 to 227), so the policy falls to 11,828 bytes before the small edits below. `load-context.md` step 7 loads the policy at every boot.
- `ai/policies/ai-policy-design-docs.md` is the model for `Mode: procedure` with `Load in:`; `design-docs/specs/policy-loading-contract.md` and `tests/test-policy-load-paths.sh` verify every `Load in:` names an existing procedure and every policy named in a procedure exists.
- Moving the contract breaks these references, which the plan updates: `ai-policy-user-settings.md:110`, `ai-policy-common.md:226`, `tests/test-issue-policy.sh:90` (asserts `ai-policy-knowledge.md` holds "blocking review gate" and `ai-policy-code-review.md`, which live only in the contract), `tests/test-knowledge-repair-fixture.sh:306`, and the fixture's dry-run scan.
- Fixture checks to remove: `knowledge_recommendation`, the `stores/49`, `stores/50`, and `stores/51` setup, and the assertions at lines 255 to 259. They test a copy of the rule inside the fixture. `support-files/validate-protocol.sh:410` already checks the threshold text in the policy.
- `ai/artifacts/` is git-ignored (`.gitignore:9`), so manifests are local and a fresh clone starts a new pass.
- Release: `ai/knowledge/release-practices.md` uses MINOR for behavior changes. Protocol work runs on Linux only (user direction, 2026-12-13): no `win11` and no PowerShell.
- The slide line at `docs/simple-ai-workflow-slides.md:684` becomes wrong at 50 or more files. The user does not want slide edits (2026-12-13), so the line stays and the deck is not rebuilt.
- No new script is added. The user wants no dependence on shell scripts, so the existing shell tests get only the edits that keep them passing, and the batch rules are verified by the review scenarios, not by a script.
- Manifests written before this change have a date-only folder and no `Mode:` line. The procedure step order today writes the manifest (step 7) before the review and replace steps (11 and 12).
- Plan review round 1 (`ai/code-review-reports/2026-12-13_22-03_review-18.md`) found the gaps this plan now closes: independent passes per store, a fixed pass mode, file-level dispositions, legacy manifests, the manifest write order, merge targets outside the batch, fence-aware scanning, and the `both` run.
- Not verified: pre-scan behavior on a real 58-file store (the user chose not to measure cost).

## Depth

Size `L` and a protocol-rule change: HLD, LLD, and acceptance criteria. Final wording is written at implementation.

### HLD

- Pre-scan: a cheap metadata pass over the whole selected store (header, heading shape, size band, name, tables, markers, bullet depth).
- Batch selector: reads earlier manifests, builds the pool and the skip set, and picks five files per store.
- Batch repair: the existing conservation pipeline (audit, manifest, backup, candidate, verify, review, replace) runs on those five files only.
- Manifest: the one record of state. It carries `Remaining` and each file's disposition, so the next run needs no other file.
- Policy split: daily-use knowledge rules stay in `ai-policy-knowledge.md`; repair rules live in `ai-policy-knowledge-repair.md`, loaded only by the repair procedure.

### LLD

- One run handles one store. `both` runs the project run, then the user run, each with its own folder and manifest. Manifests live under the project's `ai/artifacts/`, so pass memory for the user store is per project.
- Eligible files: files subject to `## Knowledge File Standards`. Not eligible: `issue-template.md`, `tickets/` shadows, and design documents. Codebase maps are eligible.
- Mode: `named` for a `<file-or-topic>` target; `full` when the store has 50 or more countable files, `deep` is set, or the store's newest `complete` `full` manifest has `Remaining` as a count (an unfinished pass keeps full mode even after merges bring the store below 50); otherwise `failing`. After a completed pass, the next trigger starts a fresh `full` pass only while the store is still at 50 or more files or `deep` is set; below 50 it runs in `failing` mode.
- Pool: `failing` mode, the eligible files the pre-scan flags; `full` mode, the eligible files not yet listed in the current pass; `named`, the named files. The skip set is removed from the pool except in `named` mode.
- Listed: a file is listed when the `## Files` section of a `complete` `full` manifest in the current pass names it. Files a repair creates are listed with the outcome `repaired`.
- Skip set: a file whose most recent `## Files` outcome, across the store's `complete` manifests, is `aborted unchanged` or `cannot be split`. A later manifest wins, so a successful retry (outcome `repaired` or `kept`) overrides the skip. Manifests without a `Mode:` line are legacy and ignored.
- Batch: failing files first, then filename order, five files per store per run. Retirement candidates join the same in-memory manifest as the batch before any write, are checked against the live tracker, keep their manifest row, backup, and review, and take no slot.
- A repair changes only batch files and files it creates. Two exceptions, each with a manifest row, a backup, and review: retirement deletions, and updates to project-owned pointers to filenames this run changes. A merge or move that would change any other existing file is not done; the file's outcome is `aborted unchanged` with the reason, so it is skipped until the user names it with its merge partner.
- Pass boundary: the current pass is the `full` manifests of the store after the newest `complete` one whose `Remaining` is `none`. `Remaining` is the eligible pool (skip set removed) minus the batch, or `none`. A `full` run whose pool is empty after the batch, or at the start, writes `Remaining: none` and reports `pass complete`; it has no batch rows when the pool began empty, and any retirement rows stay. `failing` and `named` runs write `Remaining` for the report only and never start or end a pass.
- Write order: build the manifest in memory for the retirements and the batch; copy the backups; write the manifest with `Status: in progress`, listing every file the run will change or create as outcome `planned`; review before any replacement; replace each file whole, one at a time; then write the final manifest with the real outcomes and `Status: complete` under a temporary name and rename it. Only `complete` manifests count for pass memory and the skip set.
- Recovery: a run that finds a manifest with `Status: in progress` first restores every old file it lists from that manifest's backup folders, removes the files that manifest lists as created, rewrites the manifest with `Status: restored`, reports it, and only then selects a batch. A `restored` manifest never counts for pass memory or the skip set.
- Names: `ai/artifacts/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/` holds `manifest.md` and `project/`; the user backup is `<User AI Directory>/knowledge-repair-backups/<YYYY-MM-DD>_<HH-MM-SS>/user/`. A run never overwrites an existing folder; it stops and reports.
- Manifest fields in order: `Store` (project or user), `Mode` (full, failing, or named), `Status` (in progress, complete, or restored), `Counts`, `Backups`, `Skipped compliant`, `Remaining`. Then `## Files` (one row per file, outcome `planned` while in progress, then `repaired`, `kept`, `aborted unchanged`, or `cannot be split`) and `## Items` (the existing item rows). Heading `# Knowledge Repair Manifest YYYY-MM-DD_HH-MM-SS`.
- Pre-scan shape check, fence-aware (headings and bullets inside fenced blocks are not counted): header on line 1; one H1 right after the header block; `## Context`, `## Rule or Fix`, `## Why`, `## Verify` each once in that order; no bullet nested deeper than one level; extra sections allowed except the bookkeeping markers the pre-scan already flags.
- Report in chat: repaired files, the manifest path, `Remaining`, and the paths of waiting and skipped files.
- Review: one review per run over every batch file's old and new pair, the retirement rows, the manifest, and the rename search, under the existing Loop Cap. No new cap.
- Consequence: duplicates are found only among files read in the same batch, and filename order keeps related files together. `deep` no longer audits the whole store in one pass.
- Removed: the "keep each store at the 50-file threshold" rule and the "stores at 50 or more" candidate clause. The checkpoint's 50-file recommendation stays.

## Context

A friend's 58-file store of 15 KB to 30 KB files made one repair read, rewrite, and review every file. The knowledge policy also loads at every boot with repair rules it does not need.

## Decisions (ADR)

- D1: add `ai-policy-knowledge-repair.md` with `Mode: procedure` and `Load in: repair-knowledge-files`. It holds the conservation contract, the manifest template, and the new batch rules. It has no triggers, and only the repair procedure names it.
- D2: remove `### Knowledge Repair Conservation Contract` and `### Knowledge Repair Manifest Template` from `ai-policy-knowledge.md`; fix its Scope line and References.
- D3: add `STEP-SELECT-KNOWLEDGE-BATCH` to the procedure between the pre-scan and the full read, and write the manifest in two phases (`Status: in progress` before the review, `complete` after the replacements), with a recovery step that restores an interrupted run first. The procedure loads both policies in `STEP-LOAD-KNOWLEDGE-RULES`.
- D4: the LLD rules: runs per store, mode, pool, skip by file-level disposition, order, pass boundary via `Remaining`, shape check, folder names, review scope.
- D5: the cap of five applies per store per run, and also to `deep` and to a named target. `both` is two runs. Retirements take no slot but keep their manifest row, backup, and review.
- D6: remove the store-size ceiling and the 49, 50, and 51 fixture checks; the 50-file threshold stays at 50.
- D7: one ADR entry in `design-docs/protocol-decisions.md` with the changed `deep` behavior as a consequence. Amend both 2026-12-08 entries that touch the repair: the manifest template now lives in the new policy, and compliant files are skipped only in `failing` mode (below 50 files and no `deep`). Both entries stay active.
- D8: MINOR release `v7.24.0`.
- D9: no slide edit and no deck rebuild (user direction, 2026-12-13); basic docs only.

## Deltas

- New `ai/policies/ai-policy-knowledge-repair.md` (D1, D4, D5).
- `ai/policies/ai-policy-knowledge.md` (D2). Authoritative policy, named here.
- `ai/procedures/repair-knowledge-files.md` (D3 to D6).
- `ai/policies/ai-policy-common.md` line 226: the repair conservation rules have a new owner. Authoritative policy, named here.
- `ai/policies/ai-policy-user-settings.md` line 110: the contract reference. Named here.
- `tests/test-knowledge-repair-fixture.sh`: remove the ceiling and 49, 50, 51 checks with their helper and fake stores; point the manifest template check at the new policy and change its `###` pattern to the `##` heading the new policy uses; point the dry-run scan at the new policy. No new check and no restructure. The fixture stays a canned outcome simulation that never runs the procedure, and the batch rules are covered by the Verification scenarios.
- `tests/test-issue-policy.sh` (move the loop entry), `tests/test-scope-migration.sh` (add the new policy to `live_files`).
- `docs/workflow-guide.md` (repair paragraphs) and `docs/protocol-validation-system.md` (fixture description). No slide file changes (D9).
- `design-docs/protocol-decisions.md`: one ADR and its `ADR-INDEX` line, plus the one-clause fix (D7).
- `ai-customization.md`: the Windows VM rule now limits Windows 11 and PowerShell to end-user PowerShell scripts, and the full-suite line runs the PowerShell suite only for such a change (user-directed on 2026-12-13, after the plan was approved).
- Release: `docs/announcements/v7.24.0.md`, the README banner, and the GitHub Release body, drafted and approved by the user in `STEP-BUILD`.
- Close: the repair ticket and the absorbed move ticket close with the plan attached.

## Acceptance Criteria

- AC1: The boot policy is lean. Assertion: `wc -c ai/policies/ai-policy-knowledge.md` is under 14,500, and neither moved heading remains in it.
- AC2: The new policy loads only through the repair procedure. Assertion: `support-files/validate-policy-authoring.sh` passes on it, `--index` prints `mode=procedure`, it has no `## Triggers`, `bash tests/test-policy-load-paths.sh` passes, and `ai/procedures/repair-knowledge-files.md` is the only procedure that names `ai-policy-knowledge-repair.md` (`grep -l` over `ai/procedures/`).
- AC3: The batch step exists and runs after the pre-scan and before the full read. Assertion: `bash support-files/validate-protocol.sh` still passes; a one-off `grep -n` shows the pre-scan, batch, and full-read steps in that order; `bash tests/test-peer-review-policy.sh` still finds the Loop Cap pointer on the review step.
- AC4: The manifest template carries the new state. Assertion: the implementation review reads the template block in the new policy against the LLD field list (`Store`, `Mode`, `Status`, `Counts`, `Backups`, `Skipped compliant`, `Remaining`) and the `## Files` and `## Items` sections; no script checks it.
- AC5: No store-size ceiling remains. Assertion: a one-off `grep` over `tests/test-knowledge-repair-fixture.sh`, `ai/procedures/repair-knowledge-files.md`, `ai/policies/ai-policy-knowledge.md`, `ai/policies/ai-policy-knowledge-repair.md`, and `docs/workflow-guide.md` finds no `knowledge_recommendation`, no `stores/49`, no `-le 50`, and no rule that keeps a store at the threshold.
- AC6: Moved references resolve. Assertion: `bash tests/test-issue-policy.sh` and `bash tests/test-scope-migration.sh` pass; `grep -rl '^## Knowledge Repair Conservation Contract$' ai/policies` and the same for `## Knowledge Repair Manifest Template` each list only `ai-policy-knowledge-repair.md`; no file under `ai/policies` or `ai/procedures` still holds the H3 form `### Knowledge Repair Conservation Contract` or `### Knowledge Repair Manifest Template`; the references in `ai-policy-user-settings.md` and `ai-policy-common.md` name the new owner.
- AC7: Docs and ADR stay consistent. Assertion: `markdownlint-cli2` on changed files and `bash tests/test-docs-links.sh` pass; the count of `## 20` headings in `design-docs/protocol-decisions.md` is one higher than before the change and `ADR-INDEX` mirrors it; the 2026-12-08 entries no longer place the manifest template in `ai-policy-knowledge.md` or say compliant files are skipped without the mode qualifier.
- AC8: Nothing else breaks. Assertion: `bash tests/run-all.sh` and `bash support-files/validate-protocol.sh` pass. Both are existing scripts, edited only as the Deltas list.
- AC9: The rule content is correct. The implementation review walks the Verification scenarios against the new policy and procedure, checks one sentence per bullet, one action per sentence, and the literal-artifact designation of the manifest template (the validators do not), and checks that the boot and checkpoint rules stayed in `ai-policy-knowledge.md`. No test matches prose, per the user's direction for this repository.

## Verification

- Targeted while building: `bash tests/test-knowledge-repair-fixture.sh --all`, `bash tests/test-policy-load-paths.sh`, `bash tests/test-issue-policy.sh`, and `bash support-files/validate-policy-authoring.sh` on the changed policies and procedure.
- Once at the end: `markdownlint-cli2` on changed `.md` files, `bash tests/test-docs-links.sh`, `bash tests/run-all.sh`, and `bash support-files/validate-protocol.sh`. Everything runs on this Linux host.
- Scenarios the implementation review walks against the rules (expected result in brackets):
  - 58 files, 20 failing, no manifests [full mode, five files in filename order with failing first, `Remaining` 53].
  - The same store at the 12th run [the last batch of three writes `Remaining: none` and reports `pass complete`; the next trigger starts a fresh full pass because the store is still at 50 or more].
  - A store that merges down to 45 files during a pass [the pass stays in full mode until `Remaining: none`; the next trigger then runs in failing mode].
  - 40 files, 3 failing [failing mode, 3 files, no pass].
  - A file marked `cannot be split` in an earlier manifest [skipped and listed in the report; a named retry runs it and the new outcome overrides the skip].
  - A merge whose target is outside the batch [not done; the file's outcome is `aborted unchanged` with the reason, and the report names it].
  - A named run on the last unlisted file of an unfinished pass [the named run is not part of the pass, so that file stays unlisted; the next `full` run audits it and then writes `Remaining: none`].
  - `both` [two runs, each with its own folder, five files, and manifest].
  - A named topic matching 12 files [five run, the rest reported as waiting].
  - A legacy date-only manifest [ignored].
  - An interrupted run [the next run finds `Status: in progress`, restores the listed files from the backups, removes the files the manifest lists as created, marks it `restored`, reports it, and then selects a batch; a `restored` manifest never counts for pass memory or the skip set].
  - A `full` run with an empty pool and two retirement candidates [no batch rows, the two retirement rows stay, `Remaining: none`, `pass complete`].

## Peer Review Log

- Round 1 of 3, `ai/code-review-reports/2026-12-13_22-03_review-18.md`: CHANGES REQUESTED (2 Critical, 20 Major, 1 Minor). Fixed: collision-safe names with a no-overwrite rule (the Critical on minute names), retirements keep their manifest row, backup, and review, independent passes per store with `both` as two runs, a fixed pass mode, file-level dispositions, legacy manifests ignored, manifest written last, eligible files defined, merges limited to batch files, fence-aware shape check, full report of waiting and skipped paths, full backup path and fixture paths, slide and ADR fixes, stronger ACs and scenarios, shellcheck and the win11 suite, a true rollback statement, and the corrected byte count.
- Round 2 of 3, `ai/code-review-reports/2026-12-13_22-07_review-19.md`: CHANGES REQUESTED (2 Critical, 12 Major, 0 Minor). Fixed: one in-memory manifest for retirements and the batch before any write, a temporary-name manifest renamed last with whole-file replacement after review, names to the second, the zero-batch and empty-pool completion rule, the mode after a completed or shrunk pass, a deferred merge becomes `aborted unchanged` (skipped until the user names the pair), a `## Files` section as the per-file outcome record, the two controlled exceptions to the batch-only rule, a fixture that models `both` as two runs and checks an ordered field list, an unambiguous AC6, the 2026-12-08 ADR amended in two clauses with a new-entry count check, the one-action-per-sentence check, and the slide render check.
- Round 3 of 3, `ai/code-review-reports/2026-12-13_22-09_review-20.md`: CHANGES REQUESTED (0 Critical, 4 Major, 1 Minor). Loop cap reached. Not yet fixed: interruption recovery, empty pool with retirement rows, fixture simulation size, the two 2026-12-08 ADR entries, and the rollback-risk wording. Waiting for the user's direction; the plan is not approved.
- The user restarted the review count on 2026-12-13 and approved the two-phase manifest (`Status: in progress`, then `complete`, with a recovery step).
- Round 1 of 3 (restarted), `ai/code-review-reports/2026-12-13_22-35_review-21.md`: APPROVED (0 Critical, 0 Major, 0 Minor). Fixed: the two-phase manifest with `Status` and the `planned` outcome, a recovery step that restores an interrupted run and marks it `restored`, the empty-pool rule that keeps retirement rows, a bounded two-run fixture in a store under 50 files, both 2026-12-08 ADR entries amended with the mode qualifier, and the rollback wording.
- Round 2 of 3 (restarted), `ai/code-review-reports/2026-12-13_22-46_review-22.md`: CHANGES REQUESTED (0 Critical, 1 Major, 0 Minor). After the user's direction of 2026-12-13 (Linux only, no new script, no fixture restructure), the Windows checks, `shellcheck`, the validator anchors, and the fixture redesign listed as fixed in rounds 1 to 3 are superseded. Fixed: the fixture's template check changes its `###` pattern to `##` as well as its path.
- Round 3 of 3 (restarted), `ai/code-review-reports/2026-12-13_22-49_review-23.md`: APPROVED (0 Critical, 0 Major, 0 Minor).
- After the approval the user also asked to merge the Windows 11 direction into the Windows VM rule in `ai-customization.md`; that one edit is added to the Deltas and has no review round, because the restarted count is used up.
- After the approval the user removed the slide items (D9, the slide line, the deck rebuild, and their checks) and kept the basic docs, the announcement, and the README banner. This is a scope reduction with no review round, because the restarted count is used up; the slide fixes listed in rounds 1 to 3 are superseded.

## Risks and Rollback

- A completed pass followed by a new trigger starts a fresh full pass only while the store is at 50 or more files or `deep` is set; below 50 it runs in `failing` mode. The trigger is explicit, so the cost is the user's choice.
- Manifests are local and git-ignored, so a fresh clone starts over. User-store pass memory is per project.
- The slide that says the repair skips compliant files stays wrong at 50 or more files, because slides are not edited (D9).
- No script verifies the batch selection, which the AI executes. The implementation review walks the scenarios.
- `deep` no longer audits the whole store in one pass, and duplicates across batches are found only when both files share a batch. The ADR and the guide state this.
- The separate header ticket changes the header block later; the shape check anchors on the end of the header, not a line number.
- Rollback: revert the squash commit. The old procedure ignores the new fields and returns to making every file a candidate at 50 or more files, so an unfinished pass restarts from scratch. Manifests already written stay as harmless local files.

## Close Sequence

- Repo `KamranAzeem/Simple-AI-Workflow`, base `master`, merge mode `direct` (squash), release MINOR `v7.24.0`.
- Baseline under `implement-plan.md`: on `"implement the plan"`, commit the current planning records on `master` after a secrets and `Sensitive Names` scan: this plan, the repair ticket, the absorbed move ticket, the header ticket, the plan-detail ticket, the planning-and-review defects ticket, and the cleared `ai/notes/notes.md` (the procedure commits all current planning records). Then open `feature/knowledge-repair-five-files-per-run` and move the repair ticket to `in-progress/`.
- `STEP-BUILD` (the edits, the ADR, the docs sweep, and the release drafts shown to the user and approved before the final files are written) -> `STEP-REVIEW` (3 rounds max) -> `STEP-RECORD` (attach the plan, close the repair ticket and the absorbed move ticket, delete the plan, project knowledge update, short checkpoint, checkpoint checker run required by `ai-customization.md`) -> `STEP-COMMIT` -> terminal gate -> `STEP-SHIP` (squash-merge, delete branch, push, annotated tag `v7.24.0` created and pushed, GitHub Release, post-merge `validate-protocol.sh`).
