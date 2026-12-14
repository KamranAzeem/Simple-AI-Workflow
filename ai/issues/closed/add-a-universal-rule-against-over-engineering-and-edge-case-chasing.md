Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Idea
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Add a universal rule against unnecessary rules, over-engineering, ceremony, and edge-case chasing

Description:

Problem: while building the evidence-read change (v7.25.0), the map refresh rules went through about 25 review reports. Each safety rule the author added created new edge cases for the next review to find. The user ended the loop by choosing the smallest design and stating that the protocol and its end-users should not carry unnecessary rules, over-engineering, ceremony, or edge-case handling. Today the common policy has only a one-line YAGNI rule for functionality.

Idea (to grill before planning):

- Add one or two short bullets to `ai/policies/ai-policy-common.md` next to the YAGNI rule in `## Universal Engineering Standards`, so the rule covers every end-user task. Draft: "Do not add a rule, step, or check for a remote edge case. State the limit and leave the decision to the user."
- Add one bullet to `ai/policies/ai-policy-meta.md` under `## Procedure and Policy Authoring` for protocol authors. Draft: "Add a rule only when a real failure needs it. Condense or remove a rule that guards a case no one has hit."
- Decide whether reviewers need a matching line (skip remote what-if cases that a plan lists as non-goals) or whether that belongs to `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md`. Settled in grilling below.

Decisions settled in grilling (2026-12-14):

