Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Read the live files before the first grilling question and again before the plan, so plans stop missing current facts

Description:

Problem: while writing a plan, the AI often finds a conflict or a fact it missed during grilling. The first plan review of a recent repair plan had 2 Critical and 21 Major findings. By a judgment read of that report (one ticket only, confirm on more reports): about 11 were mechanism edge cases, 7 were missed facts about the current state, 4 were weak acceptance criteria, and 1 was a wrong number. End users likely hit the same, then spend three review rounds.

Parent: `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14). Ship this ticket first: the gate narrowing in the sibling ticket lowers review strictness, and this ticket is the quality lever that replaces it.

Decisions (settled in grilling):

- A full codebase examination before every grilling is not mandatory: no relevance filter before the topic is known, a summary loses the exact lines, it goes stale in a long session, it fills the context early, and it does not fit a large end-user codebase.
- Before round 1, read in full the files the ticket names and the files a reference search finds for the same concept. Each question cites the fact it rests on.
- During grilling, for any new stateful mechanism ask the interrupted, second-run, shrink, and legacy or empty cases.
- Closing impact read: before every plan that gets a plan review (any `AGENTS.md`, policy, or procedure change, L/XL, architectural), whether or not a grilling happened, read every file the decisions change plus the reference-search results, list contradictions and missed required updates, and ask the user only those. Write one line when there are none. It also checks that each acceptance criterion can fail, re-reads the plan after the last edit, and states whether each customization rule applies.
- The codebase map is an index for finding where to look. Facts always come from reading the live files in full, and a reference search runs beside the map.
- No map and the change is M, L, or XL on code or protocol: build one (ask once, because it creates a file). Skip the build for S and docs-only changes. A map that exists is always read, even for S, after the freshness check.
- Freshness has two outcomes and no numeric thresholds. Fresh: no change in git history since `Last examined` and no uncommitted change in mapped areas; read the map. Changed: refresh incrementally, bounded by the changes, and also update the directory map and entrypoints sections when a top-level path or a build or CI file changed.
- With no git history, compare file modification times: any file in the mapped areas newer than the map file counts as changed.
- Refresh lazily at the next grilling or plan, not at every commit or checkpoint.
- The rule lives in `ai/policies/ai-policy-thinking-modes.md` (`## Grilling`) so ticket planning and ad hoc grilling share it; `ai/procedures/manage-issues.md` `STEP-PLAN` points to it. It extends the existing map check in `ai-policy-issue-management.md` (`### Ticket Content`) instead of adding a new ceremony.
- Consider dropping volatile counts and line numbers from the map shape in `ai/policies/ai-policy-codebase-examination.md`; a map dated 4 days earlier listed 28 policies when the tree had 29.

Acceptance criteria:

- The grilling policy states the evidence read before round 1, the state questions, and the closing impact read, with the run condition above.
- The freshness rule has exactly two outcomes and covers the no-git case.
- The map-build rule states the size gate and the single approval question.
- Any new check tests structure, not prose.
- No net increase in steps per run: the closing impact read replaces the late discovery work that plan review rounds do today.

Related: `ai/policies/ai-policy-codebase-examination.md`, `ai/procedures/examine-codebase.md`, `ai/policies/ai-policy-thinking-modes.md`, `ai/procedures/manage-issues.md`, `ai/policies/ai-policy-issue-management.md`, `ai/issues/open/plans-detailed-enough-for-a-weaker-model-to-implement.md`.

---
2026-12-14
Plan attached below. It was size M, a protocol-rule change, released as MINOR `v7.25.0`. It splits the rule ownership between the grilling policy (evidence read, state questions), the issue-management policy (map build gate, closing impact read run on the draft plan before plan review), and the examination policy (`## Freshness Check`). The map-shape counts idea stays open and out of the plan.

2026-12-14 (decision change during implementation)
The freshness decision above changed after repeated review rounds. The check never writes a map. A changed map gets a warning and an offer to rebuild it with `codebase refresh`, and the existing map stays in use as an index. All four examination triggers rebuild the map with a fresh examination that overwrites the map file. There is no incremental refresh. The user chose this on 2026-12-14.

## Implementation Plan

# Plan: Read the live files before the first grilling question and before plan review

Max review rounds: 3

## Goal

Stop plans from missing current facts. Grilling reads the live files before round 1 and asks state questions for a new stateful mechanism. Every plan that gets a plan review passes a closing impact read first. The codebase map is an index with two freshness outcomes. Ticket: `ai/issues/open/read-live-files-before-grilling-and-before-the-plan.md` (size M, protocol-rule change, MINOR release `v7.25.0`).

