Reported: 2026-11-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: L for design and pilot; XL as a full program)
Label:
URL:
Summary: Verify procedure behavior through TDD or spec-driven acceptance tests, then extend to the whole protocol

Description:

Problem: the protocol is verified for shape, not behavior. The validators, the reference test, and the trigger fixture prove that modules are well-formed and that the trigger namespace is sound. Nothing proves that following a procedure produces its intended artifacts: state-file writes, header and size rules, diary appends, ticket transitions, dispatch choices, the recovery refusal to read state files, and failure handling. A change can pass every check and still alter behavior silently. "If you cannot verify it, do not ship it" is not satisfiable for most procedures today.

Idea: drive procedure behavior through TDD or spec-driven development. Specify the observable contract of a procedure, write a failing acceptance scenario, then change the procedure until the scenario passes.

Proposed direction (to mature):

- Treat a procedure's observable contract as its spec: trigger and inputs, preconditions, side effects, postconditions, invariants, and failure modes.
- Test behavior with scenario fixtures. Run a procedure against a throwaway fixture project with a workflow clone, then assert on artifacts, not prose. Assert canonical headers, ordering, sizes, required sections, ticket moves, dispatch decisions, and refusal paths.
- Keep the runtime script-free. Dev-time tests live at the project-root `/tests/`. The `support-files/` directory stays thin: validators, sync scripts, and other dev tooling only, with no tests. (Delivered: test scripts moved to `/tests/`.)
- Extend the existing fixture pattern; `tests/test-trigger-rules.sh` is the precedent.
- Pilot procedures with observable artifacts (`WRITE-CHECKPOINT` delivered in the slim pilot; `MANAGE-ISSUES` and `POST-COMPACTION-RECOVERY` deferred pending the 2027-01-10 review).

Scope expansion (2026-11-13, human decision):

- Goal: bring the whole protocol under spec-driven development, slowly and in steps, not in one pass.
- Tests live at the project-root `/tests/`. (Delivered.)
- Specs live under `design-docs/specs/`, alongside the design documents they describe (`spec-template.md` and `policy-loading-contract.md` delivered).
- `support-files/` stays thin and minimal: as few files as possible, and no tests. (Delivered.)
- Specs are read-only to the AI during implementation. The AI must not weaken or rewrite a test or spec to make it pass. See the child ticket for the protection mechanism.
- Every protocol change names the failing test it will make pass (red first). A smoke subset runs per change; the full suite runs before a release tag.
- Testability split: mechanical invariants gate every change; behavioral scenarios use fixtures; judgment stays with peer review. Do not assert prose.
- Phases:
  1. Inventory the existing invariants and map each to a test.
  2. Cover state-file headers and chronology, issue schema, handoff validity (`tests/test-create-handoff.sh` delivered), scrub fixtures, and ADR per change.
  3. Add behavioral fixtures for dispatch and refusal.
  4. Add protected-path enforcement.
  5. Require a failing test in every protocol-change plan.
- Risks: brittle prose tests, the AI optimizing the checker (Goodhart), spec drift away from the policy, and cost per change. Mitigate with structure-level assertions, a link from each spec to the policy section it guards, a fast smoke subset, and a sanctioned spec-change path.

Open questions resolved during 2026-12-10 grilling (slim scope):

- Specs live in `design-docs/specs/` using the 6-section template (`spec-template.md`), one spec per procedure or policy section linked via `## Source Anchor`.
- Gate is an LLM-free deterministic post-condition checker under `tests/` (with good trees, known-bad mutants, and `--range`/`--live` git modes); live LLM replay moves to a deferred manual smoke.
- Verification classes: mechanical artifact invariants to checkers, instruction-following transcript properties to deferred live-replay smoke, judgment to peer review; no test asserts prose.
- Red-first rule for the pilot lives in dev-only `ai-customization.md`, with a 2027-01-10 catch-and-waiver review before filing any phase 2-5 or smoke child tickets.

Scope: this ticket covers the design and slim pilot (`WRITE-CHECKPOINT` artifact spec and checker), not a rewrite of all procedures. Expansion waits for the 2027-01-10 review.

Related: `ai/issues/open/protected-specification-paths-and-spec-change-approval.md`, `ai/issues/closed/protocol-design-docs.md`, `design-docs/protocol-decisions.md`, `tests/test-trigger-rules.sh`, `design-docs/specs/spec-template.md`.

---
2026-11-13
The `/tests/` structural move is delivered as step 0 of `ai/plans/outbound-content-scrub-implementation-plan.md`. The phases below start from the new layout. This ticket still owns the test strategy, the protected-spec mechanism, and the phased coverage.

---
2026-11-13
The handoff validity fixture is delivered as part of the handoff work at `tests/test-create-handoff.sh`, which covers a phase 2 item. The phases below start with the handoff fixture in place.

