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
