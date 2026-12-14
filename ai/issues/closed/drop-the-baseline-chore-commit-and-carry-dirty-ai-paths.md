Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Drop the baseline chore commit and let dirty ai/ paths ride onto the feature branch

Description:

Problem: the baseline chore commit lands the plan and the ticket on trunk before the branch opens. It also carries the post-merge state and diary edits, because the policy forbids commits after a merge. It needs an exact file-list check, which breaks across midnight diary boundaries.

Parent: `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14).

Decisions (settled in grilling):

- Remove the baseline chore commit from `ai-policy-issue-management.md` (`### Work-Item Invariants`) and from `STEP-PREFLIGHT` in `implement-plan.md`.
- Allow a dirty trunk tree only for paths under `ai/` (plans, tickets, state, diary, knowledge). Opening the feature branch carries them, and the branch commits include them.
- All dirty `ai/` paths ride onto the branch, including another ticket's waiting plan and ticket file. Accepted consequence: they land in this ticket's commit and squash merge.
- The clean-tree terminal gate stays valid, because every `ai/` path is committed on the branch. A dirty file outside `ai/` still fails the gate.
- Keep "no post-merge commits" and "no plan-only commit to trunk".
- Conflict to fix: `ai-policy-common.md` says to open the branch before any change to the files, while `ai-policy-issue-management.md` says to plan under `ai/plans/` without a branch. Exempt `ai/` planning records from the branch-first rule.

Acceptance criteria:

- No policy or procedure requires a baseline chore commit or an exact baseline file list.
- The dirty-path rule and the clean-tree gate wording agree across the common policy, the issue-management policy, and `implement-plan.md`.
- A search for the baseline commit finds no stale reference; start with `tests/test-issue-policy.sh`, `docs/workflow-guide.md`, and `design-docs/protocol-decisions.md` (not verified, confirm in the plan).
- A protocol ADR entry records the change.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

Related: `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-common.md`, `ai/procedures/implement-plan.md`, `ai/procedures/write-checkpoint.md`.

Decisions (grilling 2026-12-14, round 5):

- An end-user project has `ai/` git-ignored, or in its own repository, so `ai/` is no concern there. The baseline commit only ever mattered in this repository, which tracks `ai/` except `secrets/`, `artifacts/`, and `code-review-reports/`.
- The shipped policy text stays neutral. It names no setup and adds no rule about `ai/` beyond what git reports: a dirty path under `ai/` never blocks the branch, and the branch commit includes every path git reports under `ai/`. With `ai/` ignored, the rule changes nothing.
- No report line about the carried paths. The squash commit shows them.
- This ticket's own run still takes one last baseline commit, because the current text requires it until this change ships.

---
2026-12-14
Plan written: `ai/plans/drop-the-baseline-chore-commit-and-carry-dirty-ai-paths.md` (size S, protocol-rule change, MINOR release `v7.29.0`). It carries the settled decisions and adds no new one. Plan review is required because the change edits a policy and a procedure.

---
2026-12-14
Plan attached below. It was size S, a protocol-rule change, released as MINOR `v7.29.0`. The plan review ended APPROVED in round 2 (reports 62 and 63). The implementation review ended APPROVED in round 1 (report 64) with three Minor notes that were fixed; the validator passed 8/8 and the suite 42/42. This run took the last baseline commit.

## Implementation Plan

# Plan: Drop the baseline chore commit and let dirty ai/ paths ride onto the feature branch

Max review rounds: 3

## Goal

No policy or procedure asks for a baseline chore commit or an exact baseline file list. Planning records and post-merge records under `ai/` stay dirty on the trunk and ride onto the feature branch when it opens. The branch commit carries them, so the clean-tree terminal gate stays valid. Ticket: `ai/issues/open/drop-the-baseline-chore-commit-and-carry-dirty-ai-paths.md` (AI size estimate `S`, protocol-rule change, MINOR release `v7.29.0`).

## Evidence

Files read in full this session (line counts): the ticket (41), `ai-policy-issue-management.md` (218), `ai-policy-common.md` (719), `ai-policy-meta.md` (218), `ai-policy-thinking-modes.md` (86), `ai-policy-codebase-examination.md` (171), `ai-policy-code-review.md` (185), `implement-plan.md` (13), `manage-issues.md` (18), `write-checkpoint.md` (78), `release-practices.md` (76), `docs/announcements/v7.28.0.md` (13), and `tests/test-issue-policy.sh` lines 1 to 215 of 338 (the rest is the checkpoint report fixture). Read by range in `design-docs/protocol-decisions.md` (831): the `ADR-INDEX` end, and the entries 2026-09-22 (no pre-work commits), 2026-10-31 (close sequence, planning opens no branch), 2026-12-14 (review gate, docs-only). The sibling plan shape comes from the closed ticket `docs-only-changes-skip-plan-and-implementation-review.md`. The parent ticket `restore-lean-workflow-and-simplify-docs-rules.md` was searched for its baseline decisions (lines 42, 132, 140, 147).

