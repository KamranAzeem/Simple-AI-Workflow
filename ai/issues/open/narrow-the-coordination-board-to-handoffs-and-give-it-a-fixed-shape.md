Reported: 2026-12-16
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Narrow the coordination board to handoffs, or to handoffs and autonomous agents, and give it a fixed shape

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
