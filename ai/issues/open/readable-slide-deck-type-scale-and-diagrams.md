Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: XL)
Label:
URL:
Blocked by: slide-deck-ordering-and-flow-improvements.md
Summary: Make the slide deck readable on a projector: larger type, diagram labels as large as body text, straight arrows, and a cheaper presentation workflow

Description:

## Problem

- Slide text and diagram labels are hard to read on a projector or large screen. This is a long-standing complaint, and past deck iterations were slow and token heavy without fixing it.
- Slide body text is 2.4rem (about 38 units on the 1600-wide canvas), but diagram slides, the appendix, section slides, and the title slide drop to 1.9rem, 1.65rem, and 1.5rem.
- All 28 diagrams are legacy hand-authored SVGs. Their effective label size is about 24 to 27 units (an internal CSS map raises raw `font-size="14"` to `24px`), so diagram labels are about 60% of body text size.
- Several flow diagrams use awkward curved arrows.
- `tests/test-docs-audit.sh` checks the 32-unit floor only on source-backed diagrams (none exist yet) and the 24-unit floor only on `moe-routing.svg`; the other legacy SVGs have no size guard.
- `support-files/slides-html.template.html` carries per-slide CSS special cases matched on slide titles; each one is a hidden coupling that makes edits costly.

## Scope

- Raise the type scale so no slide text is smaller than the body size on diagram, section, appendix, and title slides, and verify `0` overflow.
- Set one diagram rule: a label is never smaller than slide body text (about 40 units on the 1600-wide canvas).
- Redraw the legacy diagrams in D2 with straight or right-angle connectors, reusing the theme from the compaction pilot in `slide-deck-ordering-and-flow-improvements.md`; split into child tickets by batch before implementation (size `XL`).
- Make `tests/test-docs-audit.sh` enforce the label floor on every referenced SVG, legacy included.
- Update `ai-policy-presentation.md` for low-cost iteration: the Markdown deck stays plain (no embedded HTML or CSS), per-slide template special cases are avoided, and only changed slides are rebuilt and inspected.

## Acceptance criteria

- On a 1920x1080 render, no slide text is smaller than the body size, and `bash support-files/audit-slides.sh` reports `0` overflow.
- Every referenced diagram is source-backed with labels at or above the agreed floor, and `tests/test-docs-audit.sh` fails when any referenced SVG has a label below the floor.
- No diagram uses curved or squiggly connectors.
- `docs/simple-ai-workflow-slides.md` contains no HTML tags, and the presentation policy states the plain-Markdown and changed-slide-only rules.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh`, and `bash tests/run-all.sh` pass.
