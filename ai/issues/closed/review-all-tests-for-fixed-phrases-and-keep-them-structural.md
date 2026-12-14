Reported: 2026-12-12
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Review all tests and replace fixed-phrase pins with structural checks

Description:

User note (2026-12-12): tests should not pin fixed words or phrases. Where it makes sense, a test checks only the shape or structure of a file, policy, or procedure. Tests must be short, precise, and efficient, and must not add friction, delay, or token use.

Context: v7.22.0 already replaced the sentence pins in `tests/test-issue-policy.sh` (code-review gate) and `tests/test-peer-review-policy.sh`. The review-gate change (v7.27.0) then removed the plan-template pins from `tests/test-issue-policy.sh` and the "Static policy text may assert exact clauses" sentence from `ai-policy-issue-management.md`. The docs-only change (v7.28.0) replaced the whole-sentence approval pin in `tests/test-issue-policy.sh` with a section-token check. The baseline-commit change (v7.29.0) removed the four baseline sentence pins from the same test. Other tests still pin exact sentences, for example `tests/test-common-prose-shape.sh` and the policy fixtures that use `present` with whole sentences.

To discuss with the user before planning:

- Which checks stay: validators, script behavior, fixtures for sync and repair, section and step structure.
- Which pins go: whole sentences, prose words, counts.

Acceptance criteria (to refine):

- No test asserts a whole policy sentence unless the user keeps it on purpose.
- `tests/run-all.sh` passes and runs faster than before.

Related: `ai/issues/closed/cap-review-and-fix-loops-in-shipped-procedures.md`, `ai/issues/closed/remove-documentation-tests-and-count-pins.md`.

---
2026-12-12
User direction (this repository only; tests in end-user repositories are not governed here): the workflow's tests and checks stay simple, efficient, and to the point. They must not pin on prose, and they must not be over-engineered. Avoid shell scripts as tests as much as possible. Open question for the discussion: which scripts move first, and which tests can be deleted instead of rewritten.

---
2026-12-14
Grilling, round 1 (decisions):

- Delete the nine wording-only policy tests (academic, accounting, career, design-docs, Linux, windows, refactoring, thinking-modes, tool-selection). The two validators and the shape tests already check policy structure.
- Keep the eleven behavior tests (sync, backup, restore, path probe, the repair fixtures, the checkpoint checker, and similar) in shell, because they test shell scripts. No rewrite in another language. The PowerShell 7 example in the 2026-12-12 note was an earlier session's addition, not a request, and is removed.

Grilling, round 2 (decisions):

- Shrink `tests/test-protocol-index.sh` (64.5 s of a suite of about 190 s) to one run on the real repo that reports `errors=0` and `conflicts=0`, and one fixture run with a duplicate trigger that must be caught. Keep `support-files/index-protocol.sh`. Retiring the helper stays a separate idea, not filed.
- No release: dev tests only. Squash merge with no tag and no announcement. The commit message and the checkpoint record it.
- User rule (2026-12-14): no test pins a live count, such as the number of procedures, triggers, policies, or files. This repository's tests check structure and behavior only. Planning checks every test for a live count, and asks about any floor in a validator (for example `POLICY_FLOOR=28` in `support-files/validate-protocol.sh`).

Gist: delete the nine wording-only tests; in the sixteen mixed tests drop sentence pins, prose-word pins, and count pins (for example `procedures=19`, `triggers=70`, `POLICY_FLOOR=28`) and keep headings, section order, tokens inside a section, trigger and mode declarations, step names, file existence, and behavior fixtures; keep the eleven behavior tests and the six structure tests in shell. Acceptance: the suite passes, runs faster than the 190 s before, and no test asserts a whole policy sentence.

---
2026-12-14
Plan written (attached below): size M, no release, plan review not required; the user approved it on 2026-12-14. Floor decision: the user chose to delete `POLICY_FLOOR` from `support-files/validate-protocol.sh`.

## Implementation Plan

# Plan: Review all tests for fixed phrases and keep them structural

Max review rounds: 3

## Goal

The dev test suite checks structure and behavior only. Nine wording-only tests are deleted. The sixteen mixed tests lose their sentence pins, prose-word pins, and live-count pins. `tests/test-protocol-index.sh` shrinks to two runs. The `POLICY_FLOOR=28` floor leaves `support-files/validate-protocol.sh`. The suite runs faster than the time measured at the start of the build (80 s). Ticket: `ai/issues/in-progress/review-all-tests-for-fixed-phrases-and-keep-them-structural.md` (AI size estimate `M`, dev tests and one validator line, no policy or procedure text, no release).

