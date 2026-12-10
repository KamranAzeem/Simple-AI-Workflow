Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 3 in D2 (loop, roots, and scopes) to pass the rendered-size gate

Description:

## Diagrams

- `architect-solution`
- `daily-loop`
- `three-roots`
- `two-scopes`
- `compliance`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 3 grilling choices (`three-roots` top-level folders on 1 slide, `daily-loop` straight/right-angle flow with `Plan the issue (with grilling / brainstorming)`, condensed `architect-solution`, `two-scopes`, and `compliance`, plus `(with grilling / brainstorming)` text updates in slides and guide) and planned at `ai/plans/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md`. Plan review `ai/code-review-reports/2026-12-10_01-19_review-05.md` **APPROVED**.
