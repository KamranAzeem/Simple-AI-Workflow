Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 1 in D2 (assistant and memory) to pass the rendered-size gate

Description:

## Diagrams

- `ai-nutshell`
- `context-window`
- `memory-gap`
- `blackbox-state`
- `out-of-band`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.
- Note that `blackbox-state` is shared with `docs/workflow-guide.md`; keep its meaning intact across both files.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Grilled scope decisions (no speaker notes used on any slide; split `context-window` into two D2 diagrams and split `out-of-band` into tree diagram + concise bullet slide) and planned at `ai/plans/readable-slide-diagrams-batch-1-assistant-and-memory.md`. Plan review `ai/code-review-reports/2026-12-10_00-34_review-01.md` **APPROVED**.
