> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.

# Slide deck visual system

## Context

The slide deck is the canonical Markdown story, with its SVGs beside it. The HTML deck and the headless renderer turn it into per-slide PNGs for review. The deck teaches the protocol and doubles as a reference.

## Rule or Fix

- Use 2.4rem body and 1.9rem appendix type on the deck; the title slide is 1.5rem, the section prompts 1.8rem, the section list 1.65rem, and the diagram-slide title 3.3rem with a 1.9rem subtitle.
- Render diagram slides at 84vh and pure diagrams at 98vh. Keep every generated diagram label at 32 units or above; a legacy SVG stays at 24 until converted; a dense diagram that cannot fit the floor keeps a recorded exception.
- Use three main parts (`Part 1: The Pain`, `Part 2: The Solution` with light `Solution: Concepts`, `Solution: The Workflow`, and `Solution: Proof` sub-sections, and `Part 3: How to Use This Workflow`) before the Appendix; put a blue `Part N` section divider before each main part.
- Make the slide title the assertion. Put a caption inside the SVG only when it adds a different idea; do not repeat the slide title in the SVG.
- When a diagram carries the slide, remove the bullet list and the paragraph. The HTML deck gives the image 98vh only when the slide has an SVG and no text; a title or a list keeps the diagram-slide height.
- Make the appendix a full catalog: name every policy and procedure with one line of explanation, grouped by job.
- Use one column for the appendix at 1.9rem; a two-column layout overflows at that size.
- Format each catalog line as a bold policy or procedure name, a colon, and one sentence.
- Keep one idea per story slide; use a full-slide diagram instead of a small image on a sparse slide.
- Use the teal and slate palette and the axe photo; do not add stock art.
- Generate a new or changed diagram from a D2 or Mermaid source and set the 32-unit floor in the source theme, not a post-layout style override. A legacy SVG keeps 24 until it is converted.
- Keep one source per diagram in `docs/slides/diagrams/src/`; record it as source-backed or legacy in `docs/slides/diagrams/manifest.tsv`; never hand-edit a generated SVG; rebuild a PPTX-origin diagram in D2 with the PPTX as the reference, or export it.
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
- Draw loop arrows at 3px with a small 5-unit marker; start and end each arrow on the box edge, and use straight or smooth cubic segments.

## Why

The deck teaches and then serves as a reference. A uniform type scale and a complete catalog keep it readable, and full-slide diagrams use the space instead of leaving a small image in a large slide. The slide is the teaching unit: if the diagram is the point, it must fill the slide. A list plus a small image is the failure mode to remove.

## Verify

- Run `bash tests/test-docs-audit.sh`; the fixture checks the HTML rebuild sync, the diagram manifest and the 32 floor, the SVG and asset references, the derived repository counts, and banned prose tokens.
- Run `bash support-files/build-slide-diagrams.sh`; the source-backed diagrams regenerate and the 32 floor holds.
- Run `bash support-files/audit-slides.sh`; a clean deck reports 0 overflow.
- Run `bash support-files/render-slides-preview.sh` and inspect the PNGs; `#/32` maps to `slide-33.png`.
- Confirm 2.4rem body and 1.9rem appendix type, 84vh/98vh diagram sizes, and every SVG label at 24 units or above or recorded as an exception.
- Confirm every catalog group is present: Setup, Daily loop, Memory, Quality, Delivery, Maintenance, Team, Compliance, Domain expertise, Traits and skills, Commands.

## Caveats

- Google Slides may not preserve the SVG's internal type rules; check each inserted diagram at its final size and adjust it there.
- Dense diagrams may keep a smaller scale only as a recorded exception with the slide and the reason; uniformity is the target, not one identical size for every label.
- The slide audit measures HTML element boxes only; it sees each SVG as one image. Inspect the rendered PNGs for SVG-internal overlap, clipping, and margins.
- The D2 or Mermaid source is the editable record; the SVG is generated. The deck displays the SVG at its final size, so check the font-to-canvas ratio on the rendered slide. The grid layout behaviors above were observed on D2 `v0.9.0`; recheck them after a D2 upgrade.
- `support-files/audit-slides.sh` prints `audited N slides; overflow M` and exits 0 even when M is above 0; gate on the printed line, where N is the number of `---` separator lines in the deck plus one.
- `tests/test-docs-audit.sh` enforces the 32 floor only on `source` manifest rows and the 24 floor only on `moe-routing.svg`; the other legacy SVGs have no size guard.
