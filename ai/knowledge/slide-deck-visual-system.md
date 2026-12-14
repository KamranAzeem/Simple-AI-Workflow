> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.

# Slide deck visual system

## Context

The slide deck is the canonical Markdown story, with its SVGs beside it. The HTML deck and the headless renderer turn it into per-slide PNGs for review. The deck teaches the protocol and doubles as a reference.

## Rule or Fix

- Use one body text size of 2.4rem (38.4 canvas px) across every slide, including the appendix, section slides, title slide, code blocks, and about slides; keep diagram-slide titles at 3.3rem and move diagram subtitles to speaker notes.
- Keep every spoken talking point visible on the slides (either inside a <= 300-char diagram or by splitting dense/two-idea diagrams into extra slides); never rely on speaker notes for spoken content because the presenter does not use speaker notes.
- Size images in canvas pixels (756px diagram-slide cap, 450px generic image cap) and never in viewport (`vh`) units. Keep every diagram label at 95% of body text size or larger (36.48 canvas px), inside its outer and nested viewports, and clear of neighboring labels; every referenced diagram is source-backed, and dense diagrams drop words or split slides with no lower-floor or legacy exception list.
- Use three main parts (`Part 1: The Pain`, `Part 2: The Solution` with light `Solution: Concepts`, `Solution: The Workflow`, and `Solution: Proof` sub-sections, and `Part 3: How to Use This Workflow`) before the Appendix; put a blue `Part N` section divider before each main part.
- Make the slide title the assertion. Put a caption inside the SVG only when it adds a different idea; do not repeat the slide title in the SVG.
- Style slides by content shape (`diagram-slide` for an SVG without a list, `photo-slide` for a raster image beside text) rather than by slide title; only `title-slide`, `Part`, and `Appendix` match structural headings. When a diagram carries the slide, remove the bullet list and the paragraph.
- Make the appendix a full catalog: name every policy and procedure with one line of explanation, grouped by job.
- Use one column for the appendix at 2.4rem body size and paginate long groups into `N of M` slides; keep group intro paragraphs once per group.
- Format each catalog line as a bold policy or procedure name, a colon, and one sentence.
- Keep one idea per story slide; use a full-slide diagram instead of a small image on a sparse slide.
- Use the teal and slate palette and the axe photo; do not add stock art.
- Redraw legacy diagrams in D2 from `docs/slides/diagrams/src/` targeting a `1472x756` viewBox (scale 1.0), within 300 characters and 20 text elements, with labels at 36.48 or above and straight or right-angle connectors; this supersedes the earlier 32/24 floors and the guide/ladder no-redraw rule.
- Keep one source per diagram in `docs/slides/diagrams/src/`; record every diagram as `source` in `docs/slides/diagrams/manifest.tsv` (no `legacy` entries); never hand-edit a generated SVG; rebuild a PPTX-origin diagram in D2 with the PPTX as the reference, or export it.
- Read the reveal.js hash as zero-based: `#/32` is the 33rd slide, and its rendered PNG is `slide-33.png`.
- Check every rendered PNG for overlap after a type or layout change.
- Treat the Markdown as canonical and Google Slides as a manual copy after Gate 1.
- Use the PPTX proficiency ladder with six levels: 0, 1, 2 (editor chat: project assistant, context, memory, tools, 100% of the work), 3 (multiple assistants), 4 (MCPs), and 5 (agentic/swarm mode). Levels 3-5 are normal and unlabelled; only level 2 carries the workflow mark. Never call them rungs.
- Name the multi-repo root for the customer, for example `customer-joe/`, not a generic solution root.
- Keep the ticket, issue, and support-request slide to those three records; an idea enters through the idea intake, not that slide.
- Draw the quality loop as acceptance criteria, test first, implement, peer review, ship, and design docs; connect every arrowhead to a box edge.
- Put the model card in the middle of the three-part assistant diagram: memory left, model middle, tools right.
- Draw a fixed-size multi-box diagram, such as the compaction diagram, as a D2 grid: set 40-unit labels per class with `style.font-size`, use straight connectors, and give the slide the standard diagram-slide height with no special case. Fix each window to an outer size slightly larger than its bands so the bands do not cover the window border, keep captions out of the grid, and use one `near: bottom-center` legend.
- Legacy SVGs map raw `font-size` attributes to rendered sizes through an internal `<style>` rule, for example `text[font-size="16"] { font-size: 24px; }`; read that rule, not the attribute, to know the rendered size. Rendered legacy labels are about 24 to 27 units.
- A diagram label displays at its source size times the scale that fits the image to the slide, so judge the displayed size, not the source units. Slide body text at 2.4rem is about 38 px on the 1600-wide canvas; a 40-unit label in a 1560-wide diagram displays at about 37 px.
- Draw loop arrows at 3px with a small 5-unit marker; start and end each arrow on the box edge, and use straight or right-angle segments.

## Why

The deck teaches and then serves as a reference. A uniform type scale and a complete catalog keep it readable, and full-slide diagrams use the space instead of leaving a small image in a large slide. The slide is the teaching unit: if the diagram is the point, it must fill the slide. A list plus a small image is the failure mode to remove.

## Verify

- Run `bash tests/test-docs-audit.sh`; the fixture checks the HTML rebuild sync, the diagram manifest, the static SVG source pre-filter (`source_svg_problem`), the deterministic judge rules, offline browser collector cases, and asset references.
- Run `bash support-files/build-slide-diagrams.sh`; the source-backed diagrams regenerate cleanly.
- Run `bash support-files/audit-slides.sh`; a clean deck exits 0 and prints `audited N slides; svg-slides S; overflow 0; text-below-body 0; text-overlap 0; labels-below-floor 0; labels-out-of-frame 0; labels-overlapping 0; measure-errors 0`.
- Render a changed slide with `bash support-files/render-slides-preview.sh <slide>` (one 1-based slide number) or `bash support-files/render-slides-preview.sh <first> <last>` (a range; two separate slides are two runs), and render the whole deck with no argument only after a change to the type scale or the layout rules; inspect changed layouts or contact sheets (`montage`) at 1920x1080; `#/32` maps to `slide-33.png`.
- Confirm 2.4rem body across all slides, canvas-pixel image sizing, and all source diagram labels at or above 36.48 canvas px.
- Confirm every catalog group is present: Setup, Daily loop, Memory, Quality, Delivery, Maintenance, Team, Compliance, Domain expertise, Traits and skills, Commands.

## Caveats

- Google Slides may not preserve the SVG's internal type rules; check each inserted diagram at its final size and adjust it there.
- The slide audit uses Google Chrome (`--window-size=1920,1080`, normalized to canvas units) for live deck measurement; offline test fixtures use pinned local copies of the presentation libraries and print `SKIPPED` only when Chrome is missing.
- The D2 or Mermaid source is the editable record; the SVG is generated. The deck displays the SVG at its final size, so check the font-to-canvas ratio on the rendered slide. The grid layout behaviors above were observed on D2 `v0.9.0`; recheck them after a D2 upgrade.
- Every diagram is source-backed; `audit-slides.sh` fails on any `legacy` or missing manifest entry.