## Evidence

Files read in full this session (line counts): `ai-policy-thinking-modes.md` (73), `ai-policy-issue-management.md` (172), `ai-policy-codebase-examination.md` (117), `ai-policy-code-review.md` (183), `ai-policy-design-docs.md` (172), `manage-issues.md` (18), `examine-codebase.md` (15), `implement-plan.md` (13), `write-checkpoint.md` (78), `release-practices.md` (76), `protocol-decisions.md` (795), `policy-loading-contract.md` (54), `docs/codebase-examination-guide.md` (123), and the tests `test-thinking-modes-policy.sh` (98), `test-codebase-examination.sh` (164), `test-issue-policy.sh` (295), `test-policy-load-paths.sh` (228), `test-protocol-references.sh` (160). The map `codebase-skeleton-map-simple-ai-workflow.md` was refreshed today (`Last examined: 2026-12-14`).

Baseline before any edit (measured): the authoring validator passes on the five protocol files; `test-protocol-references.sh`, `test-docs-links.sh`, `test-thinking-modes-policy.sh`, `test-codebase-examination.sh`, and `test-issue-policy.sh` all pass. `manage-issues.md` holds 6 steps: TICKET, SCRUB-OUTBOUND, POST-TICKET, PLAN, REVIEW-PLAN, STOP.

Closing impact read on the draft, then plan reviews (`ai/code-review-reports/2026-12-14_10-52_review-29.md` round 1: 1 Critical and 19 Major; `..._11-00_review-30.md` round 2: 13 Major), all addressed in this revision. Findings of record:

- The closing impact read runs even when no grilling happens, so its rules cannot live only in the grilling policy. The mechanics live in the examination policy, the owner of the map (D1).
- `ai-policy-thinking-modes.md` is `Mode: trigger` and `ai-policy-codebase-examination.md` is `Mode: procedure`, `Load in: examine-codebase`. The loading contract lets a procedure load a policy explicitly, and the refactoring policy already says "Load `ai-policy-codebase-examination.md` when ..." (precedent). Both callers need an explicit load bullet.
- The examination policy's scope covers only a codebase larger than the context window. The new sections apply to a map of any size, so the scope changes (D1).
- `test-protocol-references.sh` forbids hardcoded `ai/policies/ai-policy-*.md` paths in live protocol files, requires every `STEP-` reference to resolve, and requires a quoted `TIER READ-FIRST-RULES "<label>"` to match a bold bullet in `AGENTS.md`. `**Boot Scan Exclusions**` exists there.
- The old staleness wording sits in three live places: the Phase 1 bullet in the examination policy, `STEP-RESOLVE-EXAMINATION-MODE` in `examine-codebase.md` (with "current or drifted" and "drifted nested maps"), and docs (`codebase-examination-guide.md` section 3 item 4, `workflow-guide.md` near line 504). `docs/announcements/v7.18.0.md` is history and stays.
- The two explicit triggers differed before this change: `codebase refresh` updated the map in place and `examine this codebase` offered an incremental refresh or a fresh examination. D5 makes all four triggers rebuild the map with a fresh examination.
- The common policy asks for approval before side effects and pauses an Inquiry before modifying any file. D5 therefore has the freshness check never write a map, and leaves every rebuild to the user's explicit trigger.
- `.gitignore` ignores `ai/secrets/`, `ai/code-review-reports/`, and `ai/artifacts/`; the end-user example ignores `ai/` as a whole. So an evidence search that skips git-ignored files must still include `ai/plans/` (D7), and review reports stay local, outside the baseline commit.
- `ai-policy-issue-management.md` `### Ticket Content` and the triage policies read a map when filing or triaging, with no freshness check. They are out of scope (D6).
- The ADR `2026-12-08: Codebase examination uses fixed-shape per-repo maps...` names "recent-change staleness"; the new ADR amends it. `protocol-decisions.md` is 60,914 bytes, about 10 KB over its 50 KB soft target; the new entry adds about 1.8 KB (estimate). Archiving is out of scope.
- No boot-loaded protocol file changes: `AGENTS.md`, `ai-policy-common.md`, `ai-policy-meta.md` (the active expertise), and `load-context.md` stay untouched. State files change only through the checkpoint.
- The Pre-Work Gate (common policy, items 1 and 3) already asks for scope discovery and shared understanding. The new rules cite it and do not restate it.
- The plan template asks for a behavioral assertion per criterion, while the 2026-12-12 ADR says policy tests check sections and tokens, not sentences. The criteria use executable section, order, and section-scoped token checks plus validators.
- The authoring standard says to rewrite every touched policy section. The plan rewrites each whole touched section and leaves `### Plan` untouched on purpose.
- Slides are not edited, by the user's standing instruction. No end-user PowerShell script changes, so no `win11` check applies.