- Scope: the common rule covers process and protocol only (rules, steps, checks, review gates). Code and tests for end-users keep the existing testing and secure-development rules unchanged.
- The meta policy gets one bullet. It tells authors to add a rule only when a real failure shows the need, and to condense or remove a rule that guards a case no failure has shown.
- The reviewer line is not part of this ticket. `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md` owns it, because it rewrites the same severity text in `ai-policy-code-review.md`.
- Defined term: a remote edge case is a case that no failure, ticket, or user request has shown. Default action: state in one line what the process does not cover, for the user to decide.
- The exemptions sit inside the rule: the third bullet keeps code, tests, and every security, data-loss, or compliance case outside it.
- Placement: three short bullets right after the YAGNI bullet in `## Universal Engineering Standards` in `ai/policies/ai-policy-common.md`, one action each (changed from two on 2026-12-14 at the user's choice after the plan review).
- Required update found by the evidence read: `docs/workflow-guide.md` section 10 mirrors the YAGNI line and must list the new rule. The `tests/test-common-prose-shape.sh` check rejects a two-sentence bullet, which is why the rule is split into short single-action bullets.
- Evidence read: `ai/policies/ai-policy-code-review.md` line 57 flags "unhandled edge cases" as Correctness. That conflict is deliberately left to the review-gate ticket.

Decisions already made by the user (2026-12-14):

- The preference applies to the protocol and its end-users, not only to this repository.
- It does not live in an external memory store; AI state stays under `ai/` (`AGENTS.md`, Local State Creation).
- Security and data-loss cases stay covered by the Critical severity tier; the new rule never waives them.

Constraints:

- The common policy loads at every boot and is read-only; a change needs a plan, a review, and the user's approval. Keep the added text to the minimum bytes.
- Policy rules need one sentence per bullet and no rationale in the bullet; the reasoning goes in the ADR.
- A new check, if any, tests a heading or token, not the wording of the rule.

Acceptance criteria (draft):

- The common policy states the rule in at most three short bullets (the user chose three over two on 2026-12-14 to keep one action per bullet) and the meta policy in one bullet.
- The authoring validator passes on both policies and the boot-loaded size grows by under 450 bytes (raised from 400 on 2026-12-14 after the plan drafts measured 418 bytes with the code-and-tests scope in the rule text).
- An ADR entry records the decision and amends none of the existing rules.

Related: `ai/policies/ai-policy-common.md`, `ai/policies/ai-policy-meta.md`, `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md`, `ai/issues/closed/read-live-files-before-grilling-and-before-the-plan.md`.

---
2026-12-14
Plan attached below. It was size S, a protocol-rule change, released as MINOR `v7.26.0`. It adds three short bullets after the YAGNI bullet in the common policy (the rule, the default action, and the exemptions for code, tests, security, data loss, and compliance), one removal bullet in the meta policy, a docs mirror, a test anchor, and an ADR entry. The plan review ended APPROVED after the user chose three bullets over two and restarted the count once. The implementation review ended APPROVED in round 2 (reports 50 and 51), with the validator at 8/8 and the suite at 42/42. The reviewer wording about unhandled edge cases stays with `narrow-the-review-gate-and-scope-plan-review.md`.

## Implementation Plan

# Plan: Add a universal rule against unnecessary rules and remote edge cases

Max review rounds: 3

## Goal

Tell the AI, in every project, not to add a rule, step, or check to a process or protocol for a case that has never happened. Tell protocol authors in this repository to remove a rule that guards a remote edge case, using the same term. Ticket: `ai/issues/open/add-a-universal-rule-against-over-engineering-and-edge-case-chasing.md` (size S, protocol-rule change, MINOR release `v7.26.0`).

## Evidence

Files read in full this session (line counts): the ticket (50) and `narrow-the-review-gate-and-scope-plan-review.md` (35), `ai-policy-common.md` (716), `ai-policy-meta.md` (217), `ai-policy-thinking-modes.md` (86), `ai-policy-codebase-examination.md` (171), `ai-policy-issue-management.md` (183), `ai-policy-code-review.md` (183), `docs/workflow-guide.md` (697), `release-practices.md` (76), `boot-baseline-token-cost-levers.md` (39), `docs/announcements/v7.25.0.md` (14), `tests/test-common-prose-shape.sh` (110), `tests/test-common-boundary.sh` (108). `protocol-decisions.md` (804): the index and the last four entries were read; Protocol Developer Mode requires the full load before the first protocol edit, which the implementation does first.

Map: `codebase-skeleton-map-simple-ai-workflow.md` is `Last examined: 2026-12-14`. The freshness check reported changed (commit `3a65b25` touched mapped paths after that date). The map was used only as an index, and the user did not ask for a rebuild.

Findings of record:

- `ai-policy-common.md` has one engineering rule near this topic: the YAGNI bullet, "do not add functionality until it is needed". It sits in `## Universal Engineering Standards` and is a single line.
- `ai-policy-common.md` also tells the AI to test edge cases (`## Universal Testing Standards`) and to validate input (`## AI-Driven Secure Development Practices`). The new rule must not weaken those. The user chose to limit the rule to process and protocol, so code and tests are unchanged.
- `tests/test-common-prose-shape.sh` fails a common-policy bullet that has two sentences or a banned word (`should`, `prefer`, `consider`, `try`, `appropriate`, `reasonable`, `small`, `large`, `etc`). The rule is therefore three one-sentence bullets. It also keeps a list of compatibility anchors, which is where the new label goes.
- `ai-policy-meta.md` loads only where `meta` is an Active Expertise (this repository), so end-users get the common rule only. Its `### Normative Language` rule requires a defined term and a default action for every judgment rule. The common bullets define the term and name the default action.
- The v7.25.0 grilling rule asks state questions about the interrupted, second-run, shrinking, and legacy cases for a new stateful mechanism. That stays: those are questions to the user, and the new rule decides what the answer may add (a stated limit, not a rule).
- `ai-policy-code-review.md` lists "unhandled edge cases" under Correctness. That conflict is left to `narrow-the-review-gate-and-scope-plan-review.md` by the user's decision, and this plan does not touch the review policy.
- `docs/workflow-guide.md` section 10 mirrors the YAGNI line, so it needs the new rule.
- `ai/knowledge/boot-baseline-token-cost-levers.md` says common-policy growth must stay deliberate. The common policy is 47,371 bytes, the meta policy 11,800 bytes (measured with `wc -c`). The draft bullets measure 417 bytes in total, so the change adds under 450 bytes.
- No test pins the YAGNI line. The ADR entry of 2026-12-13 about questions to the user is the nearest precedent for a rule added to the common policy.
- Closing impact read on this draft: `docs/announcements/v7.26.0.md` and the tag `v7.26.0` do not exist (the latest tag is `v7.25.0`), so the new files and the tag are free. The reference search for the YAGNI line and for the label `No remote edge cases`, excluding review reports and diaries, finds one live mirror that needs the rule (`docs/workflow-guide.md` section 10) and two pointers that need no change (`ai-policy-coding-baseline.md` and `ai-policy-refactoring-and-upgrading.md` cite YAGNI by name). Each acceptance criterion below can fail: the anchor, `numstat`, `grep`, `wc -c`, ADR-count, and diff-list checks each fail when their target is missing, moved, or oversized. Each customization rule is stated below.
- The last announcement (`v7.25.0.md`) has no protocol-counts line, so the new one follows that sibling. The release checklist needs the announcement, the README banner, the tag, and the GitHub Release. The draft shown to the user says that the counts line is left out.
- Slides are not edited, by the user's standing instruction. No end-user PowerShell script changes, so no `win11` check applies.
- Customization rules that apply: policy and procedure authoring, the 3-round cap and targeted re-verification, and the checkpoint checker after the checkpoint. The Windows rule and the checker-mutant rule do not apply.
- The authoring standard asks for one sentence per bullet, imperative mood, and one action per sentence. The validator and the tests check no word count, and the neighbouring bullets in `## Universal Engineering Standards` run to 20 and more words. The new bullets stay within that range (D8).

## Depth

Context plus acceptance criteria (size `S`). No HLD or LLD.

## Context

The ticket was grilled in two rounds on 2026-12-14 and its decisions are settled in the ticket. This plan carries them and does not reopen them.

## Decisions (ADR)

- D1: Scope. The rule covers process and protocol only (rules, steps, checks, review gates). Code and tests for end-users keep the testing and secure-development rules unchanged. The rule text states this scope.
- D2: Three bullets go right after the YAGNI bullet in `## Universal Engineering Standards`, one action each (the user chose three short bullets over two compound ones on 2026-12-14 after the plan review found three actions in one bullet). The first names the rule and defines the term: a remote edge case is a case that no failure, ticket, or user request has shown, and the AI adds no rule, step, or check for it to a process or protocol. Its bold label names the term, as the neighbouring bullets (for example YAGNI) do. The second gives the default action: state in one line what the process does not cover, for the user to decide. The third gives the exemptions: code, tests, and every security, data-loss, or compliance case stay outside the rule. Draft wording:
  - `- **No remote edge cases**: add no rule, step, or check to a process or protocol for a case that no failure, ticket, or user request has shown.`
  - `- State in one line what the process does not cover, for the user to decide.`
  - `- Keep code, tests, and every security, data-loss, or compliance case outside this rule.`
- D3: One bullet goes into `### Enforcement` of `ai-policy-meta.md`, after the line "Do not rewrite the whole policy corpus in one pass." It has one action, removal, because the common rule already covers adding. It points to the common rule and its term instead of restating them, as the authoring standard requires. Draft: `- Remove a rule that guards a remote edge case, as the common policy rule on remote edge cases defines it.`
- D4: The reviewer line is out of scope. `narrow-the-review-gate-and-scope-plan-review.md` owns it.
- D5: The docs mirror gets the same rule. `docs/workflow-guide.md` section 10 adds one bullet after the YAGNI bullet in the same style as its neighbors.
- D6: Tests. One token is added to the compatibility-anchor list in `tests/test-common-prose-shape.sh`: `No remote edge cases`. The meta bullet needs no new test, because the authoring validator checks its shape and the implementation review checks its content. No new test script, and no check of the words of a rule (2026-12-12 ADR). The implementation review also judges that the rule text keeps code and tests outside the rule (D1), as the prior plans do for rule content.
- D7: One ADR entry, "Rules are added only for cases that have happened", records the decision. It states that it amends no existing rule, that the 2026-12-14 state questions stay, and that the reviewer wording is left to the review-gate ticket. `v7.26.0`, MINOR. No end-user sync is needed, because the common policy loads from the workflow clone.
- D8: Final wording of the bullets is set at implementation within these limits: one sentence per bullet, imperative, one action per bullet, no banned word, at most 30 words per bullet, and a total growth of the two policies under 450 bytes. The first bullet defines the term and the meta bullet points to it, so one term serves both.

## Deltas

- `ai/policies/ai-policy-common.md`: add the three bullets after the YAGNI bullet (D2). Nothing else changes.
- `ai/policies/ai-policy-meta.md`: add the one bullet in `### Enforcement` (D3). Nothing else changes.
- `tests/test-common-prose-shape.sh`: add `No remote edge cases` to the compatibility-anchor loop (D6).
- `docs/workflow-guide.md`: add one bullet after the YAGNI bullet in section 10 (D5).
- `design-docs/protocol-decisions.md`: add the entry as the last heading and its `ADR-INDEX` line as the last index line (D7).
- `README.md`: update the banner to `v7.26.0`.
- `docs/announcements/v7.26.0.md`: new, drafted in a temp file and written only after the user approves the text.
- Order: load `protocol-decisions.md` in full, common policy, meta policy, test, docs, ADR, announcement and banner. Run the changed file's own check after each group.

## Acceptance Criteria

- AC1 (common policy): the common policy has the three bullets directly after the YAGNI bullet, in the order of D2. Assertion: `grep -A3 'YAGNI' ai/policies/ai-policy-common.md` shows the `No remote edge cases` line, then the line starting `- State in one line`, then the line starting `- Keep code, tests`, directly after the YAGNI line; the new `No remote edge cases` anchor in `test-common-prose-shape.sh` passes, and fails when the bullet is removed (mutation run once, recorded in the review); the one-sentence and banned-word checks of that script pass on the three bullets; `support-files/validate-policy-authoring.sh` exits 0 on the policy.
- AC2 (meta policy): the meta policy gains exactly one bullet, inside `### Enforcement`, after the line "Do not rewrite the whole policy corpus in one pass." Assertion: `git diff --numstat master -- ai/policies/ai-policy-meta.md` reports 1 added and 0 deleted lines, an `awk` range check from `### Enforcement` to `### Standard References` finds the new line, `grep -A1 'Do not rewrite the whole policy corpus' ai/policies/ai-policy-meta.md` shows it directly after, and `validate-policy-authoring.sh` exits 0 on the policy.
- AC3 (boot cost): the two policies together grow by under 450 bytes. Assertion: `wc -c` over the two files before and after, recorded in the review, shows a total growth under 450.
- AC4 (docs): the guide lists the rule after YAGNI and the docs lint and link checks pass. Assertion: `grep -c 'No remote edge cases' docs/workflow-guide.md` prints `1`, `grep -A1 'YAGNI' docs/workflow-guide.md` shows it directly after the YAGNI line, `markdownlint-cli2` reports 0 issues on every changed and new markdown file, and `bash tests/test-docs-links.sh` exits 0 including the banner link.
- AC5 (ADR): the entry and its index line exist and the index stays in sync. Assertion: the new title appears exactly twice in `protocol-decisions.md`, and `bash tests/test-docs-links.sh` exits 0.
- AC6 (scope): nothing outside the Deltas changed. Assertion: the branch diff against `master`, minus the closed ticket, the deleted plan file, the checkpoint files, and the state files, lists only the files named in the Deltas. In particular it names neither `ai-policy-code-review.md` nor `ai-policy-thinking-modes.md`.
- AC7 (nothing else broke): `bash support-files/validate-protocol.sh` passes 8/8, and `bash tests/run-all.sh` passes every script, including `test-common-boundary.sh` and `test-common-prose-shape.sh`.

## Verification

- After each delta group, run `validate-policy-authoring.sh` on the changed policy and the matching test script.
- Once the fixes converge, before the commit: `bash support-files/validate-protocol.sh`, `markdownlint-cli2` on changed and new markdown, `shellcheck` on the edited test script, and one `bash tests/run-all.sh`.
- After the checkpoint and before the commit: `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`.
- After the merge: `bash support-files/validate-protocol.sh` only, as the release checklist requires.
- Linux only. No Windows check: no end-user PowerShell script changes.

## Peer Review Log

- Round 1 of 3: CHANGES REQUESTED, 0 Critical, 1 Major, 6 Minor, 2 Suggestions (`ai/code-review-reports/2026-12-14_14-46_review-46.md`). Addressed in this revision: the scope moved into the rule text (D1, D2, D6), one term and a pointer in the meta bullet (D3, D8), position checks in AC1, AC2, and AC4, the deleted plan file excluded in AC6, the closing impact read recorded in `## Evidence`, the exact baseline list, and the meta bullet moved after the corpus line. The byte cap rose to 450 after the scope entered the rule text.
- Round 2 of 3: CHANGES REQUESTED, 0 Critical, 0 Major, 3 Minor (`ai/code-review-reports/2026-12-14_15-05_review-47.md`); the Major and 3 of 6 Minors of round 1 fully resolved (the other three were still open in part). Addressed in this revision: one term in the meta bullet and the Goal, one action per bullet with a referent ("what the process does not cover"), and the position check extended to the three bullets. The user chose three short bullets on 2026-12-14. The ticket's two-bullet criterion changes to three.
- Round 3 of 3: CHANGES REQUESTED, 0 Critical, 0 Major, 2 Minor (`ai/code-review-reports/2026-12-14_14-58_review-48.md`); all round 2 findings resolved. Both Minors were stale wording in the ticket (the exemption bullet number and "two bullets"), not in the plan. They were fixed in the ticket after the report. No re-review ran: the cap is reached and the user decides.
- Round 1 of 3 (count restarted by the user on 2026-12-14): APPROVED, 0 Critical, 0 Major, 0 Minor, 1 non-blocking Suggestion (`ai/code-review-reports/2026-12-14_15-00_review-49.md`). Both review-48 findings are fixed and the ticket agrees with the plan. The Suggestion (the round 2 log count) was applied.

## Risks and Rollback

- The rule is text for the AI, so no script proves it is followed. The implementation review checks the wording against D1 to D3.
- The rule could be read as a license to skip a needed check. The security, data-loss, and compliance exemption in the third bullet and the user-decides default in the second bullet limit that risk. Code and tests are outside its scope.
- The common policy loads at every boot, so the added bytes are paid in every session. The cap is 450 bytes in total (AC3).
- The code-review policy still tells reviewers to flag unhandled edge cases until the review-gate ticket ships. The reviewer wording is not covered here.
- Rollback: revert the squash commit on `master` and publish a patch release. The tag `v7.26.0` stays as history. No data or state file is migrated.

## Close Sequence

- Repo: the project root (this repository). Base ref: `master`. Branch: `feature/universal-rule-against-over-engineering`. Merge mode: `direct` (`## Merge Policy` in `ai-customization.md`), squash merge, delete the branch, push `master`.
- Baseline: the baseline chore commit on `master` before the branch opens. Path list: every dirty tracked or untracked path under `ai/` that git reports at preflight; none outside `ai/`. Review reports are git-ignored, stay local, and are not in the baseline. Known at plan time: this plan, the new ticket `add-a-universal-rule-against-over-engineering-and-edge-case-chasing.md` (whose edits are in the baseline), `scope-vocabulary-and-storage-roots.md`, the three state files, and the 2026-12-14 diary.
- Ticket: `ai/issues/open/add-a-universal-rule-against-over-engineering-and-edge-case-chasing.md` moves to `ai/issues/closed/` in the branch commit with this plan attached under `## Implementation Plan`, and the plan file is deleted.
- Review: implementation peer review under the blocking review gate and the 3-round cap before the commit.
- Release: `v7.26.0`. Draft the announcement, the banner text, and the GitHub release body in a temp file, show the user the exact draft, and write the final files and publish only after approval. Tag after the merge on `master`, push `master` and the tag, and publish the GitHub Release.
- Checkpoint on the branch before the commit. No post-merge commits.
- Evidence of done: the terminal gate (branch at least one commit ahead of `master`, clean tree), `validate-protocol.sh` 8/8 after the merge, and the tag and the GitHub Release exist.