---

2026-11-19
Backlog sweep: the `/tests/` move and the handoff fixture are delivered. The precedent is `tests/test-trigger-rules.sh`. This ticket now owns the test strategy, the protected-spec mechanism, and the phased coverage.

---

2026-12-10
Grilled in nine decisions and planned (Plan attached below.). After a ceremony and cost review the user chose the slim scope: one `WRITE-CHECKPOINT` pilot with an LLM-free checker, a git-range check of real checkpoints, a dev-only red-first rule in `ai-customization.md`, and a 2027-01-10 review where the user decides to keep, expand, or retire the checker. Implemented on `test/write-checkpoint-artifact-checker`: added `design-docs/specs/write-checkpoint-artifacts.md`, `tests/test-write-checkpoint-artifacts.sh` (59/59 passing controls, mutants, waivers, spec-ID check, and `--live`/`--range` git checks; 83-commit replay 53 passed, 30 verified historical defects, 0 checker errors), dev rule in `ai-customization.md` (with user-approved D12 `CK-01` bulleted-archive fix), ADR entry and `ADR-INDEX`, docs/slide updates (`42 tests`, rebuilt HTML), skeleton map update, and `protected-specification-paths-and-spec-change-approval.md` update. Passed `tests/run-all.sh` (`42/42`), `validate-protocol.sh` (`8/8`), `audit-slides.sh` (`93/0`), `shellcheck`, `markdownlint-cli2` (`0`), and implementation peer review (`2026-12-10_12-09_review-30.md` **APPROVED**; `win11` Windows Git Bash `core.autocrlf=true` reported `not verified`). Plan attached below.

## Implementation Plan