Map: `codebase-skeleton-map-simple-ai-workflow.md` is `Last examined: 2026-12-14`. The freshness check reports changed (commits today touch mapped paths), so the map is an index only. Its line 58 says the issue policy holds "work-item invariants including the baseline commit", which this change makes stale.

Reference search, live files, history excluded (announcements, closed tickets, diaries, ADRs, archive, review reports): the baseline commit and the rules tied to it (the path list, the post-merge rule, the plan-only rule) appear in `ai-policy-issue-management.md` lines 85, 177 to 179, 182, 186 to 187, and 202 to 207; in `implement-plan.md` line 8 (`STEP-PREFLIGHT`); in `ai-policy-common.md` line 75 (the branch-first rule, which conflicts with planning under `ai/plans/` before a branch); in `tests/test-issue-policy.sh` lines 163, 172 to 176, 179, and 180; and in the map line 58. `docs/`, `README.md`, `release-practices.md`, `ai-policy-meta.md`, `write-checkpoint.md`, `support-files/`, and the other tests do not name it. `docs/workflow-guide.md` line 67 ("open the branch before the first commit") stays true.

Findings of record:

- This repository tracks `ai/` except `ai/secrets/`, `ai/artifacts/`, and `ai/code-review-reports/` (`.gitignore`). An end-user project has `ai/` git-ignored or in its own repository, so nothing under `ai/` is dirty there and the rule changes nothing. The shipped text stays neutral and names no setup (ticket, round 5).
- `ai-policy-issue-management.md` line 202 forbids "post-merge repository changes", yet the post-ship board, state, and diary edits are written after the merge and stay uncommitted. The line needs the same carry rule.
- Line 206 cites `ai-policy-common.md` `- **Protected Branches**` for the baseline commit. Without that commit, nothing writes to the trunk before the squash merge, and `ai-policy-common.md` line 71 already covers the merge. The cite and its test check (line 176) go.
- The docs-only section (v7.28.0) uses a "baseline path list" taken from the dirty `ai/` paths. The same rule now covers it, so its baseline lines go.
- `tests/test-issue-policy.sh` pins four whole sentences about the baseline (lines 172 to 175), the `Protected Branches` token (line 176), and bare tokens at lines 163, 179, and 180. They are replaced by a few token checks, as the 2026-12-12 test rule asks.
- A dirty plan file is untracked on the trunk, so `STEP-RECORD` deletes it with a plain delete, not `git rm`. No edit is needed.
- Out of scope by decision: the slides (standing instruction), any script change, and the review-all-tests ticket beyond one sentence. No end-user PowerShell script changes, so no `win11` check applies.
- Customization rules that apply: policy and procedure authoring, the 3-round cap with targeted re-verification, and the checkpoint checker after the checkpoint. The Windows rule does not apply.
- Closing impact read on this draft: `docs/announcements/v7.29.0.md` and the tag `v7.29.0` do not exist (the latest tag is `v7.28.0`). The baseline suite passes (42 scripts) before any edit. Each acceptance criterion below fails while the old text remains.

## Depth

Context plus acceptance criteria (size `S`). No HLD or LLD. The plan changes a policy and a procedure, so it gets a plan review.

## Context

The ticket was grilled on 2026-12-14 (parent grilling, plus round 5 in the ticket). This plan carries those decisions and does not reopen them. The v7.26.0 rule applies: no rule for a case that no failure has shown.

## Decisions (ADR)

