Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: Re-ask contradicting answers in brainstorming/grilling and guard against Autopilot mode during interactive Q&A

Description:

## Problem

1. During `brainstorm` (and `grill me`), if a user's answer contradicts an earlier answer, the contradiction is not explicitly required to be called out and re-asked until resolved, leaving conflicting design inputs.
2. When the user's AI assistant is running in an autonomous mode such as Autopilot or Allow-All tool calls during brainstorming, grilling, or interactive issue/idea refinement, the assistant may assume the user is away and invent answers instead of letting the user decide.

## Scope

- **Contradiction detection and structured brainstorming**: take inspiration from `## Grilling` (clear rounds or numbered convergence checks, explicit assumptions challenge, and structured handoff) and update `ai-policy-thinking-modes.md` (`## Grilling` and `## Brainstorming`) so whenever a new answer contradicts an earlier answer or settled decision, the AI flags the exact conflict and re-asks the question until resolved with zero conflicting decisions remaining.
- **Interactive mode guard for Q&A sessions**: update `ai-policy-thinking-modes.md` and `ai-policy-common.md` (`## Thinking Modes`) so when the AI detects it is operating in Autopilot / Allow-All / autonomous mode at the start of brainstorming, grilling, or interactive issue/idea work, it alerts the user that autonomous mode conflicts with interactive Q&A, asks the user to switch to an interactive mode before continuing (or avoids assuming answers on the user's behalf), and never fabricates user decisions.
- Update `design-docs/protocol-decisions.md`, `tests/test-thinking-modes-policy.sh`, and `docs/workflow-guide.md` during implementation.

## Acceptance criteria

- `ai-policy-thinking-modes.md` explicitly requires flagging contradictions against prior answers and re-asking until resolved in both `## Brainstorming` and `## Grilling`.
- `ai/policies/ai-policy-thinking-modes.md` and `ai/policies/ai-policy-common.md` require checking for Autopilot / Allow-All autonomous execution before Q&A and asking the user to switch to Interactive mode instead of assuming answers.
- `tests/test-thinking-modes-policy.sh`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan drafted at `ai/plans/thinking-modes-contradiction-reask-and-interactive-mode-guard.md`.
