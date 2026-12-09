Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: L)
Label:
URL:
Blocked by:
Summary: Foundation for a readable slide deck: one type scale, a rendered-size gate that fails on small text and labels, canvas-based image sizing, and the child tickets for the diagram redraws

Description:

## Problem

- Slide text and diagram labels are hard to read on a projector. Body text is 2.4rem (38.4 canvas px), but the appendix, diagram subtitles, section slides, and the title slide use 1.5rem to 2.1rem, and legacy diagram labels display at about 20 px, half the body size.
- Nothing fails when text or a label is too small: `support-files/audit-slides.sh` exits `0` on overflow and measures no font size; `tests/test-docs-audit.sh` guards labels only for source-backed diagrams and one legacy file.
- Images size in `vh` units, so the displayed size changes with the browser window, and the template matches slide titles for six special cases.

## Scope

- One type scale: no slide text smaller than the 2.4rem body (appendix re-paginated, diagram subtitles moved to speaker notes, the project-tree slide split).
- A rendered-size gate in `support-files/audit-slides.sh`: overflow, clipping, text below body, diagram labels below 95% of body (`36.48` canvas px), labels out of frame or overlapping, and text overlapping an image; legacy diagrams are measured and exempt until their batch converts them.
- Canvas-pixel image sizes and content-shape styling in `support-files/slides-html.template.html`.
- The presentation-policy update, the protocol ADR entry, and release `v7.21.0`.
- Six child tickets, one per batch of legacy diagrams to redraw in D2. They close the epic `readable-slide-deck-type-scale-and-diagrams.md`.

## Acceptance criteria

- The acceptance criteria and check script in the plan `ai/plans/readable-slide-deck-foundation-type-scale-and-gate.md` pass, including `bash support-files/audit-slides.sh` reporting zero defects on the real deck at 1920x1080.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh`, and `bash tests/run-all.sh` pass.

## Plan

- 2026-12-09: `ai/plans/readable-slide-deck-foundation-type-scale-and-gate.md`.