```markdown
# Plan: WRITE-CHECKPOINT artifact spec and checker (slim TDD verification pilot)

## Goal

- Deliver the slim pilot of `ai/issues/open/protocol-procedure-tdd-spec-driven-verification.md`: one acceptance spec and one LLM-free checker for the files PROCEDURE WRITE-CHECKPOINT leaves behind.
- Run the same checker on real checkpoints through a git-range mode, so the check covers what the AI actually wrote at no token cost.
- Add a dev-only rule in `ai-customization.md` (red-first, the live check after each checkpoint, and a dated review); change no policy, procedure, or trigger.

## Evidence

- Sources read in full: the ticket; `ai/issues/open/protected-specification-paths-and-spec-change-approval.md`; `ai/procedures/write-checkpoint.md` (78 lines); `ai/procedures/repair-state-files.md`; `ai/procedures/manage-issues.md`; `ai/procedures/post-compaction-recovery.md`; `design-docs/specs/spec-template.md` (28 lines); `design-docs/specs/policy-loading-contract.md` (54 lines); `tests/run-all.sh`; `ai/knowledge/release-practices.md`; `ai-customization.md`.
- Duplicate scan: 4 open local tickets, none in progress, `gh issue list --state open` returned nothing upstream; no open ticket covers a checkpoint checker. Trunk history shows no earlier checkpoint artifact test (`tests/test-state-file-budget.sh` pins policy text only).
- Existing coverage: `support-files/validate-protocol.sh` (`check_state_file_header`, `check_diary_title`) already checks the canonical header, the one blank line after it, and the diary H1 on live state. A search of `tests/` and `support-files/` for `chronolog`, `append-only`, `older than 14`, and `ticked` found no match, so entry order, the 14-day window, append-only history, ticked items, and the 300-character cap have no mechanical check today.
- Real drift: `ai/state/progress.md` holds 4 backticked commit hashes (`adc1cea`, `351e14b`, `6c08165`, `6d9abb1`) although the procedure says state files never record a hash; `git log -S` shows the commits that introduced them are `351e14b`, `e6e4874`, `2e339cc`, and `16270a9`.
- Repair is a legitimate second writer: `ai/procedures/repair-state-files.md` may normalize a BOM and CRLF, replace a header, correct the diary title date, reorder entries, batch-archive entries older than 14 days to the diary, and condense items. The checker therefore validates what both writers must satisfy and never assumes a checkpoint is the only transition; `write-checkpoint.md` also allows an item that cannot be condensed to stay (`not condensable`), and that report is chat-only.
- Real history: `git log --format=%h 98ac89f^..HEAD -- ai/state/progress.md` lists 82 commits today (the first is `98ac89f`, dated 2026-11-26), which is the calibration set for the history replay; a `--since` date gives a different count by timezone, so the plan pins the range by commit.
- Mechanics confirmed: `tests/run-all.sh` runs every `tests/test-*.sh`, so a new script joins the suite with no registration; the suite takes about 2m20s; `write-checkpoint.md` changed 18 times in 60 days; `ai/policies/ai-policy-code-review.md` is `Mode: procedure` and distributed, so the rule stays out of it.
- Count and doc references: `docs/simple-ai-workflow-slides.md` line 548 says `41 tests`; `docs/protocol-validation-system.md` lists each fixture as a bullet; the v7.21.2 announcement count is historical and stays.
- Release rule: `release-practices.md` lets a change with no policy, procedure, trigger, or runtime behavior change land without a release. The docs audit does not enforce the 50 KB ADR soft target (the file is 51,143 bytes now).
- Open questions: none blocking. Two judgment calls are marked in Decisions for the user (D8, D9).

## Depth

Ticket size `L`; risk low (dev-only files, no end-user load path). HLD and LLD follow, kept in the plan.

### HLD

- Components: the spec `design-docs/specs/write-checkpoint-artifacts.md`; the checker `tests/test-write-checkpoint-artifacts.sh`; the dev rule in `ai-customization.md`; one docs bullet and one count line.
- Flow, fixture mode (default, in the suite): build a before tree and a good after tree in a temp directory, expect PASS; derive each known-bad mutant from the good tree, expect FAIL with the named invariant.
- Flow, range mode: materialize the before state files and diary from a git revision, take the after side from a revision or the working tree, run the same check. The diary date is the newest `YYYY-MM-DD.md` in the after tree, so a midnight-crossing checkpoint still reads the right file.
- Scope of a check: the net change between a base state and an after state. In `--live` mode the base is `HEAD`. Two checkpoints before one commit are checked together; the one line this misses is named in D10 and accepted by the user.
- Boundary: artifacts only. No LLM and no network. Writes go only to a temp directory; `git` is used read-only. The script is not part of `validate-protocol.sh`.

### LLD

- Interface: `bash tests/test-write-checkpoint-artifacts.sh` runs the fixtures; `--range BEFORE_REV AFTER_REV [DATE] [--expect-checkpoint]` checks one transition, where `AFTER_REV` may be `WORKTREE`; `--live [DATE] [--expect-checkpoint]` means `--range HEAD WORKTREE`. `DATE` defaults to the date of the newest `ai/daily-checkpoints/YYYY-MM-DD.md` in the after tree. Exit 0 pass, 1 invariant failure, 2 unusable input: not a git repo, a missing state file, or a header END marker absent in a state file or in an existing diary of either tree (a diary absent from the base counts as empty, so the first checkpoint of a day passes). A header-less base is not expected here: the validator requires the headers at every release gate, and STEP-HEADER-PRE-WRITE makes a checkpoint run `repair state files` before it writes. When it happens anyway (a manual break), the exit 2 message gives the supported recovery: run `repair state files`, commit that repair on its own, then checkpoint and run the check again. `--range <revision> WORKTREE` stays available for read-only inspection against a header-bearing revision.
- Core: `check_transition BEFORE_ROOT AFTER_ROOT DATE` prints one `FAIL <ID> <file>: <reason>` line per violation and returns non-zero when any exists. Roots hold `ai/state/*.md` and `ai/daily-checkpoints/*.md`.
- Normalization: before every check, both sides drop a UTF-8 BOM and carriage returns and trim trailing whitespace, so Git Bash CRLF checkouts and a repair's normalization never fail a check. Lengths count characters, not bytes: awk subtracts the UTF-8 continuation bytes from `length`, which holds under the suite's `LC_ALL=C`.
- Terms: an item line is a non-empty line after the header END marker that is not an ATX heading (the procedure's own definition). A progress entry is an item line that starts with `[YYYY-MM-DD]`. A new line is an after line that is not byte-equal to any before line. A state file counts as changed only when its item lines differ as a multiset, so a header-only repair and a reorder-only repair are no-ops (CK-02 still checks the order). A changed diary is any diary file that differs between the trees; a transition can change several (commit `41ae9f7` changed two).
- CK-01 retention: every before `progress.md` item line absent from the after file appears verbatim in the content appended to the changed diaries in this transition (each after diary minus its before diary), counted as a multiset so a duplicate line cannot cover two removals. Source: STEP-STATE-FILE-TRIMMING, ordering rule; satisfied by a checkpoint archive and by a repair's batch archive and condense.
- CK-02 order: progress entry dates never decrease from top to bottom. Source: common policy, chronological order. Same-day order is a named non-goal (D11).
- CK-03 window: no progress entry is dated more than 14 days before `DATE`. Day arithmetic uses awk, not GNU `date`. Source: STEP-STATE-FILE-TRIMMING, progress trim.
- CK-04 next-steps: no item line in the after `next-steps.md` is a ticked item (starts with `- [x]` or `- [X]`) or a struck-through item (the whole item text is wrapped in `~~`); a `[x]` or `~~` inside the text of an open item is allowed. Source: STEP-SEQUENTIAL-WRITE-ORDER, step 2. Item order is a named non-goal (D11).
- CK-05 length: no new item line in the three state files exceeds 300 characters, unless the line is byte-equal to a before line (a retained `not condensable` item looks like that) or the appended diary content holds a waiver line for it. A copy of the line in the diary is not a waiver, because it proves archiving, not that condensing was impossible. Source: STEP-STATE-FILE-TRIMMING, trigger and condense step.
- Waiver: a waiver line in the appended diary content reads `Checkpoint checker accepted: CK-05 <state file name> | <item line>` for a length finding and `Checkpoint checker accepted: CK-07 <state file name> | <token> | <item line>` for a hash finding, where the item line is the complete offending line, byte-for-byte. A waiver therefore excuses exactly one item in one file, and for CK-07 exactly one token on it: two items that share a prefix or a token each need their own waiver, and a line that holds a lookalike and a real hash needs a waiver for each token. Only CK-05 and CK-07 accept a waiver, because only they can flag a legitimate state. A waiver is visible in the diary, and the 2027-01-10 review counts waivers beside catches.
- CK-06 diary: for each changed diary, the before content from its first second-level heading (`##`) onward (empty when absent) is a prefix of the after content from its first second-level heading onward, so header and title normalization above that heading never fails. When any state file changed, at least one changed diary also gains a second-level heading. With `--expect-checkpoint`, the diary dated `DATE` must itself gain a second-level heading, whether or not a state file changed, so a bullet added to an old section, a heading added only to an older day, and a no-op all fail. Without the flag a no-op passes. Source: STEP-DAILY-CHECKPOINT-FILE, append never overwrite and a new section per checkpoint.
- CK-07 no git metadata: new lines in the three state files contain no backticked token of 7 to 40 hex characters that git resolves to at least one commit, using `git rev-parse --disambiguate=<token>` so an ambiguous short prefix still counts. A real commit hash in a state file is the violation by definition; when a token only looks like git metadata, a waiver line (above) accepts it. Source: STEP-STATE-FILE-TRIMMING, no git metadata. The claim is narrow: it misses branch names, push status, unquoted hashes, and hashes absent from the local clone; the spec says so.
- Out of scope, named in the spec: the canonical header and the diary title (the validator owns them), prose quality, the knowledge steps, the chat report, same-day order and `next-steps.md` item order, and any transcript property such as "did not read X".
- Fixtures: the script builds every tree and one throwaway git repository (one real commit for CK-07) in a temp directory, taking header blocks from `ai/policies/ai-policy-common.md` so a header edit never stales a fixture. The good after tree includes an archive move of an entry older than 14 days and a condensed item whose original sits in the appended diary. Mutants are small scripted transforms (one or more steps) of the good tree; the CK-06 no-op, for example, undoes the archive and the condense across files.
- Spec consistency: the script fails when the set of `CK-NN` IDs in the spec's Failure Modes section differs from the set in the checker, which guards spec drift.

## Context

- User decisions from the 2026-12-10 grilling: scope is strategy plus pilot (Q1); specs live in `design-docs/specs/` on the existing template (Q2); the gate is LLM-free post-condition checkers and live replay is deferred (Q3); verification classes split mechanical, instruction-following, and judgment, with no prose assertions (Q5); each spec carries a good tree plus mutants and also runs on live state (Q6); checkers are self-contained `tests/` scripts and `validate-protocol.sh` is unchanged (Q8); the ticket text is refreshed (Q9).
- The ceremony and cost review changed two decisions: Q4 narrows the pilots to `WRITE-CHECKPOINT` alone, and Q7 moves the red-first rule from the shared code-review policy to the dev-only `ai-customization.md`. The user chose this slim option.
- Weak point accepted: no test executes a procedure, so a procedure-text edit cannot turn a test red. The value is the mutants, the real-checkpoint range check, and the mechanical rules nobody checks today.

## Decisions (ADR)

- D1 Scope: one pilot, `WRITE-CHECKPOINT`; `MANAGE-ISSUES` and `POST-COMPACTION-RECOVERY` wait for the review below.
- D2 Gate: an LLM-free script; transcript properties belong to a later manual live-replay smoke, not built now.
- D3 Invariants: only rules with no existing mechanical check (CK-01 to CK-07); header and diary title stay with the validator.
- D4 Real data: the same check runs on git ranges and on the working tree, so it verifies what the AI wrote.
- D5 Dev rule: red-first, the live check after each checkpoint, and the stop rule live in `ai-customization.md`, not in a distributed policy.
- D6 Review rule: on 2027-01-10 count the diary lines `Checkpoint checker caught: <ID>` (real defects) and `Checkpoint checker accepted: ...` (waivers), report both counts to the user, and ask whether to keep, expand, or retire the checker. With no real catch, do not expand; deletion needs the user's approval.
- D7 Release: none; no policy, procedure, trigger, or runtime behavior changes.
- D8 Judgment call: no shared helper library (the grilled Q8 named one). With one script nothing is shared; add one when a second pilot exists.
- D9 Judgment call: no child tickets now. The slim scope makes expansion conditional, so the review item in next-steps carries it; the user decides on 2027-01-10.
- D10 Compound window (accepted by the user): `--live` compares the working tree with `HEAD`, so two checkpoints before one commit are checked together. A progress line that one checkpoint adds and the next deletes without archiving escapes CK-01, and the second checkpoint's own diary heading is not required separately under `--expect-checkpoint`, because the first checkpoint's heading already satisfies the comparison. Every other check still covers all new content, and a deletion of older history is caught. The user accepted this limit over a snapshot, which kept creating edge cases (stash, reset, failed runs, partial diaries). The spec records the limit.
- D11 Two writers: a checkpoint and `repair state files` both write these files, so the checks accept what both may do (reorder, normalize, archive, condense) and flag only what neither may do. Same-day order and `next-steps.md` item order are named non-goals, because no observed defect needs them and a repair or an in-place condense would trip a strict check.
- D12 Spec change path: correct a proven checker error only together with a new fixture case that reproduces it and with the user's approval; never loosen a check to pass a real failure.
- ADR entry: add one terse entry to `design-docs/protocol-decisions.md` and its `ADR-INDEX` line, because the change adds an artifact contract and a dev workflow rule.

## Deltas

- Create `design-docs/specs/write-checkpoint-artifacts.md` from `design-docs/specs/spec-template.md`: contract, preconditions, scenario, asserted artifacts, failure modes (CK-01 to CK-07 with message text), source anchor.
- Create `tests/test-write-checkpoint-artifacts.sh` (fixture mode, `--range`, `--live`).
- Edit `ai-customization.md`: add `### Rule: WRITE-CHECKPOINT artifacts are checked mechanically` under `## Development Workflow`. It tells the assistant to run `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint` after each checkpoint and before the commit; to fix the checkpoint output, never loosen the checker or the spec to pass a real failure; to correct a proven checker error only with a new fixture case and the user's approval; to accept a genuinely `not condensable` item or a hash-like identifier that is not git metadata only with a diary waiver line (`Checkpoint checker accepted: CK-05 <state file name> | <item line>`, or `Checkpoint checker accepted: CK-07 <state file name> | <token> | <item line>`); to name the failing mutant in any plan that changes an artifact rule; to record each real catch in the diary as `Checkpoint checker caught: <ID>`; and to count on 2027-01-10 both the `Checkpoint checker caught:` lines and the `Checkpoint checker accepted:` waiver lines, report both counts to the user, not expand the checker when there is no real catch, and ask whether to keep, expand, or retire it.
- Edit `docs/protocol-validation-system.md`: add one fixture bullet for the checker.
- Edit `docs/simple-ai-workflow-slides.md` line 548 (`41 tests` to `42 tests`) and rebuild `docs/slides/simple-ai-workflow-slides.html` with `support-files/build-slides-html.sh`.
- Edit `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`: mention the acceptance spec beside the `specs/` templates and the new test.
- Edit `design-docs/protocol-decisions.md`: add the ADR entry and its `ADR-INDEX` line.
- Edit `ai/issues/open/protocol-procedure-tdd-spec-driven-verification.md`: remove the dead `protocol-verification-toolchain.md` pointer and the `43-case` count, mark the delivered `/tests/` move, handoff fixture, and spec template, and append a dated decisions entry.
- Edit `ai/issues/open/protected-specification-paths-and-spec-change-approval.md`: append a dated entry that the spec location and format are decided and one spec and checker exist, while the approval marker and the path gate stay open; change no field.
- At close, add the 2027-01-10 review item to `ai/state/next-steps.md` through the checkpoint.

## Acceptance Criteria

- AC1: the checker passes every control tree. Assertion: fifteen fixture cases exit 0: the good after tree; a no-op transition without `--expect-checkpoint`; a reorder-only repair without `--expect-checkpoint`; the good tree with CRLF line endings and trailing whitespace; an open item that contains literal `[x]` and `~~` text; a retained over-300 line that equals a before line; a header-only change; a header and title edit above the first second-level diary heading; a retained old line that holds a backticked real commit hash; a backticked hex token that names no commit (such as `abc1234`) next to a backticked `v7.21.2`; a line of exactly 300 multibyte characters; a transition that changes two diary files, with a new heading in each, under `--expect-checkpoint`; the first checkpoint of a day, where the before diary does not exist, under `--expect-checkpoint`; a new 301-character line with a waiver line in the appended diary; and a new backticked real commit hash with a waiver line.
- AC2: the checker fails each known-bad mutant with its own ID. Assertion: twenty-two fixture cases, each expecting exit 1 and the matching `FAIL CK-NN` line: CK-01 for a dropped entry, a rewritten entry, and an entry whose text exists only in the old diary; CK-02 for a new entry placed above older ones and for a tail entry dated earlier than its predecessor; CK-03 for an entry 15 days old; CK-04 for a new ticked item, a new struck-through item, and a ticked item left over from the before tree; CK-05 for a new line of 301 ASCII characters, one of 301 multibyte characters, a 301-character line that is also copied into the diary, and two new oversized lines that share their first 30 characters with a waiver for only one of them; CK-06 for an edited earlier diary section, an edited earlier section in a second changed diary, changed state files with an unchanged diary, a no-op under `--expect-checkpoint`, a bullet appended to an old section under `--expect-checkpoint`, and a new heading only in an older day's diary under `--expect-checkpoint`; CK-07 for a backticked real commit hash in a new entry, for two new entries that carry the same real hash with a waiver for only one of them, and for one new entry that holds two different backticked tokens that both resolve to commits, with a waiver for only one of them.
- AC3: the spec and the checker name the same invariants. Assertion: the script fails when the two `CK-NN` ID sets differ.
- AC4: range and live modes read git correctly. Assertion, in a temp git repository: the before tree committed then changed to the good tree exits 0 under `--live`; changed to a mutant exits 1; unchanged exits 0 with a "no checkpoint transition" line and exits 1 under `--expect-checkpoint`; a header-less before tree and a directory outside a git repository exit 2.
- AC5: real history gives a recorded, fully classified result. Assertion: replaying every commit in `git log --format=%h 98ac89f^..HEAD -- ai/state/progress.md` (82 today, 83 once the baseline commit lands; the replay records the count it ran) with `--range` writes a sorted `(commit, ID)` list; every pair is classified in the diary as a real defect or fixed as a checker error with a new fixture case, and the diff between the final replay output and the classified list recorded in the diary is empty. The list is expected to include, among others found at implementation, CK-07 at `351e14b`, `e6e4874`, `2e339cc`, and `16270a9`; CK-05 at `cf7b722` (a 306-character line) and `a2ce876` (a 317-character line); CK-01 at `e94f632` (a rewritten 306-character progress line); and CK-06 at `7616f7e` (a diary section inserted before an existing one). The replay is a one-off, not a permanent test, because history depends on the clone.
- AC6: the dev rule exists and names the exact command. Assertion: a one-off `grep` of `ai-customization.md` for `test-write-checkpoint-artifacts.sh --live --expect-checkpoint`, run during implementation, not kept as a permanent test.
- AC7: the suite and gates stay green. Assertion: `bash tests/run-all.sh` passes with 42 scripts, `validate-protocol.sh` 8/8, `tests/test-docs-audit.sh` passes with the ADR index synced, `audit-slides.sh` reports 93 slides with 0 overflow.
- AC8: every changed markdown file lints clean, including the planning records. Assertion: `markdownlint-cli2` over the baseline path list before the baseline commit reports 0 issues, and over the union of `git diff --name-only master -- '*.md'`, `git diff --name-only --cached -- '*.md'`, and `git ls-files --others --exclude-standard -- '*.md'` after the implementation reports 0 issues (the config ignores `ai/daily-checkpoints/**`, `ai/code-review-reports/**`, and similar paths, and those files are not counted); `shellcheck -S warning` reports 0 on the new script.
- AC9: the ticket and issue updates exist. Assertion: the ticket carries the dated decisions entry and no dead pointer; issue #2 carries its dated entry; at close the ticket sits in `closed/` with the plan attached.

## Verification

- Red first: write the fixture and mutant cases before the checks; confirm the script fails with every `CK` check stubbed out, then implement each check until its mutant fails and the good tree passes.
- Run `bash tests/test-write-checkpoint-artifacts.sh`, then `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint` against the branch checkpoint.
- Replay every commit in the pinned range `98ac89f^..HEAD` that touched `ai/state/progress.md` with `--range`, record the classified failure list per AC5, and fix every checker error with a new fixture case.
- Run the fixtures and a `--live` check inside a `core.autocrlf=true` checkout on the `win11` VM under Git Bash, as earlier fixture fixes were verified; when the VM is unreachable, report `not verified` for Windows and never claim a Windows result.
- Run `markdownlint-cli2` on the baseline path list before the baseline commit, so the planning records are checked while they still appear as changes.
- Run `bash tests/run-all.sh`, `bash support-files/validate-protocol.sh`, `bash support-files/audit-slides.sh`, `shellcheck -S warning`, and `markdownlint-cli2` on the full changed list from AC8.
- Run the implementation peer review and record every round.

## Peer Review Log

- Round 1, `ai/code-review-reports/2026-12-10_10-08_review-16.md`: CHANGES REQUESTED (0 Critical, 16 Major, 1 Minor). Fixed in this revision: CK-01 now matches the appended diary content as a multiset; CK-02 checks date order only; CK-04 parses ticked and struck-through markup and drops the item-order claim; CK-05 allows a retained line equal to a before line; CK-06 defines the no-op path and compares from the first second-level heading; CK-07 narrows its claim; CRLF and character counting are normalized; the diary date comes from the newest diary file; repair transitions are handled (D11); AC5 names an explicit expected failure set over the pinned replay range; D12 defines the spec change path; D6 no longer prescribes deletion; AC8 enumerates the changed set; the public docs exposure is described. Accepted with a rationale (superseded by D10, which the user accepted in round 3 after a snapshot was tried and removed): a compound uncommitted window escapes some checks, instead of per-checkpoint snapshots, which would add ceremony.
- Round 2, `ai/code-review-reports/2026-12-10_10-15_review-17.md`: CHANGES REQUESTED (0 Critical, 12 Major). Fixed in this revision: CK-05 now allows a new oversized line that also sits in the appended diary (the condense pipeline's own evidence); `--expect-checkpoint` makes a no-op fail; a state file counts as changed only when its item lines differ, and an unsupported pre-repair baseline exits 2; CK-07 verifies tokens against the repository's commits; D10 became a git-directory snapshot so a line added in one checkpoint and deleted in the next is caught; every changed diary is checked; CK-04 checks the whole after backlog; AC5 names the classified real findings (`cf7b722`, `a2ce876`, `7616f7e` verified in history); AC8 lists tracked, staged, and untracked files; the `win11` Git Bash run is added with a not-verified fallback; the git-ignored review reports left the baseline list. Rebutted with a rationale (D11): same-day order and next-steps item order stay named non-goals, because a repair may reorder and an in-place condense looks like a new item.
- Round 3, `ai/code-review-reports/2026-12-10_10-26_review-18.md`: CHANGES REQUESTED (0 Critical, 10 Major). The reviewer accepted the D11 rebuttal and resolved M2/M3, M5, M6, M9, M10, M11, the CK-04 leftover, and the baseline report list. Fixed in this revision: the snapshot is removed and the compound-window limit is accepted by the user (D10), which closes the three snapshot findings; CK-05 no longer lets a diary copy excuse a new oversized line (a mutant covers it), and a genuine `not condensable` item needs a reviewable diary line; `--expect-checkpoint` requires a new heading in the diary dated `DATE` (three CK-06 mutants); CK-07 resolves ambiguous prefixes with `git rev-parse --disambiguate`; AC5 compares the replay output with the recorded classified list and names `e94f632`; the baseline files are linted before the baseline commit. Rebutted with evidence: M7 (a header-less base cannot occur here, because the validator requires headers at every release gate, and exit 2 with a clear message is the defined behavior) and the `a2ce876` half of M8 (a real commit hash in a state file is the violation by definition, so it is never a legitimate identifier there).
- Round 4, `ai/code-review-reports/2026-12-10_10-30_review-19.md`: CHANGES REQUESTED (0 Critical, 5 Major). Resolved by the reviewer: M13, M16, the CK-05 diary copy, the bullet-only and multi-diary headings, and all three snapshot findings. Fixed in this revision: a waiver line (`Checkpoint checker accepted: <ID> <identifier>`) now gives CK-05 and CK-07 a reviewable, mechanical passing path for a `not condensable` item and for a hash-like identifier, with two controls; a diary absent from the base counts as empty and needs no header marker, with a first-of-day control; the exit 2 message names the `--range <revision> WORKTREE` escape for a header-less base; D10 and Risks now state that the compound-window limit also covers the second checkpoint's own diary heading, and the user accepted that limit.
- Round 5, `ai/code-review-reports/2026-12-10_10-32_review-20.md`: CHANGES REQUESTED (0 Critical, 3 Major, 1 Minor). Fixed in this revision: a waiver now names the check, the state file, and the complete item line, so it excuses exactly one item, with two collision mutants (shared 30-character prefix, shared token); `--expect-checkpoint` works in `--range` too; the header-less-base recovery is explicit (run `repair state files`, commit it alone, then checkpoint), because STEP-HEADER-PRE-WRITE and the validator make that state a manual break rather than a normal flow, and in-memory repair normalization is not built (YAGNI); the round 1 wording is marked superseded; AC2 now counts twenty-one mutants.
- Round 6, `ai/code-review-reports/2026-12-10_11-13_review-21.md`: CHANGES REQUESTED (0 Critical, 1 Major); all round 5 findings resolved, and the M7 rebuttal and documented recovery were accepted. Fixed in this revision: a CK-07 waiver now names the token as well as the item line, with a mixed-token mutant (AC2 counts twenty-two).
- Round 7, `ai/code-review-reports/2026-12-10_11-15_review-22.md`: CHANGES REQUESTED (0 Critical, 2 Major); the round 6 finding was resolved. Fixed in this revision: the dev rule now carries the full waiver prefix for both IDs, and the mixed-token mutant uses two tokens that both resolve to commits with a waiver for only one.
- Round 8, `ai/code-review-reports/2026-12-10_11-17_review-23.md`: CHANGES REQUESTED (0 Critical, 4 Major); both round 7 findings were resolved. Fixed in this revision: a state file counts as changed only when its item lines differ as a multiset, so a reorder-only repair is a no-op (a control was added, AC1 counts fifteen); mutants are small scripted transforms, not one-liners; the dev rule carries the waiver count and the no-expansion rule; the replay range is pinned by commit (`98ac89f^..HEAD`, 82 commits today, 83 after the baseline commit).
- Round 9, `ai/code-review-reports/2026-12-10_11-20_review-24.md`: CHANGES REQUESTED (0 Critical, 0 Major, 1 Minor); the four round 8 findings were resolved. Fixed: the stale "80 commits" wording in the round 1 entry.
- Round 10, `ai/code-review-reports/2026-12-10_11-20_review-25.md`: **APPROVED** (0 Critical, 0 Major, 0 Minor). The plan is ready to implement.

## Risks and Rollback

- Ceremony risk: every artifact-rule edit to `write-checkpoint.md` now needs a spec and mutant update; the pilot covers one procedure, the rule applies only to artifact rules, and the 2027-01-10 review lets the user keep, expand, or retire the checker.
- False positives: CK-07 resolves tokens against the repository's commits, and CK-02 to CK-06 accept legitimate repair output. The history replay in AC5 calibrates them. A proven false positive is fixed through D12 (new fixture case plus the user's approval), never by skipping the check.
- Compound window: two checkpoints before one commit are checked together, so a line added by one and deleted by the next escapes CK-01, and the second checkpoint's own diary heading is not required separately (D10, accepted by the user and recorded in the spec).
- Windows: Git Bash behavior with CRLF checkouts is covered by normalization and verified on `win11` when reachable; otherwise it is reported as not verified.
- Historic defects: the replay will report the 4 hashes already in `progress.md`. They are real findings; do not rewrite history to hide them.
- Public exposure: the change edits two published docs, `docs/protocol-validation-system.md` and the slide deck count line. They carry a fixture bullet and a test count only; no runtime, policy, or procedure text that end users load changes.
- Soft cap: `design-docs/protocol-decisions.md` is already above 50 KB; the new entry adds under 1 KB and the docs audit does not enforce the cap.
- Rollback: delete the spec, the script, the docs bullet, the rule, the ADR entry, and revert the count line; nothing else depends on them.

## Close Sequence

- Repo: `KamranAzeem/Simple-AI-Workflow`, local clone at the project root.
- Base ref: `master`. Merge mode: `direct` (squash), from `## Merge Policy` in `ai-customization.md`.
- Baseline: run `markdownlint-cli2` on the path list below, then commit the planning records as `chore(plans): record checkpoint and approved TDD verification pilot plan` before opening the branch. Path list: `ai/plans/write-checkpoint-artifact-checker-and-spec.md`, `ai/issues/open/protocol-procedure-tdd-spec-driven-verification.md`, `ai/state/context.md`, `ai/state/next-steps.md`, `ai/state/progress.md`, and `ai/daily-checkpoints/2026-12-10.md`. The review reports under `ai/code-review-reports/` stay local because `.gitignore` excludes them.
- Branch to create at implementation: `test/write-checkpoint-artifact-checker`.
- Ticket: `ai/issues/open/protocol-procedure-tdd-spec-driven-verification.md`; attach this plan under `## Implementation Plan`, move the ticket to `closed/`, and delete this plan file in the branch commit.
- Release: none. Record the change in the squash commit `test(checkpoint): add the WRITE-CHECKPOINT artifact spec and checker` and in the checkpoint.
- Evidence before the merge: `tests/run-all.sh` 42/42, `validate-protocol.sh` 8/8, `audit-slides.sh` 93/0, `markdownlint-cli2` 0 over the full changed list, `shellcheck` 0, the AC5 history replay result, the `--live` result, and an `APPROVED` implementation review.
- Terminal gate: confirm the branch is at least one commit ahead of `master` and the tree is clean, then squash merge, delete the branch, and push `master`. Make no post-merge commit.
- Checkpoint on the branch before the commit; it adds the 2027-01-10 review item to `ai/state/next-steps.md`.
```
