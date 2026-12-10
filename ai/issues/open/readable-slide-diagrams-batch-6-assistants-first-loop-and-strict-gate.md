Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md, readable-slide-diagrams-batch-1-assistant-and-memory.md, readable-slide-diagrams-batch-2-brain-ladder-and-roles.md, readable-slide-diagrams-batch-3-loop-roots-and-scopes.md, readable-slide-diagrams-batch-4-skills-quality-and-jobs.md, readable-slide-diagrams-batch-5-routing-safety-and-team.md
Summary: Redraw slide diagrams batch 6 in D2 (assistants and first loop), move the road-trip list, and enforce the strict gate

Description:

## Diagrams

- `road-trip`
- `first-loop`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.
- Put the road-trip list into the `road-trip` diagram or its speaker note so the slide uses the standard `diagram-slide` size.
- Remove the `legacy` status from `docs/slides/diagrams/manifest.tsv` and remove the legacy exemption from `support-files/audit-slides.sh` and `ai/policies/ai-policy-presentation.md`.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- The manifest has no legacy row.
- `bash support-files/audit-slides.sh` fails on a legacy row.
- The road-trip slide has no list and uses the diagram-slide size.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 6 grilling choices (`road-trip` list moved inside `road-trip.d2` on 1 `.diagram-slide`, `first-loop.d2` on 1 slide, strict source-only gate across `audit-slides.sh`, `build-slide-diagrams.sh`, `manifest.tsv`, `ai-policy-presentation.md` + ADR, `slide-deck-visual-system.md`, and `tests/test-docs-audit.sh`, plus `v7.21.1` PATCH release closing both Batch 6 and the epic). Planned in `ai/plans/readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md`; plan review `ai/code-review-reports/2026-12-10_02-46_review-11.md` **APPROVED**.
