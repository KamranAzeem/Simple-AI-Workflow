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