- D1: Remove the baseline from the issue policy. In `### Work-Item Invariants`, delete the four baseline bullets (lines 204 to 207). In `### Plan`, drop "baseline" from the Close Sequence binding list (line 85). In `### Docs-Only Change`, drop the baseline commit from the kept steps, delete the two baseline path list bullets, drop the baseline commit from the approval bullet, drop the baseline path list from the reading rule, and drop "the match of the path list against a plan" from the skip bullet.
- D2: Add the carry rule where the deleted bullets stood, as three bullets, one action each: a dirty path under `ai/` rides onto the feature branch when it opens; the branch commit includes every path under `ai/` that git reports; and the AI stops and asks the user about a dirty path outside `ai/` before opening the branch. Replace line 202 with "Do not make a post-merge commit." and one bullet that leaves a post-merge change under `ai/` uncommitted for the next branch to carry. Keep "Do not commit a plan-only, start-work, or placeholder change to trunk" and the terminal gate (one commit ahead, clean tree) unchanged. The text names no setup, so it does nothing when `ai/` is ignored.
- D3: `ai-policy-common.md` line 75 becomes "Open the branch before making any change to a file outside `ai/` when a work item goes on a branch." This ends the conflict with planning under `ai/plans/`. Line 73 and line 71 stay. This is an edit to an authoritative policy that this plan names.
- D4: `implement-plan.md` `STEP-PREFLIGHT`: drop "and names the baseline in its Close Sequence", drop the baseline commit sentence, drop "Verify the tree is clean and the baseline path list matches; a docs-only change has no plan to match against", and drop "Carry any planning state changes". Add: stop and ask when a dirty path lies outside `ai/`; open the feature branch with the dirty `ai/` paths in place, on the implementation request as the approval; then move a local ticket to `in-progress/`. For a docs-only change, take the approval from `### Docs-Only Change` and drop "and the baseline path list". `STEP-COMMIT` says the commit carries the work, the closed ticket, the checkpoint, and the carried `ai/` paths. `STEP-SHIP` keeps "confirm the tree is clean".
- D5: Tests, in `tests/test-issue-policy.sh`. Remove the pins at lines 163, 172 to 176, 179, and 180. Add a loop over the issue policy, `implement-plan.md`, and the common policy with `absent` for "baseline chore commit", a loop over the same three files with `present` for the token "outside `ai/`", an `in_section` check that `### Work-Item Invariants` in the issue policy holds that token, and `present` for the token "tree is clean" in `implement-plan.md` (a regression guard, which passes before the edit too). No new script, and no check of the words of a rule.
- D6: `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` line 58: replace "including the baseline commit" with "including the terminal gate". This corrects one stale index phrase and is not a map refresh. `ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md` gets one Context sentence: this change removed the baseline sentence pins from `tests/test-issue-policy.sh`.
- D7: One ADR entry, "The baseline chore commit is dropped, and dirty ai/ paths ride onto the feature branch", with its `ADR-INDEX` line. It amends the 2026-09-22 no-pre-work entry (the baseline exception goes), the 2026-10-31 entries on the bound close sequence and on planning (no baseline), the 2026-11-25 plan-quality entry, and the 2026-12-14 docs-only entry (no baseline commit). Not covered, stated in the entry: deleting a branch before its merge loses the `ai/` records it carries, and a trunk pull can conflict with dirty `ai/` files; the user decides in both cases. The entry also says that line 75 of the common policy exempts every path under `ai/`, including policy and procedure files, which then ride onto the branch like any record. The older ADR lines that name the baseline commit (2026-09-22, 2026-10-31, 2026-11-25, 2026-12-14) stay as history, and the new entry's amends clause is the record.
- D8: Release `v7.29.0` (MINOR): `README.md` banner, `docs/announcements/v7.29.0.md` in the first-person voice drafted in a temp file and written only after the user approves the text, the annotated tag, and the GitHub Release. No docs page changes: `docs/` does not describe the baseline commit.
- D9: This run takes one last baseline commit, because the current text requires it until this change ships. Its path list is the dirty `ai/` paths at preflight. The new rule applies from the next ticket.
- D10: Final wording is set at implementation within these limits: one sentence per bullet, imperative mood, one action per bullet, no banned word, and no word the `absent` checks forbid.

## Deltas

- `ai/policies/ai-policy-issue-management.md`: D1 and D2.
- `ai/policies/ai-policy-common.md`: line 75 only (D3).
- `ai/procedures/implement-plan.md`: `STEP-PREFLIGHT`, `STEP-COMMIT` (D4).
- `tests/test-issue-policy.sh`: D5.
- `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`: line 58 (D6).
- `ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md`: one Context sentence (D6).
- `design-docs/protocol-decisions.md`: the entry as the last heading and its `ADR-INDEX` line as the last index line (D7).
- `README.md`: banner to `v7.29.0`. `docs/announcements/v7.29.0.md`: new (D8).
- Order: load `protocol-decisions.md` in full, the issue policy, `implement-plan.md`, the common policy line with the test group (one group, because the old pins fail on the edited text), the map and the ticket sentence, the ADR, then the announcement and the banner. Run the changed file's own check after each group.

## Acceptance Criteria

