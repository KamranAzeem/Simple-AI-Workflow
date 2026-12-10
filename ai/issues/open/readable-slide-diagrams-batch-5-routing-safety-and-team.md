Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 5 in D2 (routing, safety, and team) to pass the rendered-size gate

Description:

## Diagrams

- `moe-routing`
- `git-safety`
- `before-after`
- `team-gate`
- `team-publish`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 5 grilling choices (all 5 diagrams on 1 slide each within `<= 300` chars; `before-after` updated with `Plan the issue (with grilling / brainstorming)` and 1 trimmed `BEFORE` line). Planned in `ai/plans/readable-slide-diagrams-batch-5-routing-safety-and-team.md`; plan review `ai/code-review-reports/2026-12-10_02-22_review-09.md` **APPROVED**.
