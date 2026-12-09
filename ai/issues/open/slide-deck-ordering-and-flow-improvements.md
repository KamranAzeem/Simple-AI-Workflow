Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Reorder misplaced slides after Part 2 divider and improve slide-deck narrative flow

Description:

## Problem

Five operational and onboarding slides currently sit directly after `## Part 2: The Solution` and before `## Solution: Concepts` in `docs/simple-ai-workflow-slides.md`:

- `## Enter Simple-AI-Workflow: ready in five minutes`
- `## Seven steps from clone to your first task`
- `## Brainstorm and grill before you write code`
- `## Backups, restore, and moving computers stay simple`
- `## Triage PRs and open issues before you review or plan`

These slides introduce setup steps, thinking modes, backups, and triage before the deck establishes the core mental model (`## Solution: Concepts`) and the protocol loop (`## Solution: The Workflow`), and overlap with `## Five minutes to the first loop` and `## Part 3: How to Use This Workflow`. Additional slide-deck narrative, flow, and visual improvements are also needed and should be reviewed together during planning.

## Scope

- Audit the full narrative sequence of `docs/simple-ai-workflow-slides.md` against `ai-policy-presentation.md` (`## Narrative`).
- Relocate or consolidate the five misplaced slides between `## Part 2: The Solution` and `## Solution: Concepts` into their proper sections (`## Solution: The Workflow`, `## Five minutes to the first loop`, or `## Part 3: How to Use This Workflow`).
- Identify and apply any additional slide flow, duplication, or presentation improvements agreed with the user during planning.
- Rebuild `docs/slides/simple-ai-workflow-slides.html` and verify `0` overflow.

## Acceptance criteria

- `## Part 2: The Solution` flows directly into `## Solution: Concepts` (or only a high-level overview before Concepts), with onboarding steps, brainstorming/grilling, backups/restore, and triage placed in their logical narrative positions without redundant overlap.
- All user-agreed slide-deck improvements from planning are applied cleanly in `docs/simple-ai-workflow-slides.md` and rebuilt into `docs/slides/simple-ai-workflow-slides.html`.
- `bash support-files/audit-slides.sh` (`0` overflow), `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-09
Plan: `ai/plans/slide-deck-ordering-and-flow-improvements.md`. Scope agreed with the user: a `## Every pain has an answer` overview, four slide moves and merges, and a four-window D2 compaction diagram (40-unit labels) added to the slides, the guide, and README. Font scale, arrow style, and presentation-policy work moved to `ai/issues/open/readable-slide-deck-type-scale-and-diagrams.md`.
