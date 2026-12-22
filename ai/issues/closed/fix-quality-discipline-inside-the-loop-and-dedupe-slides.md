Reported: 2026-12-22
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Fix quality-discipline and inside-the-loop slides, and audit repeated points across the deck

Description:

Problem: after viewing the rebuilt HTML slide deck (`97` slides) on a second screen, three issues were spotted:

1. **Quality and discipline slide (`quality-discipline.d2` / SVG)**: over-drawn with three staircase boxes. Owner wants only one minimal statement on the slide: **`Quality ∝ Discipline`** (using the proportionality symbol `∝`), nothing else.
2. **Inside-the-loop diagram (`inside-the-loop.d2` / SVG)**: visually a mess when rendered. Needs a clean, uncluttered layout with zero crossing/overlapping arrows and must be **visually inspected as a rendered PNG at `1920x1080`** (not just passing the automated SVG gate).
3. **Repetition across slides**: many points repeat across different slides in `docs/simple-ai-workflow-slides.md`. AI should run a read-only audit identifying repeated points/slides and propose a consolidation list for owner approval before editing.

Acceptance criteria:

- `## Quality is directly proportional to discipline` renders cleanly as `Quality ∝ Discipline` (no extra staircase boxes or filler text).
- `inside-the-loop.d2` / `inside-the-loop.svg` is cleanly laid out with readable labels and zero messy/crossing connectors, confirmed by visual PNG inspection at `1920x1080`.
- A read-only duplicate/repetition audit of `docs/simple-ai-workflow-slides.md` is presented to the owner and approved deduplications are applied.
- HTML deck is rebuilt (`support-files/build-slides-html.sh`), `support-files/audit-slides.sh` passes with `0` issues, `markdownlint-cli2` and `tests/test-docs-links.sh` pass, and changed slides are visually checked as PNGs at `1920x1080`.

Related: `docs/simple-ai-workflow-slides.md`, `docs/slides/diagrams/src/quality-discipline.d2`, `docs/slides/diagrams/src/inside-the-loop.d2`, GitHub `#20`.

---
2026-12-22
Completed items 1 and 2 (`Quality ∝ Discipline` plain text slide; `quality-discipline.d2`/SVG removed; `inside-the-loop.png` rendered verbatim from owner sketch geometry with `Code review (max 3 loops)`, dotted `Gaps` arrow, and teal-filled `New idea / issue / ticket` box; HTML rebuilt; `audit-slides.sh`: 97 slides, 30 svg-slides, 0 issues). Item 3 (repetition audit) deferred to `ai/issues/open/deduplicate-repeated-slides-and-appendix-points.md`.
