# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Handoffs

Define the handoff contract, the creation review, the autonomous execution rules for a parallel session, and the coordination board that only a handoff session uses.

## Triggers

- handoff standards
- claim and execute the handoff

## Loading

- Mode: trigger

## Scope

- Apply this policy to every handoff file in the Project Handoffs Directory, to the coordination board at the Project Coordination File, and to every session that initializes, claims, executes, or reconciles either artifact.
- Apply the common policy's state-file ownership, outbound content scrub, and branch-gating rules where this policy references them.

## Valid Handoff

- Treat a handoff as valid only when it contains every section in `## Handoff Template`, in order.
- Refuse a handoff that lacks any required section, and name the missing sections to the user.
- Refuse a handoff until `ai-policy-handoff.md` is loaded and the definition is met.
- Keep the `## Verification` section objective and executable.

## Handoff Template

Write the handoff with these sections in this order.

1. **Objective**: State the task, the created date, the author session, the receiver, and the claim instruction.
2. **Authorization**: State what the claim approves and what still needs a question.
3. **Read first**: List the files to read, in order.
4. **Scope**: State the work in scope and the work out of scope, including the three state files, the author's parallel files, and other sessions' files.
5. **Starting facts**: Label each fact as measured on a date, and tell the receiver to verify it.
6. **Steps**: State the work in order.
7. **Binding rules**: Name the policies and project rules that bind the receiver.
8. **Shared output paths**: List each generated artifact and its unique path, and forbid overwriting another run.
9. **Report back**: Require a final message, a `## Completion` note appended to the handoff, and the receiver's board line rewritten to `DONE`.
10. **Review**: Record the reviewer, the date, the verdict, and the review report path.
11. **Verification**: Give executable commands with expected results, and keep read-only checks separate from execution checks.

## Coordination Board Template

- Designate the fenced block below as a normative literal artifact.
- Copy this template when creating a missing **Project Coordination File**, using hyphenated `-` delimiters without em dashes or markdown tables.

```markdown
<!-- COORDINATION-BOARD-HEADER: START -->
**Coordination-board header. Source: `ai-policy-handoff.md`, section `## Coordination Board Template`. Canonical; copy verbatim; do not edit.**

- **Write only:** one line per live handoff claim under `## Active Handoffs`, in the form `- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - CLAIMED: <handoff path>`.
- **Who writes:** only an AI session that works on a handoff. The receiver adds its line when it claims the handoff and rewrites it to `DONE: <output paths>` when it finishes. The orchestrator deletes the line at the next checkpoint, when it records and deletes the handoff.
- **Never write:** a line for a solo session, a sub-agent, or a reviewer; completed work; plans; transcripts; or state-file content.
- **Restore:** if this block is missing or does not match the policy, stop and tell the user. Restore the board from the template only when the user asks.

<!-- COORDINATION-BOARD-HEADER: END -->

# Agent Coordination Board

## Active Handoffs

- None.
```

## Coordination Board

- Use the board only in an AI session that works on a handoff.
- Never use the board in a solo session, in a parallel session with no handoff, in a sub-agent the main session started, or in a reviewer.
- Check that the board starts with the exact header block of `## Coordination Board Template` before the session writes to it.
- Stop and tell the user when the header is missing or differs.
- Restore the board from the template only when the user asks.
- Keep every live claim when restoring: write each one into `## Active Handoffs` in the line format, keep its agent name and claim time, and show the result before writing.
- Add the receiver's line `- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - CLAIMED: <handoff path>` when the receiver claims the handoff, and replace `- None.` with it.
- Rewrite the receiver's own line to `- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - DONE: <output paths>` when the receiver finishes.
- Delete the line at the next checkpoint, when the orchestrator records and deletes the handoff, and write `- None.` when no line remains.
- Keep only live claims on the board.
- Read the board in full immediately before each edit.

## Creation and Review

- Draft the handoff under `ai/artifacts/handoffs/<handoff-slug>/handoff-draft.md`.
- Run a peer review on the draft before writing the final handoff.
- Require the review to answer whether a receiver can start this task from the handoff alone.
- Refuse the final handoff when the review returns CHANGES REQUESTED.
- Write the final handoff to `ai/shared/handoffs/<handoff-slug>.md` only after APPROVED.
- Record the review verdict in the `## Review` section.

## Authorization and Merger

- Approve the branch work and the direct merge to trunk in the handoff only when the review is APPROVED, the Verification passes, and the conditions in `## Conditional Autonomy` are met.
- Do not approve tags, releases, external system writes, or the three state files in the handoff unless the handoff explicitly names them and the user approved them.
- State the merge mode in the handoff, `direct` or `pr`, and default to the project's `## Merge Policy`, else `direct`.
- Require the receiver to record the merge in the handoff's `## Completion` note and to rewrite its board line to `DONE`.
- Require the original orchestrator to record the board and the handoff in the state files at the next checkpoint, then delete the handoff and its board line.

## Conditional Autonomy

- Apply the conditional autonomy only when the handoff is a Valid Handoff, the review is APPROVED, every verification step passes with zero errors, and the receiver's `CLAIMED` line is on the coordination board.
- Authorize the receiver to merge the branch under the handoff's `## Authorization`, and never to write the three state files.
- Require the original orchestrator to own the state files, the checkpoint, and the handoff deletion.
- Fall back to the user's approval when any condition fails.

## Lifecycle

- Draft, review, finalize, claim, execute, verify, and merge in that order.
- Append the `## Completion` note and rewrite the board line to `DONE` after the merge.
- Leave the handoff file in place for the original orchestrator to record and delete.
- Never write the three state files from the receiving session.
- Report the merge and the completion in the `## Completion` note and on the `DONE` board line.

## Shared Output Paths

- Write each generated artifact under `ai/artifacts/handoffs/<handoff-slug>/`, unless the task changes project files or the user names another path.
- Check that the path does not exist before writing, and choose a new path when it does.
- Never overwrite another run's file.
- Record the actual output path in the `## Completion` note and the final message.

## Outbound Scrub

- Treat the handoff as internal by default, and keep names and infrastructure detail when the audience is the same.
- Apply `## Outbound Content Scrub` to the exact handoff text only when the handoff leaves the project.
- Keep secrets out of every handoff, including the `## Verification` commands.
- Read the names list from the settings file at run time, and never embed it in the handoff.

## Load Behavior

- Load `ai-policy-handoff.md` when the user says a trigger phrase, including the receiver start phrase `claim and execute the handoff at <path>`.
- Load `ai-policy-handoff.md` explicitly in `PROCEDURE CREATE-HANDOFF`, and in `PROCEDURE BOOTSTRAP-PROJECT` when creating a missing coordination board.
- Do not add this policy to `## Active Expertise`.
- Do not auto-load this policy in `PROCEDURE LOAD-CONTEXT`.

## References

- `ai-policy-common.md` (`## State File Ownership Protocol`, `## Outbound Content Scrub`, `## Feature Development and Branch-Gating`).
- `ai-policy-code-review.md` (`## Review Dimensions`).
- `PROCEDURE CREATE-HANDOFF`, `PROCEDURE BOOTSTRAP-PROJECT`, and `PROCEDURE RUN-PEER-REVIEW`.

<!-- AI-ASSISTANT: READ-ONLY END -->
