Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 4 in D2 (skills, quality, and jobs) to pass the rendered-size gate

Description:

## Diagrams

- `knowledge-skills`
- `skills-layers`
- `quality-loop`
- `six-jobs`
- `straight-vs-zigzag`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.
- Note that `skills-layers` is shared with `docs/workflow-guide.md`; keep its meaning intact across both files.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 4 grilling recommendations (`six-jobs` 1 compact 3x2 slide, `knowledge-skills` fixing `User & Workflow` roots with `~/.ai/skills/` and keeping 1 shared diagram across slides 37 and 55, condensed `skills-layers`, `quality-loop`, and `straight-vs-zigzag` on 1 slide each). Planned in `ai/plans/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md`; plan review `ai/code-review-reports/2026-12-10_02-06_review-07.md` **APPROVED**.