## Evidence

Files read in full this session (line counts): the ticket (46), `tests/test-protocol-index.sh` (171), `tests/run-all.sh` (39), `docs/protocol-validation-system.md` (74), `ai-policy-issue-management.md` (218), `ai-policy-codebase-examination.md` (171), `ai-policy-common.md` (719), `ai-policy-meta.md` (218), `ai-customization.md` (74), and the 19 procedures. Read in part, by line range: `support-files/validate-protocol.sh` lines 370 to 400 and `tests/test-team-knowledge.sh` lines 105 to 140, `tests/test-policy-shape.sh` lines 1 to 60, `tests/test-peer-review-policy.sh` lines 40 to 110, `tests/test-codebase-examination.sh` lines 40 to 125.

Assertion inventory, by grep over all 42 scripts (`present`, `absent`, `in_section`, and `grep -qF` against real-tree files): the nine wording-only scripts are almost all `present` and `absent` calls on policy text (15 to 42 calls each). The sixteen mixed scripts keep real behavior or fixtures and carry the pins: `test-issue-policy.sh` (74 helper calls, sentence pins at lines 97 to 101, 163 to 170, 180 to 188, and 273 to 274, prose-word pins at 254 to 269), `test-team-knowledge.sh` (prose and size pins at 59 to 65, 84 to 85, and 92 to 103, plus `procedures=19`, `triggers=70` at line 127, `POLICY_FLOOR=28` at 176, and a duplicate `AGENTS.md` 160-line check at 115), `test-user-settings-repair-fixture.sh` (prose pins at 43 to 49 and 68 to 69, `POLICY_FLOOR=28` at 71), `test-outbound-content-scrub.sh` (sentence pins at 69 to 75), `test-create-handoff.sh` (75, 83), `test-config-resolution.sh` (34, 37, 42 to 45, 48 to 50), `test-state-file-budget.sh` (sentence and old-text pins at 35 to 54), `test-scope-migration.sh` (93, 97 to 98), `test-load-context-boot.sh` (62 to 69), `test-peer-review-policy.sh` and `test-codebase-examination.sh` (prose-word anchors such as `caller`, `pipeline`, `drifted`, `stops after Phase 1`), `test-knowledge-repair-fixture.sh` (prose pins at 264 to 302), `test-triage-prs.sh`, `test-triage-issues.sh`, `test-restore-ai.sh`, and `test-common-boundary.sh` (anchor arrays). Line numbers are from the live files and shift as the build edits them.

