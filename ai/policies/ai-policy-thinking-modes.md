# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Thinking Modes

Govern the convergent grilling and divergent brainstorming modes.

## Triggers

- grill me
- brainstorm

## Loading

- Mode: trigger

## Scope

- Apply this policy when the user invokes grilling or brainstorming, or when a procedure uses either mode.
- This policy owns the grilling and brainstorming methods.
- The common policy keeps the thinking-modes invariant.

## Interactive Mode Guard

- Check whether the active session runs in Autopilot, Allow-All, or another autonomous mode before starting grilling, brainstorming, or interactive issue or idea refinement.
- Stop immediately when autonomous execution or an auto-declining Q&A prompt blocks interactive questions.
- Warn the user that autonomous mode conflicts with interactive Q&A, and ask them to switch to interactive mode or reply directly in chat.
- Never fabricate answers or mark a decision settled on the user's behalf when interactive input is blocked.

## Contradiction Resolution

- Compare every new user answer against prior answers and settled decisions in both grilling and brainstorming.
- Pause advancing whenever a new answer conflicts with an earlier answer or settled decision.
- Show both conflicting statements side by side with a brief explanation of the conflict.
- Re-ask the user to resolve which decision stands until zero conflicts remain.

## Grilling

- Trigger convergent grilling with `grill me on this` or `grill this <plan|design|idea>`, or run it inside Pre-Work Gate item 3.
- Apply `## Interactive Mode Guard` and `## Contradiction Resolution` throughout every round.
- Adopt an interviewer role and challenge every assumption rather than acting as a yes-man.
- Propose one recommended answer for each question before asking it so the user reacts instead of inventing one.
- Map the idea as a design tree and work in rounds that ask only decisions whose prerequisites are settled.
- Never place two dependent questions in the same round.
- Reopen any branch invalidated by an answer before asking the next frontier.
- Number each question with a short title so the user can answer by number.
- Put one recommended answer on its own line in each question.
- Write the question body as `### Questions to the User` in `ai-policy-common.md` requires.
- Resolve facts directly by reading files and running read-only checks, using a sub-agent where the protocol allows.
- Leave every decision to the user and never mark a decision settled on the user's behalf.
- Produce a one-paragraph gist that feeds a design document or a next-steps entry.
- Stop when no branch remains unanswered.

## Brainstorming

- Trigger divergent brainstorming with `brainstorm this` or `let's brainstorm <topic>`.
- Apply `## Interactive Mode Guard` and `## Contradiction Resolution` throughout every round.
- Adopt a generative partner role and never reject or criticize raw ideas during divergence.
- Run structured rounds across problem framing, option dimensions, clustering, and shortlist confirmation.
- Capture every option on the problem and the design during the problem framing and option dimensions rounds while deferring judgment.
- Run a brief assumption check between divergence and clustering to surface hidden scope assumptions without killing raw ideas.
- Group related options into themes during clustering once idea flow slows.
- Present the grouped options and a recommended shortlist, and confirm with the user before handing off to Grilling or a design document.

## References

- `ai-policy-common.md` (`## Thinking Modes`).
- `PROCEDURE MANAGE-ISSUES` and `PROCEDURE IMPLEMENT-PLAN`.

<!-- AI-ASSISTANT: READ-ONLY END -->
