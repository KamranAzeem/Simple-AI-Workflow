Reported: 2026-12-12
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Tell the checkpoint writer to keep fenced code out of the diary

Description:

During the v7.23.0 review, fenced code blocks in diary text raised a question: should a `##` line inside a fence count as a heading? It never does. The better fix is that no fenced code reaches the diary at all.

Evidence (2026-12-12):

- No state file holds a code fence. Among the diaries, only `ai/daily-checkpoints/2026-11-25.md` does (18 fence lines).
- `ai-policy-common.md` (`## Markdown Output`) tells the writer to put multi-line commands in fenced blocks in any markdown file, and the checkpoint procedure does not override it for the diary.

Decision (user, 2026-12-12):

- Add one rule to `STEP-DAILY-CHECKPOINT-FILE` in `write-checkpoint.md`: the diary holds short bullets only, with no fenced code, table, or command.
- Keep the existing fence-skipping code in the checkpoint checkers; skipping a `#` line inside a fence is correct. Add no new checker rule.
- Release as PATCH `v7.23.1`.

Acceptance criteria:

- `write-checkpoint.md` says the diary never holds a fenced code block, table, or command.
- The checkpoint checkers are unchanged and still pass.

---
2026-12-12
Plan attached below. No separate plan file or plan review round: the user reviewed and approved the plan in chat, and the diff is one procedure sentence.

## Implementation Plan

### Plan: Tell the checkpoint writer to keep fenced code out of the diary

#### Goal

- The diary never holds a fenced code block, a table, or a command.

#### Evidence

- No state file holds a code fence; among the diaries, only `2026-11-25.md` does. The common policy asks for fenced blocks in any markdown file, and the checkpoint procedure did not override it for the diary.

#### Decisions (ADR)

- D1: add one sentence to `STEP-DAILY-CHECKPOINT-FILE` in `write-checkpoint.md`.
- D2: keep the existing fence-skipping in the checkers; add no checker rule.
- D3: one sentence in the `2026-12-12` ADR; PATCH release `v7.23.1`.

#### Acceptance Criteria

- AC1: `write-checkpoint.md` says the diary never holds a fenced code block, table, or command. Assertion: `validate-policy-authoring.sh` passes on it.
- AC2: The checkers are unchanged. Assertion: `bash tests/run-all.sh` passes.

#### Risks and Rollback

- A writer could still add a fence; `CK-09` then fails on a fenced heading line, and the fix is a one-line edit. Rollback: revert the squash commit.