Live-count pins found (the user's rule): `procedures=19` and `triggers=70` in `test-team-knowledge.sh` line 127 and `test-refactoring-and-upgrading-policy.sh` line 106, and `POLICY_FLOOR=28` in three tests (`test-team-knowledge.sh` 176, `test-user-settings-repair-fixture.sh` 71, `test-refactoring-and-upgrading-policy.sh` 115). Not live counts, so they stay: the `AGENTS.md` line, word, and byte caps (`test-agents-md-shape.sh` lines 12 to 14, `validate-protocol.sh` line 116), the 16 KB and 15,000-byte bounds, and fixture-built counts (`test-triage-issues.sh` line 129, `test-trigger-rules.sh` line 257). `test-policy-shape.sh` prints counts but asserts none.

Reference search, live files, history excluded (announcements, closed tickets, diaries, review reports, the ADR archive):

- The nine deleted scripts are named only in `docs/protocol-validation-system.md` (lines 53 and 57 to 64), `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` line 58 (`test-thinking-modes-policy.sh`), and `ai/knowledge/tool-selection-and-shell-resolution.md` line 95 (`test-tool-selection.sh`). No validator, `README.md`, or workflow file names them. `run-all.sh` globs `test-*.sh`, so it needs no edit.
- `POLICY_FLOOR` appears in `validate-protocol.sh` lines 380 to 388, the three tests above, and `docs/protocol-validation-system.md` line 22 ("a floor of 28"). No ADR names the floor.
- `docs/protocol-validation-system.md` line 11 says "Verify the 19 procedure modules", a live count in a doc.

Timing: an earlier per-script loop on a loaded machine gave about 190 s in total and 64.5 s for `test-protocol-index.sh`. At the start of the build, on an idle machine, `bash tests/run-all.sh` took 80 s (42 of 42 passed), and the slowest scripts took `test-protocol-index.sh` 29.0 s (it runs the helper on the real workflow tree about ten times), `test-docs-audit.sh` 7.5 s, `test-write-checkpoint-artifacts.sh` 5.8 s, and `test-refactoring-and-upgrading-policy.sh` 5.3 s. The validator passes 8 of 8 on `master` at `3680565`. The before figure for AC7 is the 80 s.

Map: `codebase-skeleton-map-simple-ai-workflow.md` is `Last examined: 2026-12-14`. The freshness check reports changed (commits today touch mapped paths), so the map is an index only.

Closing impact read on this draft: the missed updates it found are the two knowledge-file lines and the two doc lines above, and they are in the Deltas. Each file the plan creates or deletes was checked: nothing new is created except the ADR entry and its index line. Each stripped script is read in full when the build edits it, because the plan fixes the rule and the build picks the lines. Customization rules that apply: the 3-round cap with targeted re-verification, the checkpoint checker after the checkpoint, and the meta policy's ADR rule. The Windows rule does not apply (no `.ps1` change). `## Docs-Only Changes` does not apply (tests and a validator change).

## Depth

Context plus acceptance criteria (size `M`). No HLD or LLD. The change touches no `AGENTS.md`, policy, or procedure, is not `L` or `XL`, and is not architectural, so plan review is not required.

## Context

The ticket was grilled on 2026-12-14 in two rounds, and this plan carries those decisions without reopening them. The floor question was left to planning, and the user chose to delete the floor on 2026-12-14. The v7.26.0 rule applies: no rule for a case that no failure has shown. Not covered, for the user to decide: nothing now catches an accidentally deleted policy file by count (the trigger and reference checks still catch a broken reference).

## Decisions (ADR)

- D1: Delete the nine wording-only tests: `test-academic-policy.sh`, `test-accounting-policy.sh`, `test-career-policy.sh`, `test-design-docs-policy.sh`, `test-linux-policy.sh`, `test-windows-policy.sh`, `test-refactoring-and-upgrading-policy.sh`, `test-thinking-modes-policy.sh`, and `test-tool-selection.sh`. The two validators and the shape tests keep checking structure.
- D2: Strip the sixteen mixed tests listed in the Evidence section. Drop a check when its literal is a whole sentence, a prose word that no contract names, or a live count. Keep a check when its literal is a heading, a section order, a token inside a named section, a trigger or mode declaration, a step name, a path, file existence, or a fixture or behavior result. Keep every behavior test and every structure test untouched unless the inventory finds a pin.
- D3: `tests/test-protocol-index.sh` keeps its helpers and its fixture writer and reduces to two runs: one run of `support-files/index-protocol.sh` on the real repository that reports `errors=0` and `conflicts=0`, and one fixture run with a duplicate trigger that must report `conflicts=1`. The shadowing, reserved-trigger, empty-glob, first-boot, canary, encoding, and missing-validator cases go. `support-files/index-protocol.sh` stays.
- D4: Delete `POLICY_FLOOR` from `support-files/validate-protocol.sh`, with the count and the floor line in the step 6 echo. Step 6 keeps the `READ-ONLY START` and `READ-ONLY END` marker loop and is renamed "Verifying policy markers". The step count stays 8. The user chose this on 2026-12-14 (option B).
- D5: In `test-team-knowledge.sh`, drop the count loop and the duplicate `AGENTS.md` line check, and drop the `POLICY_FLOOR` pin. In `test-user-settings-repair-fixture.sh`, drop the `POLICY_FLOOR` pin.
- D6: Update the four live references: `docs/protocol-validation-system.md` (delete the nine bullets, drop the floor from line 22 and the count from line 11, replace "pins" with "checks" in the bullets of the stripped tests, shorten the protocol-index bullet to its two runs), `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` line 58 (drop `tests/test-thinking-modes-policy.sh`), and `ai/knowledge/tool-selection-and-shell-resolution.md` line 95 (drop the bullet about the deleted test). These are small corrections and not a map refresh. Announcements, closed tickets, and the ADR archive stay as history.
- D7: One ADR entry, "Tests check structure and behavior, never prose or live counts, and the policy floor is removed", with its `ADR-INDEX` line, as the last heading and the last index line. It records the delete list, the keep rule, the validator change (the floor goes), and the not-covered line above. It amends the 2026-12-14 entry on rules for cases that have happened only by reference.
- D8: No release: no tag, no announcement, no banner. Squash merge to `master`. The commit message and the checkpoint record it. The commit type is `test`.
- D9: Final wording of the ADR and the doc edits is set at implementation within these limits: terse Decision, Context, and Consequences prose, no file lists or count tables in the ADR, and no banned word.

## Deltas

- Deleted (D1): the nine scripts under `tests/`.
- Edited (D2, D5): `tests/test-issue-policy.sh`, `tests/test-team-knowledge.sh`, `tests/test-user-settings-repair-fixture.sh`, `tests/test-outbound-content-scrub.sh`, `tests/test-create-handoff.sh`, `tests/test-config-resolution.sh`, `tests/test-state-file-budget.sh`, `tests/test-scope-migration.sh`, `tests/test-load-context-boot.sh`, `tests/test-peer-review-policy.sh`, `tests/test-codebase-examination.sh`, `tests/test-knowledge-repair-fixture.sh`, `tests/test-triage-prs.sh`, `tests/test-triage-issues.sh`, `tests/test-restore-ai.sh`, `tests/test-common-boundary.sh`.
- Rewritten (D3): `tests/test-protocol-index.sh`.
- Edited (D4): `support-files/validate-protocol.sh` step 6 only.
- Edited (D6): `docs/protocol-validation-system.md`, `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`, `ai/knowledge/tool-selection-and-shell-resolution.md`.
- Edited (D7): `design-docs/protocol-decisions.md`, the entry and its index line.
- Order: record the before time with `bash tests/run-all.sh`. Do the validator change with its two test pins (D4 and D5 together, because the pins fail on the new text). Delete the nine scripts, then the doc and knowledge references. Strip the sixteen scripts one at a time, running each script after its own edit. Rewrite the protocol-index test. Write the ADR. Run the full checks once.

## Acceptance Criteria

- AC1 (nine deleted): the nine files do not exist, `bash tests/run-all.sh` passes with 33 scripts, and `grep -rIl 'test-academic-policy\|test-accounting-policy\|test-career-policy\|test-design-docs-policy\|test-linux-policy\|test-windows-policy\|test-refactoring-and-upgrading-policy\|test-thinking-modes-policy\|test-tool-selection' tests support-files docs/protocol-validation-system.md ai/knowledge` prints nothing. Proved by those commands.
- AC2 (no live count pin): `grep -nE 'procedures=[0-9]|triggers=[0-9]|POLICY_FLOOR' tests/*.sh support-files/validate-protocol.sh docs/protocol-validation-system.md` prints only the fixture summary line in `tests/test-trigger-rules.sh` (a two-module fixture, not the live tree). Proved by that command, which prints ten more lines today (live counts, the floor, and the doc line 64) and so fails while a pin remains. The slide-gate "floor" cases in `tests/test-docs-audit.sh` are a rendering threshold, not a policy count, and stay.
- AC3 (floor gone, markers still checked): `grep -c POLICY_FLOOR support-files/validate-protocol.sh` prints `0`, `bash support-files/validate-protocol.sh` reports 8 of 8, and a mutant in a temp copy of the repository (remove `READ-ONLY END` from one policy) makes the validator fail at the marker step. Proved by those commands. The mutant is the check that can fail.
- AC4 (protocol-index test shrunk): `bash tests/test-protocol-index.sh` passes in under 20 s, runs the helper twice, asserts `errors=0` and `conflicts=0` on the real repository, and asserts `conflicts=1` on a duplicate-trigger fixture. Proved by running it and by two mutants in a temp copy: a helper copy that prints `conflicts=0` for the fixture fails the duplicate check, and a real tree with a duplicated trigger fails the real-repository check.
- AC5 (no whole-sentence pin remains): a one-time inventory over `tests/test-*.sh` lists every literal in `present`, `absent`, `in_section`, and `grep -F` calls against real-tree files and flags literals of 4 or more words. The list is empty, except literals that are headings, step names, triggers, or code tokens, and each exception is named in the implementation report. Fixture data under `tests/` is out of scope. Proved by that inventory, which lists the known pins before the build. No permanent test is added for it.
- AC6 (still protective): every script in `tests/` that is not deleted still runs its fixtures or structure checks, `bash tests/test-policy-shape.sh`, `bash tests/test-trigger-rules.sh`, and `bash tests/test-policy-load-paths.sh` pass unedited, and `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` exits 0. Proved by those commands.
- AC7 (faster): `time bash tests/run-all.sh` after the build is lower than the before time recorded at the start of the build (80 s). Proved by the two timed runs.
- AC8 (docs and ADR): `bash tests/test-docs-links.sh` exits 0, `grep -c '^## 2026-12-14: Tests check structure and behavior' design-docs/protocol-decisions.md` prints `1`, and `markdownlint-cli2` reports 0 issues on the changed markdown files. Proved by those commands. The content is judged by the implementation review against D7.
- AC9 (shell hygiene): `shellcheck` on each edited script adds no finding. Proved by `shellcheck` before and after.

## Verification

- Before the first edit: `time bash tests/run-all.sh` and `bash support-files/validate-protocol.sh`, and keep the before figures.
- After each edited script: run that script. After the validator change: run `validate-protocol.sh` and the two scripts that no longer pin the floor.
- After the build: run `bash support-files/validate-protocol.sh`, `time bash tests/run-all.sh`, `markdownlint-cli2` on the changed files, the AC commands, the inventory, and the AC3 and AC4 mutants once.
- Run the checkpoint checker (`bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`) after the checkpoint.
- Run the validator once after the merge.

## Peer Review Log

- Plan review not required: the change touches no `AGENTS.md`, policy, or procedure, the size is `M`, and it is not architectural. The plan was ready and unreviewed. The user approved it on 2026-12-14 ("implement the issue"), after choosing to delete the floor and to keep the sentence-pin check a one-time inventory.
- Implementation review: required for a normal change. Scope includes a validator and docs, so the 3-round cap applies.
- Implementation review, round 1 of 3: CHANGES REQUESTED (review-65; 0 Critical, 2 Major, 7 Minor, 2 Suggestions). Both Major findings were stale descriptions of removed checks in `docs/protocol-validation-system.md` and `ai/knowledge/tool-selection-and-shell-resolution.md`, and are fixed. Of the Minor notes, the stale messages and comments, the validator closing echo, and the `conflicts=1` assertion are fixed. Judged history guards and left dropped, as D2 allows: the absence checks for `Style Sources` and `STEP-DRY-RUN-KNOWLEDGE-REPAIR`, the `ZipFile` anchor, and the bare `knowledge/` pins.
- Implementation review, round 2 of 3: APPROVED (review-66; 0 Critical, 0 Major, 2 Minor, 2 Suggestions). Both Round 1 Major findings are resolved. The reviewer accepted the dropped history guards under D2, and both Suggestions are applied (the ADR wording and the AC9 text). During the build the measured times were 80 s before and 48.6 s after for `bash tests/run-all.sh`, and the sentence-pin inventory found only headings, triggers, step names, code tokens, and fixture data.

## Risks and Rollback

- Rollback: revert the squash commit. No data or schema changes.
- Loss of protection by decision: the deleted tests were the only checks on the wording of nine policies. The validators, the shape tests, and the implementation review stay. The user accepted this on 2026-12-14.
- Loss of protection by decision: nothing now fails on a policy count. A deleted policy file still fails the trigger, reference, and load-path checks when something names it.
- Risk: a stripped test loses a structural check by mistake. The rule in D2 and the AC5 inventory limit this, and each edited script runs after its edit.
- Risk: the protocol-index shrink drops a case that once caught a real bug. The ticket decision accepts it, and the helper is a maintainer tool, not a boot path.
- Another ticket's waiting plan or ticket file under `ai/` lands in this commit. The carry rule accepts this.

## Close Sequence

- Repo: this repository (`Simple-AI-Workflow`).
- Base ref: `master`.
- Branch: `feature/test-cleanup-structural-checks`, opened with the dirty `ai/` paths in place. No baseline commit.
- Merge mode: `direct` (`## Merge Policy`): squash merge, delete the branch, push.
- Ticket: `ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md`, moved to `in-progress/` at preflight and to `closed/` in the branch commit with this plan attached.
- Release: none. No tag, no announcement, no banner.
- Evidence: the AC commands, the validator 8 of 8, the two timed suite runs, the checkpoint checker, the implementation review report, and the post-merge validator run.
