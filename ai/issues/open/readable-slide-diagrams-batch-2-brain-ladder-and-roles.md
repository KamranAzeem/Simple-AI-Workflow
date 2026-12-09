Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 2 in D2 (brain, ladder, and roles) to pass the rendered-size gate

Description:

## Diagrams

- `project-brain`
- `is-isnot`
- `ai-ladder`
- `root-files`
- `architect-peer`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.
- Keep the six levels in `ai-ladder` (level 2 marked for the workflow; levels 3 to 5 unlabelled).

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 2 scope in Q&A (5 single-slide redraws, fix stale `shared/knowledge/` to `ai/knowledge/`, include `Plans the issue with human - using grilling/brainstorming` in `architect-peer`) and planned at `ai/plans/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md`. Plan review `ai/code-review-reports/2026-12-10_00-59_review-03.md` **APPROVED**.