- AC1 (no baseline rule): `grep -ci baseline ai/policies/ai-policy-issue-management.md ai/procedures/implement-plan.md` prints `0` for both files, and `grep -c 'baseline chore commit' ai/policies/ai-policy-common.md` prints `0`. Proved by those commands and by the new `absent` loop, which fails while the text remains.
- AC2 (one rule across three files): the issue policy, `implement-plan.md`, and the common policy each hold the token `` outside `ai/` ``. Proved by the new `present` loop, which fails when a file lacks the token, and by the new `in_section` check for the issue policy in `### Work-Item Invariants`. The conflict with planning is gone: `grep -c 'before making any change to the files' ai/policies/ai-policy-common.md` prints `0`.
- AC3 (gate and no post-merge commit kept): `grep -c 'confirm the tree is clean' ai/policies/ai-policy-issue-management.md` prints `1`; the new `present` check for `tree is clean` in `implement-plan.md` passes; `grep -c 'Do not make a post-merge commit.' ai/policies/ai-policy-issue-management.md` prints `1`; `grep -c 'plan-only, start-work, or placeholder' ai/policies/ai-policy-issue-management.md` prints `1`. Proved by those commands.
- AC4 (no stale reference): `grep -rniE 'baseline (chore|commit|path)' ai/policies ai/procedures ai/knowledge docs ai-customization.md support-files --exclude-dir=announcements` prints nothing. Announcements and the README banner are history, and they name what was dropped. Proved by that command.
- AC5 (docs-only section agrees): AC1 covers the whole issue policy, so the `### Docs-Only Change` section holds no `baseline`. The implementation review reads the section against D1 for coherence.
- AC6 (ADR): `grep -c '^## 2026-12-14: The baseline chore commit is dropped' design-docs/protocol-decisions.md` prints `1`, and `bash tests/test-docs-links.sh` exits 0 (the index sync). Proved by those commands. The content is judged by the implementation review against D7.
- AC7 (validators and suite): `bash support-files/validate-protocol.sh` prints 8/8, `bash support-files/validate-policy-authoring.sh` exits 0 on each changed policy and procedure, `bash tests/test-common-prose-shape.sh` passes, `markdownlint-cli2` reports 0 issues, `shellcheck tests/test-issue-policy.sh` adds no new finding, and `bash tests/run-all.sh` passes. Proved by those commands.
- AC8 (the new checks can fail): copy the `tests/`, `ai/`, and `support-files/` trees into a temp root. In that copy, restore the sentence "Commit the current planning records, including the plan and ticket, as a baseline chore commit" to the issue policy, and the `absent` loop fails; remove the token from `implement-plan.md`, and the `present` loop fails. Proved by running both mutants and counting `grep -c '^FAIL '`. The `absent` check for the common policy is a regression guard that passes before the edit.
- AC9 (release): the announcement and the README banner link `v7.29.0`, and after the merge `git tag --list v7.29.0` and `gh release view v7.29.0` succeed. Proved by those commands.

## Verification

- After each group, run the changed file's own check (`validate-policy-authoring.sh`, `test-issue-policy.sh`, `test-common-prose-shape.sh`, or `markdownlint-cli2`).
- After the build, run `bash support-files/validate-protocol.sh`, `bash tests/run-all.sh`, `markdownlint-cli2`, and the AC commands once, then the two AC8 mutants.
- Run the checkpoint checker (`bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`) after the checkpoint.
- Run the validator once after the merge.

## Peer Review Log

- Round 1 of 3: CHANGES REQUESTED (review-62; 1 Major, 5 Minor, 3 Suggestions). Fixed: AC4 now excludes announcements, the test and reference counts are corrected, the `in_section` check is added, the AC8 mutants run in a temp root, and D7 records that the old ADR lines stay as history.
- Round 2 of 3: APPROVED (review-63; 0 Critical, 0 Major, 1 Minor, 1 Suggestion). Both notes fixed in AC8.
- Implementation review, round 1 of 3: APPROVED (review-64; 0 Critical, 0 Major, 3 Minor, 2 Suggestions). The three Minor notes were fixed. During the build, AC4 dropped `README.md` from its roots because the approved banner names the change.

## Risks and Rollback

- Rollback: revert the squash commit. No data, script, or schema changes.
- Not covered, by decision: deleting a branch before its merge loses the `ai/` records it carries, and a trunk pull can conflict with dirty `ai/` files. The user decides in either case.
- An unrelated waiting plan or ticket under `ai/` lands in the next ticket's commit. The ticket accepts this.
- Review risk: the common policy is boot-loaded, and one line changes in it. The rest is the issue policy, loaded on demand.
- A wrong carry rule would leave dirty files on the trunk after a run. The terminal gate (tree clean) catches that.

## Close Sequence

- Repo: this repository (`Simple-AI-Workflow`).
- Base ref: `master`.
- Branch: `feature/drop-baseline-chore-commit`, opened after the last baseline commit.
- Merge mode: `direct` (`## Merge Policy`): squash merge, delete the branch, push.
- Ticket: `ai/issues/open/drop-the-baseline-chore-commit-and-carry-dirty-ai-paths.md`, moved to `in-progress/` at preflight and to `closed/` in the branch commit with this plan attached.
- Release: annotated tag `v7.29.0` after the merge, push the tag, publish the GitHub Release after the outbound scrub.
- Baseline: one last baseline chore commit under the current text, with exactly the dirty `ai/` paths at preflight.
- Evidence: the AC commands, the validator 8/8, the suite, the checkpoint checker, the implementation review report, and the post-merge validator run.