## Depth

Context plus acceptance criteria (size `S` or `M`). No HLD or LLD.

## Context

- The parent ticket was grilled in 4 rounds and split; this is child ticket A and ships first. The decisions are settled in the ticket; this plan carries them and the choices below.
- Three behaviors: an evidence read before round 1, state questions for a new stateful mechanism, and a closing impact read on the draft plan before plan review.
- Map rules: an index only; two advisory freshness outcomes; a warning and an offer to rebuild when changed, never an automatic rewrite; a build gate for `M`, `L`, and `XL` tickets.

## Decisions (ADR)

- D1: Ownership. `ai-policy-codebase-examination.md` owns the mechanics in two new sections, `## Evidence Read` and `## Freshness Check`, and widens its scope so they apply to a map of any size. `ai-policy-thinking-modes.md` `## Grilling` owns the grilling behaviors (run the evidence read before round 1, cite the fact behind each question, ask the state questions). `ai-policy-issue-management.md` owns plan-time use in a new `### Evidence Reads` subsection (map build gate, closing impact read). `manage-issues.md` `STEP-PLAN` loads the examination policy and names both reads; it gains no step. Each rule has one owner and the others cite it by policy and heading.
- D2: Reads. The evidence read (before round 1) reads in full each file the ticket or topic names, and each live file that a reference search finds for the same names, paths, keys, and triggers. The closing impact read runs on the draft plan, after the decisions are written and before plan review, for every plan that gets a plan review. It applies the same reads to every existing file the plan's `## Deltas` change. For a file the plan creates, it checks that the file does not exist yet and reads its nearest existing sibling for the format (for the announcement, the previous release's announcement). It lists contradictions and missed required updates, asks the user only those, writes one line in `## Evidence` when there are none, checks that each acceptance criterion can fail, and states whether each customization rule applies. The re-read of the whole plan repeats after every later edit to the plan, including edits that fix review findings, before the re-review.
- D3: Freshness is advisory and has two outcomes. A stale map can only weaken the index, because every fact comes from the live files and the reference search runs beside the map. Report changed when any of these holds: (a) `Last examined` is unreadable; (b) a commit since the `Last examined` date touches a mapped path; (c) the live top-level paths or the build and CI entrypoint files differ from what the map lists. Without git history, compare the modification times of the mapped files with the map file. Report fresh otherwise. Mapped paths are the paths named in `### Directory Map` and `### Build, Test, and CI Entrypoints`. The check ignores the map file itself and every path the Boot Scan Exclusions exclude, so it never reads `ai/secrets/`.
- D4: The check is a guess, not a proof, and the plan does not try to cover every case (a same-day clone or branch switch, a deletion below the top level without git history, a copied tree, unreliable file times). The AI helps the user decide when a map looks out of date.
- D5: The check never writes a map. On changed, the AI tells the user that the map may be out of date, asks whether to rebuild it with `codebase refresh`, and continues with the existing map as an index while the user decides. The decision follows repeated implementation review rounds in which every automatic rebuild or incremental refresh rule produced new edge cases, and the user chose "warn, don't rewrite" on 2026-12-14. All four explicit triggers (`codebase refresh`, `refresh codebase map`, `examine this codebase`, `codebase examination`) rebuild the target map with a fresh examination that overwrites the map file. With no repo qualifier in a multi-repo root, `codebase refresh` rebuilds the nested maps that the check reports changed. A build of a missing map for a ticket still asks once (D8).
- D6: A multi-repository workspace runs the check for each map the task touches, against that map's own root. The map reads in `### Ticket Content` (filing) and the triage policies stay unchanged: they spot resolved work next to trunk history and take no fact from the map.
- D7: The reference search excludes what the Boot Scan Exclusions exclude, except `ai/plans/` (an active plan can conflict with the new one); it also excludes `.git/`, `node_modules`, `vendor`, `dist`, `build`, and git-ignored files outside `ai/`. It uses the built-in search and read tools. The policy names the `Boot Scan Exclusions` rule in `AGENTS.md` instead of repeating the list.
- D8: Build a missing map only when the ticket is `M`, `L`, or `XL` and changes code, infrastructure, or protocol files (`AGENTS.md`, a policy, or a procedure), and ask once before the build because it creates a file. Use the AI estimate when `Size` is `Human-to-decide`. A declined build, an `S` ticket, and ad hoc grilling with no ticket continue without a map and record "no map" in `## Evidence`. An existing map is read for every plan and every grilling after the freshness check.
- D9: Tests check sections, order, and tokens, not sentences (ADR 2026-12-12). Token checks run inside the owning section. Additions go into the three existing test scripts, with one small section helper per script. No new test script.
- D10: `v7.25.0`, MINOR. One new ADR entry titled "Grilling and planning read the live files first, and map freshness has two outcomes" that amends the 2026-12-08 entry. No end-user sync is needed: the files load from the workflow clone.
- D11: The tests prove placement and loading only (a heading, its order, and a token inside its section). They do not check the words of a rule, because the user chose on 2026-12-14 to add no word checks for rule content, in line with the 2026-12-12 ADR. The implementation review confirms the content of the evidence-read, citation, state-question, and closing-read rules against D1, D2, and the Deltas.

