# Plan: Write every decision question to the user in plain words with an example

Max review rounds: 3

## Goal

- Every question where the user decides something with consequences is written so it cannot be misread, wherever the question comes from.

## Evidence

- Decisions: `ai/issues/open/make-grilling-questions-detailed-plain-and-unambiguous.md`, section 2026-12-13 (2 rounds, Q1 to Q5). Cited, not reopened.
- Trigger: a review finding about `##` lines inside a code fence reached the user as a bare question with no example and no effect. It came up during a review, not a grilling.
- `ai/policies/ai-policy-thinking-modes.md` `## Grilling` asks for "a concise body". The policy loads on the triggers `grill me` and `brainstorm` (`## Loading`, mode `trigger`) or when a procedure loads it, so it is not necessarily in context during a review.
- `ai/policies/ai-policy-common.md` `## Communication Standards` (always loaded) has `### Humanized Output`; it has no rule for questions to the user. It is read-only, so this plan names it as the file to change.
- `tests/test-thinking-modes-policy.sh:46` only checks that `## Grilling` exists. `tests/test-common-prose-shape.sh` requires one sentence per bullet and no banned words in the common policy.
- Callers of `## Grilling` (`manage-issues.md`, `ai-policy-issue-management.md`, common `## Thinking Modes`) point at it and do not restate it.
- No PowerShell file changes, so no `win11` run is needed.

## Depth

Size `S`, protocol-rule change: context, decisions, and acceptance criteria. Final wording is written at implementation.

## Context

The existing rule asks for a numbered question with a short title and one recommended answer. It does not require an example, the effect of each answer, or a default, and it only applies while grilling.

## Decisions (ADR)

- D1: add `### Questions to the User` under `## Communication Standards` in `ai-policy-common.md`. It holds the full form as a few one-sentence bullets.
- D2: the full form is plain words in short sentences with no unexplained term, one real example (a line, file, or command), what each answer changes, the default if the user does not answer, one decision per question, and a recommended answer. The default is what the AI would propose; it never settles a decision and never replaces an approval gate.
- D3: the full form applies only when the user decides something with consequences: a design choice, a behavior, a scope, a trade-off, or a review finding. A routine confirmation such as "proceed?" stays one short line. The rule names these criteria.
- D4: the rule names review findings: when a finding needs the user's decision, the AI rewrites it in the full form and never pastes the finding text.
- D5: `## Grilling` points to the common subsection and drops "a concise body". It keeps its own format rules: the numbering, the short title, and the recommended answer on its own line. It does not restate the common rule.
- D6: no test changes; the last acceptance criterion of the ticket is dropped (see the ticket).
- D7: PATCH release `v7.23.2`.

## Deltas

- `ai/policies/ai-policy-common.md`: D1 to D4. Named here as the authoritative policy to change.
- `ai/policies/ai-policy-thinking-modes.md` `## Grilling`: D5.
- `design-docs/protocol-decisions.md`: one ADR and its `ADR-INDEX` line.
- Release: `docs/announcements/v7.23.2.md`, the README banner, and the GitHub Release body, drafted and approved by the user in `STEP-BUILD`.

## Acceptance Criteria

- AC1: The common policy keeps its shape. Assertion: `bash tests/test-common-prose-shape.sh` and `validate-policy-authoring.sh` pass on the edited policies.
- AC2: The rule exists once, in the common policy, and `## Grilling` only points to it. Assertion: one-off structural checks at build time, not added to the suite: the heading `### Questions to the User` occurs once in `ai-policy-common.md` and holds at least 5 bullets, exactly one line in `## Grilling` names that heading, "concise body" is absent from `ai-policy-thinking-modes.md`, and `## Grilling` still has its numbering, short-title, and recommended-answer lines. The content of the bullets (the six elements of D2 to D4) is checked by the implementation review reading them, not by a prose match, per the user's direction that this repository's checks do not pin prose.
- AC3: Nothing else breaks. Assertion: `bash tests/run-all.sh`, `bash support-files/validate-protocol.sh`, and `bash tests/test-docs-links.sh` pass with the new ADR.

## Verification

- Targeted while building: `bash tests/test-common-prose-shape.sh`, `bash tests/test-thinking-modes-policy.sh`, `validate-policy-authoring.sh` on the two policies.
- Once at the end: `markdownlint-cli2` on changed `.md` files, `bash tests/test-docs-links.sh`, `bash tests/run-all.sh`, `bash support-files/validate-protocol.sh`.

## Peer Review Log

- Round 1 of 3, `ai/code-review-reports/2026-12-13_00-07_review-12.md`: CHANGES REQUESTED (0 Critical, 5 Major, 1 Minor). Fixed: AC2 assertion, Grilling format kept, default never settles a decision, tag push, draft approval and docs sweep, Evidence claim.
- Round 2 of 3, `ai/code-review-reports/2026-12-13_00-12_review-13.md`: CHANGES REQUESTED (0 Critical, 1 Major, 1 Minor). Fixed: AC2 now has structural checks; a prose match is declined on purpose; the Evidence claim is qualified.
- Round 3 of 3, `ai/code-review-reports/2026-12-13_00-17_review-14.md`: APPROVED (0 Critical, 0 Major).

## Risks and Rollback

- A longer question costs a few more tokens per decision; D3 keeps routine confirmations short.
- The AI must judge whether a question is a decision with consequences; D3 names the criteria.
- Rollback: revert the squash commit.

## Close Sequence

- Repo `KamranAzeem/Simple-AI-Workflow`, base `master`, merge mode `direct` (squash), release `PATCH` `v7.23.2`.
- Baseline under `implement-plan.md`: on `"implement the plan"`, commit this plan, the ticket, and the notes on `master` after a secrets and `Sensitive Names` scan, open `feature/plain-grilling-questions`, and move the ticket to `in-progress/`.
- `STEP-BUILD` (the edits, the ADR, the docs sweep, and the release drafts shown to the user and approved before the final files are written) -> `STEP-REVIEW` (3 rounds max) -> `STEP-RECORD` (attach plan, close ticket, delete plan, short checkpoint, checker run) -> `STEP-COMMIT` -> terminal gate -> `STEP-SHIP` (squash-merge, delete branch, push, annotated tag `v7.23.2` created and pushed, GitHub Release, post-merge `validate-protocol.sh`).
