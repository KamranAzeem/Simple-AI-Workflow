# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Presentation

Apply one presentation standard to every slide deck and its diagrams.

## Triggers

- presentation standards

## Loading

- Mode: trigger

## Scope

- Apply this policy to a slide deck, a talk, a handout, and the diagrams in them.
- This policy owns the narrative shape, the layout, the type and palette, the source of truth, the diagram pipeline, and the review.
- The project-specific visual system stays in the project knowledge.
- The common policy keeps the presentation invariant and points here.

## Narrative

- Make the slide title the assertion.
- Use a Problem, Solution, Proof arc when it fits.
- Keep one idea per slide.
- Make the appendix a complete reference catalog when the deck is a reference.

## Layout

- Use a full-slide diagram when the visual is the point.
- Bound the text and do not build a bullet wall.
- Remove the bullet list and the paragraph when the diagram carries the slide.

## Template

- Size an image in canvas pixels and never in viewport units.
- Style a slide by its content shape, by being the first slide, or by a Part or Appendix heading, and never by another title.

## Type and Palette

- Use one body text size of 2.4rem on every slide.
- Keep every slide text element at the body text size or larger, except the slide number and the controls.
- Use the teal and slate palette.
- Do not add stock art.

## Source of Truth

- Keep the Markdown deck free of HTML tags and CSS.
- Treat the Markdown deck as canonical.
- Generate the HTML deck from the Markdown.
- Keep each diagram source beside the generated SVG.
- Rebuild the HTML deck only when the user asks to build, render, audit, or review it.

## Diagram Pipeline

- Keep every diagram label at 95% of the body text size or larger, measured on the rendered slide.
- Keep every diagram label inside its frame and clear of every other label.
- Draw every diagram connector straight or at right angles.
- Use D2 by default.
- Use Mermaid only for a flow or sequence that D2 handles poorly.
- Keep one source per diagram in `docs/slides/diagrams/src/`.
- Record each diagram as source-backed in `docs/slides/diagrams/manifest.tsv`.
- Generate the SVG with `bash support-files/build-slide-diagrams.sh`.
- Never hand-edit a generated SVG.

## Review

- Run the steps in this section only when the user asks to build, render, audit, or review the deck.
- Run the static guard.
- Rebuild the HTML deck.
- Run the render.
- Run the full gate once, with `bash support-files/audit-slides.sh`, after the rebuild.
- Inspect only the changed or flagged slides.
- Run one diff-scoped peer review.
- Do not read every rendered PNG in a full pass.
- Target under 15 minutes for a full build, render, and review.

## References

- `ai-policy-common.md` (`## Markdown Output`).
- `ai-policy-meta.md` (`## Procedure and Policy Authoring`).
- `PROCEDURE IMPLEMENT-PLAN`.

<!-- AI-ASSISTANT: READ-ONLY END -->