## Deltas

- `ai/policies/ai-policy-codebase-examination.md`: rewrite the whole `## Scope` section and widen it (D1). Add `## Evidence Read` and `## Freshness Check` after `## Mandatory Workflow` and before `## Safety Net` (D2 to D8). Rewrite the whole `### Phase 1: Map` subsection to one action per bullet, replacing the staleness bullet with a pointer to `## Freshness Check` and keeping every test anchor and the fixed-shape block. Rewrite `## References` to add the explicit loaders. Replace the incremental update in Phase 1 and Phase 4 with a fresh build that overwrites the map file (D5). No map content change.
- `ai/policies/ai-policy-thinking-modes.md`: rewrite the whole `## Grilling` section to one action per bullet, adding the evidence read before round 1 as the examination policy defines it, the explicit load of the examination policy, the cited fact behind each question, and the state questions for a stateful mechanism (a rule that keeps a record between runs) covering the interrupted, second-run, shrinking, and legacy or empty cases. Rewrite `## References` to add the examination policy. Keep the heading and every existing rule.
- `ai/policies/ai-policy-issue-management.md`: add `### Evidence Reads` after the `### Plan Template` paragraph and before `### Work-Item Invariants`, holding the build gate (D8), the closing impact read (D2), and the pointers to `## Evidence Read` and `## Freshness Check`. Leave `### Plan` untouched.
- `ai/procedures/examine-codebase.md`: in `STEP-RESOLVE-EXAMINATION-MODE`, replace the comparison clause with the pointer to `## Freshness Check`, and replace "current or drifted" and "drifted nested maps" with "fresh or changed". Keep the `Last examined` token. Make all four triggers run the same fresh examination (D5).
- `ai/procedures/manage-issues.md`: in `STEP-PLAN`, load `ai-policy-codebase-examination.md`, name the evidence read before the gap analysis, and name the closing impact read before `STEP-REVIEW-PLAN`. Add no step.
- `tests/test-codebase-examination.sh`: add the headings `## Evidence Read` and `## Freshness Check`, the order `## Mandatory Workflow`, `## Evidence Read`, `## Freshness Check`, `## Safety Net`, the token `Boot Scan Exclusions` inside `## Freshness Check`, the token `Freshness Check` in the procedure, and an absent-token check for `drifted` in both files.
- `tests/test-issue-policy.sh`: add the `### Evidence Reads` line check, the order `### Plan Template`, `### Evidence Reads`, `### Work-Item Invariants`, the tokens `ai-policy-codebase-examination.md` and `Freshness Check` inside `### Evidence Reads`, and the tokens `Evidence Reads` and `ai-policy-codebase-examination.md` inside the `STEP-PLAN` line of `manage-issues.md`.
- `tests/test-thinking-modes-policy.sh`: add the tokens `ai-policy-codebase-examination.md` and `Evidence Read` inside `## Grilling`.
- `docs/codebase-examination-guide.md`: replace section 3 item 4 with the two outcomes and the advisory rule, and add a short section on how grilling and planning read the map.
- `docs/workflow-guide.md`: add the evidence read to the grilling paragraph and the two outcomes to the examination paragraph.
- `README.md`: update the banner to `v7.25.0`.
- `docs/announcements/v7.25.0.md`: new, drafted in a temp file and written only after the user approves the text.
- `design-docs/protocol-decisions.md`: add the one entry as the last heading and its `ADR-INDEX` line as the last index line.
- Order: examination policy, thinking-modes policy, issue-management policy, procedures, tests, docs, ADR, announcement and banner. Run the changed file's own check after each group.

