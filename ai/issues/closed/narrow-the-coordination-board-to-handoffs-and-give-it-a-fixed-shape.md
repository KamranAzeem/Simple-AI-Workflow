Reported: 2026-12-16
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Make the handoff policy a trigger plug-in, limit the coordination board to handoff sessions, and give it a fixed verbatim shape

Description:

The coordination board (`ai/shared/coordination.md`) is meant for handoffs. During the v7.31.0 build the AI wrote a completion entry to it for a solo session with no handoff and no second agent, because the rules read as general.

What the text says today:

- `ai-policy-meta.md`, `## Reporting and Logging`: "Report completed work on the coordination board." It has no handoff condition and applies to every session in this repository.
- `ai-policy-common.md`, `## Agent-to-Agent (A2A) Coordination`, item 3: record ownership on the board before starting a task. It also has no handoff condition.
- `ai-policy-common.md`, `## State File Ownership Protocol`: the orchestrator reads the board for awareness, and non-orchestrator agents report through it. This frames the board as a multi-agent channel.
- `ai-policy-handoff.md`: the board template, and the receiver rules that record the merge on the board.
- `ai-policy-code-review.md`: the stuck report goes to the board in an unattended run (autopilot, Allow-All, or a handoff receiver).
- Reads that stay: `PROCEDURE LOAD-CONTEXT` (`STEP-LOADING`), `PROCEDURE WRITE-CHECKPOINT` (`STEP-INBOUND-RECONCILE`), and `PROCEDURE POST-COMPACTION-RECOVERY` (`STEP-READ-COORDINATION`).
- The live board holds about a dozen solo-session DONE entries from earlier tickets, which shows the general reading in practice.

The owner's direction (2026-12-16):

- Narrow the use of the board to handoffs, or perhaps to handoffs plus autonomous agents. The owner will decide which later.
- Give the board a fixed shape, like the state files, so that it says what to write and what not to write.

Points to settle when planning:

- Scope: handoffs only, or handoffs plus unattended or autonomous runs (the review policy's stuck report already writes there for an unattended run).
- Whether the orchestrator of a solo session writes to the board at all.
- Which rules change: `ai-policy-meta.md` line on reporting completed work, and the task-claiming item in `ai-policy-common.md`; whether the common policy's wording follows the handoff policy.
- The fixed shape: a canonical header block like the state files (what to write, what never to write, who writes, how to repair), and one entry format for claim and clear. The template in `ai-policy-handoff.md` (`## Coordination Board Template`) already has `## Protocol` entry lines, and the live file in this repository differs from it.
- Whether the shape is verified by `support-files/validate-protocol.sh` or a structural test, and whether the repair story reuses `repair state files`.
- Existing solo entries on the live board: keep them as history or clear them.
- Related ticket with the same idea for knowledge files: `ai/issues/open/knowledge-file-header-says-what-to-write-and-what-not-to-write.md`. Ask first whether a weaker-model failure has been shown, as that sibling's notes say.

Acceptance criteria (draft, to be tightened):

- The rules name when a session writes to the board, and a solo session with no handoff writes nothing.
- The board carries a fixed, visible shape that says what to write and what not to write.
- The meta, common, and handoff policies agree on the same scope.
- Every procedure that reads the board still works unchanged.
- The change reaches downstream projects through the sync, so the release notes say so if `AGENTS.md` or a shipped policy changes.

---
2026-12-16
Filed from the owner's request after the AI wrote a solo-session entry to the board. Not planned yet. The duplicate scan found no overlapping local or GitHub ticket; the related knowledge-header ticket is linked above.

2026-12-16
Grilled in three rounds; the owner settled these decisions (they replace the open points and the draft criteria above where they differ):

- Scope: the board is for AI assistants that work on a handoff, explicitly, and for nothing else. A sub-agent that the main session starts is part of that session and never writes the board. A reviewer never uses the board, because review reports and chat already carry its output. A parallel session with no handoff has no board entry.
- Home: `ai-policy-handoff.md` becomes a trigger plug-in like the other trigger policies: `Mode: trigger`, with the triggers `handoff standards` and `claim and execute the handoff`, and the guard, `## Triggers`, `## Loading`, `## Scope` shape of the authoring standard. `PROCEDURE CREATE-HANDOFF` and bootstrap keep loading it explicitly. The receiver no longer types `load ai-policy-handoff.md` first.
- Common and meta policies: all handoff and board text comes out: `ai-policy-common.md` task claiming and the valid-handoff refusal items (A2A items 3 and 4) and the reporting-channel bullet in `## State File Ownership Protocol`, and `ai-policy-meta.md` line 63. The one exception is the sentence in `## Feature Development and Branch-Gating` that lets a valid handoff carry its own trunk-merge authorization; it stays, because a domain policy may not loosen the common approval rule. The four state-file headers keep their words "other agents report on the coordination board" (still true for receivers), so no project needs `repair state files`.
- Code review: `ai-policy-code-review.md` stops writing the stuck report to the board; the stuck report goes to chat only, and the repair-procedure line is reworded to match.
- Board shape: the board file starts with a visible header block (what to write, what never to write, who writes, and a restore instruction), then one fixed `## Active Handoffs` list. The header and the template are stored verbatim in `ai-policy-handoff.md` under `## Coordination Board Template`. A line is `- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - CLAIMED: <handoff path>`; the receiver rewrites its own line to `DONE: <output paths>` when it finishes, and the orchestrator deletes the line at checkpoint when it records and deletes the handoff. The board lists live claims only.
- Enforcement: policy text only, no validator check (end users do not run the validator). Before it writes, a handoff session checks that the board starts with the exact header; on a mismatch it stops, tells the user, and restores the board from the template only when the user asks.
- Existing boards: no code, boot warning, or sync step. The announcement says to replace `ai/shared/coordination.md` with the template when asked, by hand or by asking the AI. When the old board still holds a live claim, the replacement keeps it: the AI writes the template and restores each live claim into `## Active Handoffs` in the new line format (`- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - CLAIMED: <handoff path>`), keeping the agent name and the claim time, and shows the result before it writes (owner decision, 2026-12-16). Not covered, for the user to decide: an old DONE line whose handoff still waits for the next checkpoint; it is not a live claim and is not restored.
- This repository's live board: replaced by the new template, dropping the 12 solo DONE lines (their work is in the state files and the diary).
- Docs: `docs/workflow-guide.md` (lines 54, 79, 84), `docs/multi-agent-runbook.md` (steps 1.4 and 3.3, the takeaway, and the `load ai-policy-handoff.md` line), and the slide Markdown (lines 886 and 944) change to match; the committed HTML deck is not rebuilt unless asked.
- Tests and checks to keep green: `tests/test-create-handoff.sh` (template and section pins), `support-files/validate-protocol.sh` (`## Valid Handoff`), the trigger namespace check, and the policy-loading checks. No new validator check and no wording pin.
- Release: v7.31.1 (PATCH), with an ADR entry that amends 2026-12-08 (board shape) and 2026-11-13 (handoffs), an announcement that carries the board-replacement note, the README banner, and a GitHub Release. `AGENTS.md` does not change, so users only pull. Drafts go to the owner before the final files are written.

Gist: the handoff policy becomes a trigger plug-in that alone owns the coordination board, so a solo session or a reviewer never loads a rule that tells it to write there; the board carries a verbatim header and one fixed list of live handoff claims; common and meta lose all handoff text except the trunk-merge exception; the change ships as v7.31.1.

2026-12-16
Plan attached below (size M). Plan review APPROVED in round 2 of 3 (reviews 87 and 88). The plan names one case it does not cover: an old DONE line whose handoff still waits for a checkpoint is not restored on board replacement.

2026-12-16
Implemented for v7.31.1 on `feature/narrow-the-coordination-board-to-handoffs`; implementation review 89 APPROVED in round 1 (2 Minor notes and 1 Suggestion applied); validator 8/8, suite 34/34. Closed with the merge.

## Implementation Plan

### Goal

- Only a session that works on a handoff reads or writes the coordination board, and the board has one fixed, visible shape that a weak model can copy and check.
- Size M (AI estimate), severity P3 (AI estimate).

### Evidence

- Read in full: `ai-policy-handoff.md`, `ai-policy-common.md`, `ai-policy-meta.md`, `ai-policy-code-review.md`, `ai-policy-issue-management.md`, `ai-policy-thinking-modes.md`, `create-handoff.md`, `bootstrap-project.md`, `write-checkpoint.md`, `post-compaction-recovery.md`, `load-context.md`, the ticket, and the live board.
- Reference search over `ai/`, `AGENTS.md`, `README.md`, `support-files/`, `tests/`, `docs/`, and `design-docs/` for the board and handoff names; every hit is in the deltas or named unchanged.
- Baseline: `bash tests/test-create-handoff.sh` passed on `master` before any change.
- Measured on 2026-12-16: the live board held 12 solo DONE lines and one "DONE (merge pending)" line, and no live claim; `ai/shared/handoffs/` was empty.
- Closing impact read found these extra deltas: the guide, runbook, and slide lines; the receiver phrase in the guide; the board pins in `tests/test-create-handoff.sh`; the header may name the policy by file name only (`tests/test-protocol-references.sh`); the 2026-12-12 loop-cap ADR amended.

### Decisions (ADR)

1. **Scope.** Only an AI session that works on a handoff uses the board. A sub-agent the main session starts is part of that session and never uses it. A reviewer never uses it. A solo or parallel session with no handoff has no board line.
2. **Home.** `ai-policy-handoff.md` becomes `Mode: trigger` with the triggers `handoff standards` and `claim and execute the handoff`, in the authoring-standard shape. `PROCEDURE CREATE-HANDOFF` and `PROCEDURE BOOTSTRAP-PROJECT` still load it explicitly. The receiver no longer types `load ai-policy-handoff.md`.
3. **Common and meta lose all handoff and board text.** Removed: A2A items 3 and 4, the board bullets in `## State File Ownership Protocol`, and meta's board reporting line. One sentence stays in `## Feature Development and Branch-Gating` (a valid handoff may carry its own trunk-merge authorization). The four canonical state-file headers keep "other agents report on the coordination board", so no project needs `repair state files`.
4. **Code review.** The stuck report no longer goes to the board; it goes to chat, and the repair-procedure line says the report goes to the repair report.
5. **Board shape, stored verbatim in `ai-policy-handoff.md` under `## Coordination Board Template`.** A header block between `COORDINATION-BOARD-HEADER` START and END markers, one H1, and one `## Active Handoffs` list. A line is `- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - CLAIMED: <handoff path>`; the receiver rewrites it to `DONE: <output paths>`; the orchestrator deletes it at checkpoint. The board lists live claims only; an empty board holds `- None.`.
6. **Enforcement is policy text only.** A handoff session checks the exact header before it writes, stops and tells the user on a mismatch, and restores the board only when the user asks.
7. **Existing boards.** The announcement tells users to replace `ai/shared/coordination.md` with the template when they ask. The replacement keeps each live claim in the new line format and shows the result before it writes. This repository's board is replaced the same way and its solo DONE lines are dropped.
8. **Not covered.** An old DONE line whose handoff still waits for the next checkpoint is not a live claim and is not restored.
9. **Release.** v7.31.1 (PATCH): ADR entry amending 2026-12-08, 2026-11-13, and 2026-12-12; announcement with the replacement note; README banner; GitHub Release. `AGENTS.md` does not change.

### Deltas

- `ai-policy-handoff.md`: guard, triggers, loading, template, new `## Coordination Board` section, and the claim and clear wording moved to `CLAIMED` and `DONE`.
- `ai-policy-common.md`, `ai-policy-meta.md`, `ai-policy-code-review.md`: board text removed or reworded as in decisions 3 and 4.
- `create-handoff.md`: start phrases are `load context` and `claim and execute the handoff at <path>`.
- `write-checkpoint.md`: `STEP-INBOUND-RECONCILE` also deletes the handoff's board line.
- `ai/shared/coordination.md`: replaced by the template.
- `tests/test-create-handoff.sh`, `tests/test-policy-load-paths.sh`: pins moved to the new shape, trigger, and mode.
- `docs/workflow-guide.md`, `docs/multi-agent-runbook.md`, `docs/simple-ai-workflow-slides.md`: reworded to the handoff-only board; the HTML deck is not rebuilt.
- `design-docs/protocol-decisions.md`: new ADR heading and `ADR-INDEX` line.
- `docs/announcements/v7.31.1.md` new; `README.md` banner.

### Acceptance Criteria

1. `ai-policy-handoff.md` declares `Mode: trigger` and the two triggers, and `tests/test-policy-load-paths.sh` reports `mode=trigger` for it.
2. The trigger namespace has no duplicate or overlap (`validate-policy-authoring.sh --triggers`).
3. The template block holds the header markers, one `## Active Handoffs` list, and the `CLAIMED:` format, with no em dash and no table; `tests/test-create-handoff.sh` checks each token on the extracted block.
4. `ai-policy-handoff.md` has a `## Coordination Board` section that limits the board to handoff sessions, names sub-agents and reviewers as never using it, and states the exact-header check and restore-on-request; an anchored pin checks the heading and the implementation review checks the content.
5. Common, meta, and code-review no longer tell a non-handoff session to read or write the board (search for `coordination board` and `Coordination File`: only the four state-file headers remain); the Branch-Gating sentence stays.
6. `create-handoff.md` lists the two start phrases and no `load ai-policy-handoff.md`; a present pin and an absent pin check it.
7. `STEP-INBOUND-RECONCILE` deletes the board line with the handoff (implementation review).
8. `ai/shared/coordination.md` equals the template block (one-time diff).
9. The guide, runbook, and slide Markdown carry none of the six old phrases (search), and `tests/test-docs-links.sh` and `tests/test-docs-audit.sh` pass.
10. The ADR heading and `ADR-INDEX` line match and name the three amended entries; the README banner links to `docs/announcements/v7.31.1.md`, which carries the board-replacement note.
11. `bash tests/run-all.sh` and `bash support-files/validate-protocol.sh` pass.

### Verification

- Targeted: `tests/test-create-handoff.sh`, `test-policy-load-paths.sh`, `test-protocol-index.sh`, `test-docs-links.sh`, `test-docs-audit.sh`; `validate-policy-authoring.sh` on each changed policy and procedure, then `--triggers`; `markdownlint-cli2` on each changed `.md` file.
- Once at the end: `bash tests/run-all.sh` and `bash support-files/validate-protocol.sh`; `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint` before the commit.

### Peer Review Log

- Plan review round 1 of 3: CHANGES REQUESTED (4 Major, 5 Minor), review-87; all fixed.
- Plan review round 2 of 3: APPROVED (0 Critical, 0 Major), review-88.
- Implementation review round 1 of 3: APPROVED (0 Critical, 0 Major, 2 Minor, 1 Suggestion), review-89; all three notes applied.

### Risks and Rollback

- Risk: nothing enforces the header check at run time (policy text only, the owner's choice).
- Risk: a project with an old board keeps the old shape until the user asks for a replacement; a receiver's exact-header check then stops and tells the user.
- Risk: the committed HTML deck keeps the old board line until the user asks for a rebuild (accepted lag).
- Does not cover: an old DONE line whose handoff still waits for a checkpoint.
- Rollback: revert the squash commit.

### Close Sequence

- Repository: the workflow clone, base ref `master`, merge mode `direct`; branch `feature/narrow-the-coordination-board-to-handoffs`.
- Release: v7.31.1 after the owner approves the drafts; annotated tag on `master`, push `master` and the tag, publish the GitHub Release.
