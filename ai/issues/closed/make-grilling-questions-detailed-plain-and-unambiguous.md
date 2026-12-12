Reported: 2026-12-12
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Make grilling questions detailed, in plain language, and free of ambiguity

Description:

User note (2026-12-12): grilling questions must be detailed and written in easy language, so the user cannot misread them.

What went wrong:

- A review finding said that `##` lines inside a code fence would count as headings. It was handed to the user as a decision, but the question never said what a fence is, what the checker does today, or what each answer would change.
- The answer was an obvious "no" in the user's mind (a hash line inside a fence is never a heading). The question never exposed the real issue: no code fence should reach a diary in the first place.
- The result was extra engineering (fence handling in two checkers, three review rounds, extra VM runs) for a case the user would have settled in one sentence.

Cause in the policy:

- `ai/policies/ai-policy-thinking-modes.md`, `## Grilling`, asks for "a short title, a concise body, and one recommended answer". "Concise" pushes toward terse, jargon-heavy questions with no example.

Proposed change:

- Replace "a concise body" in `## Grilling` with a body written in plain language, using short sentences and no unexplained terms.
- Require one concrete example in each question: a real line, file, or command.
- Require each question to state what happens for each answer, and to name the default if the user says nothing.
- Require one decision per question.
- Apply the same rule when a review finding or a plan item is turned into a question for the user.

Acceptance criteria:

- `## Grilling` names the four elements above (plain language, a concrete example, the effect of each answer plus a default, one decision per question).
- `tests/test-thinking-modes-policy.sh` checks the section and short tokens only, with no whole-sentence pins.
- `validate-policy-authoring.sh` passes on the edited policy.

---
2026-12-13
Grilling decisions (2 rounds, 5 questions; no conflicts):

- Q1: the rule lives in the common policy under `### Communication Standards`, which loads every session, so it covers every question and not only grilling. `## Grilling` in `ai-policy-thinking-modes.md` gets a pointer and drops "a concise body"; it does not restate the rule. Cost: about 5 short bullets at boot.
- Q2: no test change. The only test on `## Grilling` checks that the heading exists, which already fits "no prose pins". The last acceptance criterion above is dropped.
- Q3: PATCH release `v7.23.2` (the user chose PATCH over MINOR).
- Q4: the full form applies only when the user decides something with consequences: a design choice, a behavior, a scope, a trade-off, or a review finding. Routine confirmations such as "proceed?" stay one short line. The rule names these criteria so the judgment is bounded.
- Q5: the rule names review findings: when a finding needs the user's decision, the AI rewrites it in the full form and never pastes the finding text.

The full form: plain words in short sentences with no unexplained terms, one real example (a line, file, or command), what each answer changes, the default if the user does not answer, one decision per question, and a recommended answer.

Gist: every decision question to the user is written so it cannot be misread, wherever it comes from; the rule sits in the always-loaded common policy, grilling points to it, and no test changes.

Delta for the plan: edit `ai-policy-common.md` (`### Communication Standards`, read-only policy, needs the user's approval in the plan), edit `ai-policy-thinking-modes.md` (`## Grilling`: pointer, drop "a concise body"), one ADR sentence, announcement and banner for `v7.23.2`.

---
2026-12-13
Plan attached below. (APPROVED in round 3 of 3. The implementation review took 3 rounds: round 1 split compound bullets and tightened the announcement, round 2 fixed a stale ticket path in the plan, round 3 approved.)

## Implementation Plan

### Plan: Write every decision question to the user in plain words with an example

Max review rounds: 3

#### Goal

- Every question where the user decides something with consequences is written so it cannot be misread, wherever the question comes from.

#### Evidence

- Decisions: this ticket, section 2026-12-13 (2 rounds, Q1 to Q5).
- Trigger: a review finding about `##` lines inside a code fence reached the user as a bare question with no example and no effect. It came up during a review, not a grilling.
- `ai-policy-thinking-modes.md` `## Grilling` asked for "a concise body". The policy loads on the triggers `grill me` and `brainstorm` or when a procedure loads it, so it is not necessarily in context during a review.
- `ai-policy-common.md` `## Communication Standards` (always loaded) had no rule for questions to the user. It is read-only, so the plan named it as the file to change.
- `tests/test-thinking-modes-policy.sh` only checks that `## Grilling` exists; `tests/test-common-prose-shape.sh` requires one sentence per bullet and no banned words in the common policy.

#### Decisions (ADR)

- D1: add `### Questions to the User` under `## Communication Standards` in `ai-policy-common.md`.
- D2: the full form is plain words in short sentences with no unexplained term, one real example, what each answer changes, the default the AI proposes, one decision per question, and a recommended answer. A default never settles a decision and never replaces an approval gate.
- D3: the full form applies only when the user decides something with consequences; a routine confirmation stays one short line.
- D4: the rule names review findings: the AI rewrites a finding that needs the user's decision in the full form and never pastes the finding text.
- D5: `## Grilling` points to the common subsection, drops "a concise body", and keeps its numbering, short title, and recommended-answer line.
- D6: no test changes. D7: PATCH release `v7.23.2`.

#### Acceptance Criteria

- AC1: the common policy keeps its shape. Assertion: `tests/test-common-prose-shape.sh` and `validate-policy-authoring.sh` pass.
- AC2: the rule exists once, in the common policy, and `## Grilling` only points to it. Assertion: one-off structural checks at build time (the heading occurs once with at least 5 bullets, exactly one pointer line in `## Grilling`, "concise body" absent); the bullet content is checked by the review reading it, not by a prose match.
- AC3: nothing else breaks. Assertion: `tests/run-all.sh`, `support-files/validate-protocol.sh`, and `tests/test-docs-links.sh` pass.

#### Peer Review Log

- Plan round 1 of 3: CHANGES REQUESTED (5 Major, 1 Minor), all fixed. Round 2 of 3: CHANGES REQUESTED (1 Major, 1 Minor); AC2 got structural checks and a prose match was declined on purpose. Round 3 of 3: APPROVED.
- Implementation round 1 of 3: CHANGES REQUESTED (3 Major). Round 2 of 3: one open item, fixed. Round 3 of 3: APPROVED.

#### Risks and Rollback

- A longer question costs a few more tokens per decision; D3 keeps routine confirmations short.
- The AI must judge whether a question is a decision with consequences; D3 names the criteria.
- Rollback: revert the squash commit.