## Acceptance Criteria

- AC1 (grilling policy): `## Grilling` runs the evidence read, loads the examination policy, cites facts, and asks the state questions. Assertion: the new section-scoped token checks for `ai-policy-codebase-examination.md` and `Evidence Read` inside `## Grilling` in `test-thinking-modes-policy.sh` pass and fail when either is removed from that section; the authoring validator exits 0 on the policy; the `## Grilling` heading check still passes. The content of the evidence-read, citation, and state-question rules is judged by the implementation review against D1, D2, and the Deltas (D11).
- AC2 (issue-management policy): `### Evidence Reads` sits between `### Plan Template` and `### Work-Item Invariants` and points to the examination policy. Assertion: the new line check, order check, and section-scoped token checks in `test-issue-policy.sh` pass and fail when the heading is removed or moved or the tokens leave the section.
- AC3 (examination policy): `## Evidence Read` and `## Freshness Check` sit between `## Mandatory Workflow` and `## Safety Net`, and `## Freshness Check` names the boot exclusions. Assertion: the new heading, order, and section-scoped `Boot Scan Exclusions` checks in `test-codebase-examination.sh` pass and fail when a section is removed or moved; the authoring validator exits 0; every existing anchor still passes.
- AC4 (procedure and old vocabulary): the examination procedure points to the policy section, and the old words are gone. Assertion: the `Freshness Check` token check passes for `examine-codebase.md`; the `drifted` absent-token check passes for the policy and the procedure; the `Last examined` anchors still pass.
- AC5 (planning procedure): `STEP-PLAN` names the reads and loads the examination policy. Assertion: the section-scoped token checks pass for the `STEP-PLAN` line of `manage-issues.md`; the sorted `STEP-` names in `manage-issues.md` still equal the six baseline names. That both reads are named in the right order is judged by the implementation review (D11).
- AC6 (references): no hardcoded policy path, unresolved step, procedure, or item reference, or unresolved quoted tier label, and every policy named in a procedure exists. Assertion: `bash tests/test-protocol-references.sh` and `bash tests/test-policy-load-paths.sh` exit 0.
- AC7 (ADR): the new entry and its index line exist and the index stays in sync. Assertion: the new title appears exactly twice in `protocol-decisions.md` (heading and index line), and `bash tests/test-docs-links.sh` exits 0.
- AC8 (docs): docs and announcement lint clean and link-check clean. Assertion: `markdownlint-cli2` reports 0 issues on every changed and new markdown file, and `bash tests/test-docs-links.sh` exits 0 including the banner link to the announcement.
- AC9 (no boot cost): no boot-loaded protocol file changed. Assertion: the branch diff against `master` names none of `AGENTS.md`, `ai-policy-common.md`, `ai-policy-meta.md`, and `load-context.md`.
- AC10 (nothing else broke): `bash support-files/validate-protocol.sh` passes 8/8, and `bash tests/run-all.sh` passes every script.

## Verification

- After each delta group, run the authoring validator on the changed policy or procedure and the matching test script.
- Exercise the described freshness checks once on a throwaway repository under a temporary directory: a clean tree, a new commit, an uncommitted edit, a new top-level directory, a shallow clone, and a map with no date. Record each outcome in the implementation review. This checks that the queries behave as the rules describe; it adds no test script.
- Scenario walk-through in the implementation review: ad hoc grilling with an existing map, a declined build, a nested map in a multi-repository workspace, and a changed map that the user declines to rebuild.
- Once the fixes converge, before the commit: `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh` on the five protocol files, `bash tests/test-protocol-references.sh`, `bash tests/test-docs-links.sh`, `markdownlint-cli2` on changed and new markdown, `shellcheck` on the three edited test scripts, and one `bash tests/run-all.sh`.
- After the checkpoint and before the commit: `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`.
- After the merge: `bash support-files/validate-protocol.sh` only, as the release checklist requires. This second validator run has a different purpose than the pre-commit run: it confirms the merged trunk. The user explicitly allowed this one exception to the run-once customization rule on 2026-12-14; a Level 1 instruction can authorize an exception to a Level 3 rule.
- Linux only. No Windows check: no end-user PowerShell script changes.

## Peer Review Log

- Round 1 of 3: CHANGES REQUESTED, 1 Critical and 19 Major (`ai/code-review-reports/2026-12-14_10-52_review-29.md`). Addressed in the second draft.
- Round 2 of 3: CHANGES REQUESTED, 13 Major (`ai/code-review-reports/2026-12-14_11-00_review-30.md`). Addressed in this draft: active plans and git-ignore (D7), same-day, clone, uncommitted, and interrupted cases (D3, D5), refresh authority (D5), trigger paths (D5), pre-grilling inputs (D2), D6 and D8 wording, section-scoped assertions (AC1 to AC5), whole-section migration (Deltas), the validator exception (Verification), AC9 scope, and the local review reports (Close Sequence).
- Round 3 of 3: CHANGES REQUESTED, 5 Major (`ai/code-review-reports/2026-12-14_11-05_review-31.md`); 8 of 13 round-2 findings resolved. The cap is reached; the plan is not approved. Open: assertions for fact citations, state questions, and both named reads; the authority for the second validator run; the `in progress` sentinel against the normative map shape; an empty map against the knowledge header rule; the check for files the plan creates. A stuck report went to the user.
- Count restarted by the user on 2026-12-14 for one round. Fixes made for the five open findings: word checks declined by the user's decision (D11); the second validator run allowed by the user (Verification); the temporary `in progress` value permitted and the header checked before any write (D5 at that time; replaced on 2026-12-14 by "warn, don't rewrite"); new files get an existence check and a sibling read (D2).
- Round 1 of 3 (count restarted by the user on 2026-12-14): CHANGES REQUESTED, 1 Major (`ai/code-review-reports/2026-12-14_12-09_review-32.md`); all five review-31 findings resolved. The one Major, a wording gap (the content review pointed to D2 but the requirements sit in D1, D2, and the Deltas), was fixed in D11 and AC1 after the report. No re-review ran; the allowed round has ended and the user decides.
- Round 1 of 3 (count restarted by the user on 2026-12-14, second restart): APPROVED (`ai/code-review-reports/2026-12-14_12-13_review-33.md`). The review-32 finding is resolved and no new defect was found.

## Risks and Rollback

- The rules are text for the AI. No script can prove the AI follows them. The implementation review checks each decision against the text, and a later sample of plans shows whether findings per round fall (the parent's follow-up).
- The evidence read adds reads at the start of grilling. The expected saving is fewer review rounds; this is not measured yet.
- The freshness outcome is advisory (D3) and is a guess, not a proof (D4). The harm of a wrong guess is a weaker index, never a wrong fact.
- The check never writes a map, so no knowledge file changes without the user's explicit trigger. A user who ignores the warning keeps working with an older index.
- The map reads in `### Ticket Content` and the triage policies have no freshness check (D6).
- `protocol-decisions.md` stays about 10 KB over its soft target and grows by about 1.8 KB.
- Rollback: revert the squash commit on `master` and publish a patch release that restores the old behavior. The tag `v7.25.0` stays as history. No data or state file is migrated, so nothing else needs undoing.

## Close Sequence

- Repo: the project root (this repository). Base ref: `master`. Branch: `feature/read-live-files-before-grilling`. Merge mode: `direct` (`## Merge Policy` in `ai-customization.md`), squash merge, delete the branch, push `master`.
- Baseline: the baseline chore commit on `master` before the branch opens. Path list: every dirty tracked or untracked path under `ai/` that git reports at preflight; none outside `ai/`. Review reports are git-ignored, stay local, and are not in the baseline. Known at plan time: this plan, the four child tickets, the closed parent ticket and the deleted open copy, the edits to `plans-detailed-enough-for-a-weaker-model-to-implement.md` and `investigate-token-usage-increase-over-recent-releases.md`, `codebase-skeleton-map-simple-ai-workflow.md`, the three state files, and the 2026-12-13 and 2026-12-14 diaries.
- Ticket: `ai/issues/open/read-live-files-before-grilling-and-before-the-plan.md` moves to `ai/issues/closed/` in the branch commit with this plan attached under `## Implementation Plan`, and the plan file is deleted.
- Review: implementation peer review under the blocking review gate and the 3-round cap before the commit.
- Release: `v7.25.0`. Draft the announcement, the banner text, and the GitHub release body in a temp file, show the user the exact draft, and write the final files and publish only after approval. Tag after the merge on `master`, push `master` and the tag, and publish the GitHub Release.
- Checkpoint on the branch before the commit. No post-merge commits.
- Evidence of done: the terminal gate (branch at least one commit ahead of `master`, clean tree), `validate-protocol.sh` 8/8 after the merge, and the tag and the GitHub Release exist.
