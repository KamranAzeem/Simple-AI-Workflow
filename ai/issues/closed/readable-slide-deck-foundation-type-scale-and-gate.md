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

- 2026-12-09: Plan attached below.

## Implementation Plan

### Plan: Slide deck readability foundation: type scale, rendered-size gate, and the diagram batches

#### Goal

Make every piece of slide text readable at projector distance and keep it that way with a gate that fails the run. This plan delivers the foundation ticket `ai/issues/open/readable-slide-deck-foundation-type-scale-and-gate.md`: one type scale (no text smaller than the 2.4rem body), a rendered-size gate in `support-files/audit-slides.sh`, canvas-pixel image sizing, removal of the title-matched template special cases, the appendix re-paginated at body size, diagram subtitles moved into speaker notes, the presentation-policy update, and six child tickets that carry the redraw of the 27 legacy diagrams in D2. The epic `ai/issues/open/readable-slide-deck-type-scale-and-diagrams.md` stays open with its original acceptance criteria and closes with the last child.

#### Evidence

- Tickets read in full: the foundation ticket and the epic. The epic's old blocker `slide-deck-ordering-and-flow-improvements.md` is in `ai/issues/closed/`. Duplicate scan: 5 open local tickets before this plan, 0 open upstream issues (`gh issue list`), trunk head `6d9abb1`; no overlapping ticket or commit.
- Review-10 (plan round 1, `CHANGES REQUESTED`, 2 Critical, 17 Major, 3 Minor) changed this plan: the manifest URL, a coordinate-correct measurement, completion and error handling, a deterministic judge, clipping and image-overlap checks, the policy edits, the child-ticket checks, the epic scope, and the release approval step.
- Screen and canvas (user, 2026-12-09): the display is 1920x1080. Reveal's canvas is `width: 1600, height: 900, margin: 0.05` (`support-files/slides-html.template.html`). Measured in headless Chrome: `Reveal.getScale()` is `1.0482` in a `1920x993` window (headless loses 87 px to browser chrome) and `0.8582` in a `1600x813` window; on a real `1920x1080` screen the formula `min(1920 x 0.9 / 1600, 1080 x 0.9 / 900)` gives `1.08`. CSS text sizes are canvas units, so body text is `38.4` canvas px and about `41.5` px on the user's screen. The canvas size does not change.
- Images size by viewport units, not canvas units: `.diagram-slide img { max-height: 84vh }`, `.diagram-only 98vh`, `.daily-loop-slide 80vh`, `.solution-slide 74vh`, `.road-trip-slide 38vh`, `.axe-slide 35vh`, `.close-slide 26vh`, `.about-slide 55vh`, and `50vh` for any other image. `vh` follows the browser window: a `16:9` diagram is width-bound at scale `0.92` (box `1472` wide, `1600` minus `2 x 64` padding) in a `993` px window and height-bound in a shorter one. The plan's px cap of `756` makes a `1600x900` diagram height-bound at `0.84` on every screen; an image box of `1472x756` is the largest that fits under a `3.3rem` title within the audit's `876` limit.
- Label sizes, measured by loading each SVG in an `<object>` sized `1472x756` and reading each `text` and `tspan` element's computed `font-size` times the square root of the absolute determinant of its `getScreenCTM()`: all 27 legacy SVGs display at `20.2` px (24-unit labels at scale `0.84`), `three-roots` at `14.3` px; body text is `38.4` px. `compaction` (D2, viewBox `1560x763`) displays at `37.7` px, 98% of body. A prototype of the gate over the real deck flagged 28 of 29 SVG slides at 95% of body; only `compaction` (slide 46) passed.
- Overlap calibration: text-node boxes of adjacent lines overlap because glyph boxes are taller than the line height. Raw boxes flag `compaction` (1 pair, visually clean) and 13 legacy diagrams (82 pairs). Boxes shrunk by 20% of their height on the top and bottom report `compaction` 0 but missed a real collision in a reviewer's browser test (`gggggg` over `HHHHHH`, baselines 30 px apart at 40 px, sharing 144 painted pixels). Per-text-node boxes shrunk by 10% report `compaction` 0 and 3 pairs in the legacy set, and flag that collision (a `16` px box overlap of `46` px boxes leaves `6.8` px after the shrink). The plan uses 10%. No label leaves its outer frame in any diagram.
- Text per SVG (`textContent` of every `<text>`, including `<tspan>`): `compaction` 187 characters in 15 elements; the 27 legacy SVGs carry `206` to `872` characters in `13` to `45` elements, and only `daily-loop` (206) and `road-trip` (239) are under 300. At a 37-unit label a character is about 19 units wide and a line about 46 units tall, so the `1472x756` image box holds about 77 characters per line and 16 lines before boxes and arrows take space; dense diagrams must lose words, not only grow.
- Template CSS (`support-files/slides-html.template.html`, 164 lines): body `2.4rem`; below body today: appendix `1.9rem`, diagram-slide paragraph `1.9rem`, title-slide paragraph `1.5rem`, section paragraph `1.8rem` and list `1.65rem`, about-slide list `2.1rem`, `h3` `2.2rem`, `pre` `0.48em` (about `18` px, `overflow: auto`), inline `code` `0.85em`. Eight title matches in the page script (`Appendix`, `Part \d`, and six special cases) plus `diagram-only`.
- Deck (`docs/simple-ai-workflow-slides.md`, 991 lines, 80 slides by `grep -c '^---$'` plus one): 15 appendix slides (`7` to `12` bullets, `89` to `203` words) at `1.9rem`; 29 slides show an SVG (`knowledge-skills` appears twice): 21 carry one paragraph and no bullets, 7 carry nothing but the title, and `road-trip` carries a paragraph, a list with a nested item, and a `38vh` image; one fenced `text` block (slide 26, the 9-line project tree). The deck has no HTML tag outside comments and code spans (the `<file or #N>` hits are inside backticks).
- Tooling: `support-files/audit-slides.sh` prints `audited N slides; overflow M`, exits `0` when `M > 0`, runs headless Chrome at `--window-size=1600,900` against `?audit=1` (template lines 130 to 160, overflow and margin only); `support-files/build-slides-html.sh` reads one fixed deck path; `support-files/build-slide-diagrams.sh` builds `source` rows. No CI workflow exists (`.github/workflows` is absent), so no build step runs the audit automatically; the gate is the mandatory pre-commit step by policy, and the deterministic judge cases run inside `tests/run-all.sh`. The deck and the audit page load Reveal and `marked` from `cdn.jsdelivr.net`.
- `tests/test-docs-audit.sh` pins the template CSS constants (lines 380 to 390: `2.4rem`, `1.9rem`, `1.5rem`, `1.65rem`, `1.8rem`, `3.3rem`, `84vh`, `98vh`, and `diagram-only` in the generated HTML), the `32` floor on `source` manifest rows (lines 332 to 347), and the `24` floor on `moe-routing.svg` (line 370). The suite has 41 scripts and the deck says `41 tests` (line 560), so this plan adds no script.
- Superseded decision: `design-docs/protocol-decisions.md` (`2026-11-26: Slides use a code-driven diagram pipeline and a presentation policy`) says generated diagrams keep a `32` floor, legacy SVGs keep `24`, a diagram the guide already carries keeps its existing SVG, and the six-level ladder keeps its existing SVG. The epic lists all 27 legacy diagrams for redraw, including `blackbox-state`, `skills-layers` (both embedded in `docs/workflow-guide.md`) and `ai-ladder`. This plan supersedes the floor and no-redraw parts of that ADR (ADR-R12).
- `docs/slides/diagrams/manifest.tsv`: 1 `source` row (`compaction`), 27 `legacy` rows. D2 is `v0.9.0` at `~/.local/bin/d2`. Nine legacy SVGs contain curved path commands.
- Release: `ai/knowledge/release-practices.md` allows no release only for a docs-only change; this plan changes a policy and the behavior of `support-files/audit-slides.sh`, so it ships as `v7.21.0` (MINOR). Counts stay `28` policies, `19` procedures, `70` triggers, `41` tests.
- Review-11 (plan round 2, `CHANGES REQUESTED`, 1 Critical, 14 Major) added: banner pins in `tests/test-readme-shape.sh:52` and `tests/test-docs-audit.sh:54,217-219` (the README must link `docs/announcements/v7.20.0.md` today, so a `v7.21.0` banner fails both); `docs/protocol-validation-system.md:40` describes `the 32-unit font floor`; `getComputedStyle` returns `2.4rem` for `--body-size`, not pixels; non-uniform transforms and parent-and-child `text` boxes break the first collector design; `:root` custom property and title-slide `h2` (`1.9rem`) were missed; the appendix, road-trip, child-ticket, and trigger-count checks were too weak.
- Offline fixtures: jsDelivr serves pinned `reveal.js@4.6.1` (`reveal.js` 92,420 B, `reveal.css` 46,586 B, `theme/simple.css` 7,289 B) and `marked@12.0.0` (`marked.min.js` 35,159 B), about 181 KB. ImageMagick `montage` and Python PIL are installed, so a full-deck contact-sheet pass is possible without extra tools.
- Overlap rationale: a `Range` rectangle of a text node spans the font box, about `1.2` em tall; the glyph body is about `0.7` em. Shrinking the box by 20% of its height on the top and bottom leaves about `0.72` em, so two shrunken boxes overlap only when glyph bodies collide.
- Check script runs (script extracted from this plan, `shellcheck -S warning` 0): red-first on the unchanged tree with `SKIP_SUITE=1` exits `1`; the PASS lines are regression guards for facts already true. Controls on the deck, policy, ticket, and ADR checks are recorded in the Peer Review Log.
- Open questions: none after the user's answers (label floor 95% of body, dense diagrams cut and split, appendix at body size, subtitles to notes, 1920x1080 screen). The redraw quality of dense diagrams is judged in the child tickets. The supersession of the no-redraw rule (ADR-R12) follows the epic's own scope; the user may veto it at plan review.

#### Depth

Size `L` foundation of an `XL` epic: an HLD and an LLD with acceptance criteria, and the epic split into six child batches.

#### Context

##### HLD

- **HLD-001 (One unit of work)**: the foundation ticket is the unit of this plan. It changes the measuring tool, the type scale, the template, the policy, and the deck structure. It redraws no legacy diagram. The six child tickets (HLD-005) do that, one branch each.
- **HLD-002 (The gate is the standard)**: readability is a number measured on the rendered slide. `audit-slides.sh` fails the run on overflow, clipping, text below the body size, text overlapping an image, and, for `source` diagrams, labels below the floor, outside their frame, or overlapping. Legacy diagrams are measured and reported, and exempt from failing, until their batch converts them; the last batch removes the exemption.
- **HLD-003 (Browser measures, Python judges)**: the page collects raw measurements into JSON; a Python judge applies the thresholds and sets the exit status. The judge also runs on a supplied JSON file, so its rules are tested without a browser or a network.
- **HLD-004 (Canvas units)**: images and text size in canvas pixels, so the displayed size is the same on every screen and the gate result does not depend on the browser window.
- **HLD-005 (Child batches)**: six child tickets partition the 27 legacy diagrams in deck order. Each redraws its diagrams in D2 to a `1472x756` viewBox (scale `1.0`, so label units equal canvas px), with straight or right-angle connectors, labels at or above the floor, and a text budget. The last child removes the `legacy` manifest status and the gate exemption.
- **HLD-006 (Style by content shape)**: the template styles a photo slide, a diagram slide, a section divider, the appendix, and the first slide; it matches no other title.

##### LLD

- **LLD-001 (Size contract)**: `:root` defines `--body-size: 2.4rem` (`38.4` canvas px). The page resolves it to pixels with a hidden probe element whose `font-size` is `var(--body-size)` and reports that computed value as `body` (a number); the judge fails the run when `body` is not a positive number. Text floor = body; label floor = `0.95 x body`, computed by the judge from the reported body (`36.48` at the default). Comparisons allow `0.01` px for floating-point error and nothing else.
- **LLD-002 (Page collector, `?audit=1` block of the template)**: after `Reveal` is ready, `document.fonts.ready` resolves, and every `img` in the deck, including those on hidden slides, has settled (`img.decode()`, 10 s timeout), visit each slide and record. Screen-space measurements are divided by `Reveal.getScale()` to give canvas units: `getBoundingClientRect()` rectangles of HTML elements and images, and the margins and thresholds compared with them. Local layout values are not divided: `scrollHeight`, `clientHeight`, computed font sizes, and every rectangle measured inside an SVG `<object>` (the object is sized in canvas px outside the Reveal layer):
  - measurement errors: an `img` that fails to decode, a `document.fonts` entry in status `error`, or a timeout is recorded as an error kind (`image-load`, `font-load`, `timeout`);
  - overflow: `scrollHeight` against the limit, children outside the `8` px margins (as today), and clipping: any element in the slide whose computed `overflow` is not `visible` and whose `scrollHeight > clientHeight + 1` or `scrollWidth > clientWidth + 1`;
  - text: for every element that owns a non-empty text node, its computed `font-size`; the slide record keeps the minimum and the tag and class of the element that holds it; the slide number, `.controls`, `.progress`, and `aside.notes` are skipped; a text-owning element whose own computed `transform` or any ancestor's inside the slide is not `none` or a pure translation, or whose `zoom` is not `1`, is recorded as `transformed-text` (its rendered size cannot be trusted);
  - image overlap: pairs of (text-owning element, `img`) whose rectangles overlap by more than `4` square canvas px;
  - for each `img`: its canvas box, so the judge and the tests can read the applied image size;
  - for each `img[src$=".svg"]`: an `<object>` sized to the image's canvas box, with its `load` and `error` listeners attached before it is inserted, a `10` s timeout, then `contentDocument.fonts.ready` and a scan of `contentDocument.fonts` (a `FontFace` in status `error` is `font-load`, because `ready` resolves even when a face fails); an error or timeout is status `error`. A `source` SVG may not contain `<image>`, `<foreignObject>`, or an external `href` (the static rule, LLD-006), so no image wait is needed inside the SVG. For every non-empty text node inside a `text` element, record a text run: the rectangle of a `Range` over that node (so a parent `text` and its `tspan` children never produce overlapping parent and child boxes), the rendered size (the parent's computed `font-size` times the smallest singular value of the 2x2 part of its `getScreenCTM()`: with `p = a^2 + b^2 + c^2 + d^2` and `q = |ad - bc|`, `sigmaMax = sqrt((p + sqrt(p^2 - 4q^2)) / 2)` and `sigmaMin = q / sigmaMax`, which stays conservative under nested `viewBox`, non-uniform scale, and shear), and the viewport rectangle of each ancestor non-root `svg` element (its `x`, `y`, `width`, and `height` mapped through its own `transform` attribute (consolidated matrix, identity when absent) and then its parent's `getScreenCTM()`; its bounding rectangle is not used, because a clipped child enlarges it). Record the object's width and height.
  - the manifest status from `fetch(new URL('diagrams/manifest.tsv', location.href))`, parsed strictly: a row has exactly four `|` fields, the status is `source` or `legacy`, a `source` row has a non-empty source field, a `legacy` row has a non-empty reason, and each name appears once; a failed fetch, a malformed or duplicate row, or a missing row is status `unknown`.
  - The page also records `expected` (`Reveal.getSlides().length`), `expectedSvg` (count of `img[src$=".svg"]`), `body`, and `scale`, and writes one `<pre id="audit">` JSON.
- **LLD-003 (Judge in `audit-slides.sh`)**: a Python block reads the JSON from the page dump or from `AUDIT_METRICS_FILE`. It exits `1` with a reason when the JSON is missing, `rows` differ from `expected`, or the measured SVG count differs from `expectedSvg`. Defect rules, all in canvas units:
  - `overflow` counts a slide with overflow, margin overflow, or clipping;
  - `text-below-body` counts a slide whose text minimum is below `body - 0.01`, or that holds `transformed-text`;
  - `text-overlap` counts a slide with a text and image overlap;
  - `measure-errors` counts an `image-load`, `font-load`, or `timeout` error, an SVG with status `error` or `unknown`, and a missing or non-numeric `body`;
  - for an SVG with status `source`: `labels-below-floor` when its minimum rendered label is below `0.95 x body - 0.01`; `labels-out-of-frame` when any label rectangle leaves the object box or any ancestor `svg` viewport rectangle by more than `1` px; `labels-overlapping` when two label rectangles, each shrunk by 10% of its height on the top and bottom, overlap by more than `4` square px. The shrunken box approximates the glyph body, so the boundary is explicit: a box overlap of `35%` of the label height (a `g` over an `H` with baselines `0.75` em apart) is flagged, and the normal `1.2` em line pitch of a multi-line label is not;
  - for status `legacy`: the same three tests add to `legacy-exempt` and never fail.
- **LLD-004 (Output and exit)**: one line per defect (slide, kind, value), then `audited N slides; svg-slides S; overflow M; text-below-body K; text-overlap T; labels-below-floor L; labels-out-of-frame F; labels-overlapping O; measure-errors E; legacy-exempt X`. The exit status is `1` when `M + K + T + L + F + O + E > 0` or the audit is incomplete.
- **LLD-005 (Window and overrides)**: headless Chrome runs at `--window-size=1920,1080`; results are normalized to canvas units, so they do not depend on the window (a browser case runs one fixture at two window sizes). `AUDIT_ROOT` overrides the served directory, `AUDIT_PAGE` the page path (default `docs/slides/simple-ai-workflow-slides.html`), `AUDIT_CHROME_ARGS` appends Chrome flags, `AUDIT_METRICS_FILE` skips Chrome, `AUDIT_METRICS_OUT` saves the page's JSON for tests, and `support-files/build-slides-html.sh` accepts `DECK_FILE` for the deck path (default unchanged). `support-files/render-slides-preview.sh` also renders at `--window-size=1920,1080`.
- **LLD-006 (Static guard in `tests/test-docs-audit.sh`)**: a function `source_svg_problem <svg>` is a fast pre-filter, and the rendered gate stays the authority. It reports a `source` SVG with a label below `36.48 / min(1, 1472 / vbw, 756 / vbh)` units (it assumes the `756` px diagram-slide box), a `path` outside `<marker>` and `<defs>` whose `d` has a curve or arc command (`C c Q q S s T t A a`) whether or not the path carries a class, or an `<image>`, a `<foreignObject>`, or an `href` that does not start with `#`. A source diagram draws every connector as a `path`, `line`, or `polyline` with straight segments (a polyline is straight by construction and a path may use only `M L H V Z`); `circle` and `ellipse` shapes are outside the connector rule. It replaces the old `32` check. The assertions at lines 380 to 390 are replaced: `--body-size: 2.4rem` present in the template, no `vh` unit in the template, `photo-slide` and `diagram-slide` present in the template, `section-slide` and `deck-source` present in the generated HTML; the applied image size is proved by the browser cases. The README banner pins at `tests/test-readme-shape.sh:52` and `tests/test-docs-audit.sh:54,217-219` move to `v7.21.0`.
- **LLD-007 (Template)**: `:root` gains `--body-size`; `h3`, section `p` and `li`, title-slide `p` and `h2`, appendix `p` and `li`, about `li`, `pre`, and inline `code` all use `var(--body-size)`; `pre` gets `overflow: visible`. Images: a titled diagram slide caps at `max-height: 756px`; any other image at `450px`; no `vh`. The page script keeps three class rules: the first slide (`title-slide`), `Appendix` and `Part \d` headings, and content shape: an SVG without a list is `diagram-slide`; a raster image with text is `photo-slide` (text left, image right, replacing `close-slide`, `axe-slide`, and `about-slide`). `daily-loop-slide`, `road-trip-slide`, `solution-slide`, and `diagram-only` go.
- **LLD-008 (Deck)**: the paragraph under 21 diagram titles, and the paragraph of the `road-trip` slide (its list stays), move to the front of each slide's `<!-- Speaker notes: ... -->` comment. Slide 26 splits into the bullets slide and a tree slide. The appendix is re-paginated by the gate into `Appendix: <Group>, N of M` slides with no catalog line dropped. Title, section, and About slides lose words only where the gate shows overflow.
- **LLD-009 (Policy, `ai/policies/ai-policy-presentation.md`)**: Edit only what is obsolete and keep the rest. Remove: the `2.4rem body, 1.9rem appendix` scale bullet, the `32 units` bullet, the `24 units` bullet, the `Keep a diagram that the guide already carries; do not redraw it.` and `Keep the deck's six-level ladder as the ladder standard.` bullets, the combined palette bullet, and the combined `Run the static guard, the build, and the render.` bullet (split into three clauses below so the touched Review section keeps one action per sentence). Add the clauses below, each as one bullet in the named section; add a `## Template` section after `## Layout`. Preserve every other bullet.
- **LLD-010 (Child tickets)**: six files under `ai/issues/open/`. Each carries the ticket fields, `Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md`, the per-diagram budget (at most `300` characters and `20` text elements; the viewBox is `1472x756`; labels at or above `36.48` units; connectors `straight or right-angle`; one idea per diagram; detail moves to the speaker note or the guide), and a size. Each lists its diagrams as one bullet per name in backticks under `## Diagrams`, and its criteria as bullets under `## Acceptance criteria` that include, verbatim, `` `bash support-files/audit-slides.sh` exits 0 with zero defects. `` and `Every diagram in this ticket has manifest status source.` Batch 6 is also `Blocked by` batches 1 to 5 and its criteria also say, verbatim, `The manifest has no legacy row.`, `` `bash support-files/audit-slides.sh` fails on a legacy row. ``, and `The road-trip slide has no list and uses the diagram-slide size.` (its work: remove the legacy status and the gate exemption, and put the road-trip list into the diagram or its speaker note). The epic's `Blocked by` lists the foundation ticket and the six slugs.
  - Batch 1, `readable-slide-diagrams-batch-1-assistant-and-memory.md`: `ai-nutshell`, `context-window`, `memory-gap`, `blackbox-state`, `out-of-band`.
  - Batch 2, `readable-slide-diagrams-batch-2-brain-ladder-and-roles.md`: `project-brain`, `is-isnot`, `ai-ladder`, `root-files`, `architect-peer`.
  - Batch 3, `readable-slide-diagrams-batch-3-loop-roots-and-scopes.md`: `architect-solution`, `daily-loop`, `three-roots`, `two-scopes`, `compliance`.
  - Batch 4, `readable-slide-diagrams-batch-4-skills-quality-and-jobs.md`: `knowledge-skills`, `skills-layers`, `quality-loop`, `six-jobs`, `straight-vs-zigzag`.
  - Batch 5, `readable-slide-diagrams-batch-5-routing-safety-and-team.md`: `moe-routing`, `git-safety`, `before-after`, `team-gate`, `team-publish`.
  - Batch 6, `readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md`: `road-trip`, `first-loop`, plus the strict-gate change.
- **LLD-011 (Offline browser cases)**: the browser cases build a fixture root in a temporary directory: the real template through `build-slides-html.sh` with `DECK_FILE`; all four jsDelivr URLs (`reveal.css`, `theme/simple.css`, `reveal.js`, `marked.min.js`) rewritten to pinned local copies in `tests/fixtures/slides-vendor/` (with the two MIT license texts); the Google Fonts `@import` line removed (text falls back to the system font, and the cases assert sizes, not glyph shapes); a fixture manifest; and fixture SVGs. They run through `audit-slides.sh` with `AUDIT_ROOT`, `AUDIT_PAGE`, `AUDIT_METRICS_OUT`, and `AUDIT_CHROME_ARGS='--host-resolver-rules=MAP * ~NOTFOUND, EXCLUDE 127.0.0.1'`, so any external request fails the case and no network is needed. They print `SKIPPED` only when Chrome is missing.

###### Policy clauses

Each is one bullet in `ai/policies/ai-policy-presentation.md`, verbatim (the two palette bullets split the existing combined bullet so that the touched section keeps one action per sentence):

- `## Type and Palette`: `Use one body text size of 2.4rem on every slide.`
- `## Type and Palette`: `Keep every slide text element at the body text size or larger, except the slide number and the controls.`
- `## Type and Palette`: `Use the teal and slate palette.`
- `## Type and Palette`: `Do not add stock art.`
- `## Source of Truth`: `Keep the Markdown deck free of HTML tags and CSS.`
- `## Diagram Pipeline`: `Keep every diagram label at 95% of the body text size or larger, measured on the rendered slide.`
- `## Diagram Pipeline`: `Keep every diagram label inside its frame and clear of every other label.`
- `## Diagram Pipeline`: `Draw every diagram connector straight or at right angles.`
- `## Diagram Pipeline`: `Treat a legacy diagram as exempt from the label, frame, overlap, and connector rules only until its conversion ticket lands.`
- `## Template`: `Size an image in canvas pixels and never in viewport units.`
- `## Template`: `Style a slide by its content shape, by being the first slide, or by a Part or Appendix heading, and never by another title.`
- `## Review`: `Run the static guard.`
- `## Review`: `Run the build.`
- `## Review`: `Run the render.`
- `## Review`: `Run the full gate once before the commit.`

#### Decisions (ADR)

- **ADR-R1 (Floor, user choice)**: the label floor is 95% of the body text size, `36.48` canvas px, measured on the rendered slide. Text elements use the body size itself.
- **ADR-R2 (Dense diagrams, user choice)**: cut text, move detail to the speaker notes or the guide, and split into two slides when a diagram carries two ideas. No exception list at a lower floor and no diagram dropped.
- **ADR-R3 (Appendix, user choice)**: the appendix runs at the body size and is re-paginated; the catalog stays complete.
- **ADR-R4 (Subtitle, user choice)**: the one-line paragraph under a diagram title moves to the speaker notes; the title is the assertion.
- **ADR-R5 (Measure the rendered slide)**: the gate measures computed sizes in headless Chrome through `getScreenCTM`, so it handles legacy and D2 SVGs, nested viewBoxes, transforms, and `tspan` sizes alike. A static font scan cannot see an SVG's internal CSS map.
- **ADR-R6 (Canvas units)**: px for images, no `vh`. The user's `1920x1080` screen scales the canvas by `1.08`; the gate normalizes by `Reveal.getScale()`. The canvas stays `1600x900`.
- **ADR-R7 (Legacy exemption is temporary and uniform)**: legacy rows are measured and reported but do not fail the label, frame, overlap, and connector rules until batch 6 removes the status.
- **ADR-R8 (Content-shape styling)**: the template styles by content shape; only `Appendix`, `Part N`, and the first slide are structural exceptions.
- **ADR-R9 (No new test script)**: the cases join `tests/test-docs-audit.sh`; the suite stays at 41 scripts and the deck's `41 tests` line stays true.
- **ADR-R10 (Release)**: `v7.21.0` MINOR: a policy change plus a failing gate. The protocol ADR entry is `2026-12-09: Slide deck readability is enforced by a rendered-size gate` in `design-docs/protocol-decisions.md`, with its `ADR-INDEX` line.
- **ADR-R11 (Deterministic core, offline browser cases)**: the judge's rules are tested on synthetic JSON (no browser, no network); the browser cases prove the page collector and the full `audit-slides.sh` path against a fixture deck that loads pinned local copies of Reveal and `marked` (ADR-R14). They print `SKIPPED` only when Chrome is missing; this plan's check script requires them to run here. The gate is the mandatory pre-commit step by policy (`Run the full gate once before the commit.`), and no CI runs it because the repository has none; the defective-deck browser case proves that the step fails when it should.
- **ADR-R12 (Supersede the no-redraw rule)**: the epic scope redraws every legacy diagram. This supersedes the floor and no-redraw parts of `2026-11-26: Slides use a code-driven diagram pipeline and a presentation policy` (`32` and `24` floors, the guide-carried diagrams, and the six-level ladder). Redrawn diagrams keep their content; the ladder keeps its six levels.
- **ADR-R13 (Epic and foundation)**: the epic stays open with its original acceptance criteria; the foundation ticket and six children close it. The original `40`-unit label estimate becomes `36.48` canvas px.
- **ADR-R14 (Pinned local copies for tests)**: `tests/fixtures/slides-vendor/` holds `reveal.js@4.6.1` (`reveal.js`, `reveal.css`, `theme/simple.css`) and `marked@12.0.0` (about 181 KB, MIT, license texts alongside), and the fixture page drops the Google Fonts import, so the browser cases run offline and deterministically with all external requests blocked. The shipped deck keeps loading from the CDN. This adds third-party files to the repository; the user may veto it at plan review, and the fallback is skip-on-no-network with the risk recorded.

#### Deltas

- `support-files/slides-html.template.html`: LLD-001, LLD-002, LLD-007.
- `support-files/audit-slides.sh`: LLD-003 to LLD-005.
- `support-files/build-slides-html.sh`: `DECK_FILE` override. `support-files/render-slides-preview.sh`: render at `--window-size=1920,1080`.
- `tests/test-docs-audit.sh`: LLD-006, the judge cases, and the browser cases below.
- `docs/simple-ai-workflow-slides.md`: LLD-008; `docs/slides/simple-ai-workflow-slides.html` rebuilt.
- `ai/policies/ai-policy-presentation.md`: LLD-009. Load `design-docs/protocol-decisions.md` in full before editing, per Protocol Developer Mode.
- `design-docs/protocol-decisions.md`: the ADR entry (ADR-R12 to ADR-R14 inside it) and the `ADR-INDEX` line.
- `tests/fixtures/slides-vendor/`: pinned `reveal.js@4.6.1` and `marked@12.0.0` copies with their MIT license texts (ADR-R14).
- `tests/test-readme-shape.sh` (line 52) and `tests/test-docs-audit.sh` (lines 54 and 217 to 219): the README banner pin and the announcement checks move to `v7.21.0`; the `v7.20.0` announcement checks stay.
- `docs/protocol-validation-system.md` (line 40): replace `the 32-unit font floor` with the rendered-size gate and the static source rule.
- `docs/announcements/v7.21.0.md`; `README.md` banner and version references. Draft the announcement, the banner text, and the GitHub release body in a temporary file, run the outbound scrub, show the exact text, and wait for the user's approval before publishing.
- Six child tickets (LLD-010) and the epic's `Blocked by` line.
- At checkpoint: update `ai/knowledge/slide-deck-visual-system.md` (one type scale, canvas px, the gate and its summary line, content-shape styling, the viewBox and text budget, the supersession) and the user knowledge `d2-fixed-size-grid-diagrams.md` only if a new D2 lesson appears. Past announcements under `docs/announcements/` stay as written.
- Cases in `tests/test-docs-audit.sh`, each printing `PASS <name>`:
  - Judge (JSON in, exit status out): `gate judge: clean metrics exit 0`, `gate judge: overflow exits 1`, `gate judge: clipped container exits 1`, `gate judge: text 0.02 below body exits 1`, `gate judge: text at body exits 0`, `gate judge: transformed text exits 1`, `gate judge: floor follows the reported body`, `gate judge: source label below floor exits 1`, `gate judge: source label at floor exits 0`, `gate judge: legacy label below floor is exempt`, `gate judge: source label out of frame exits 1`, `gate judge: overlapping source labels exit 1`, `gate judge: text overlapping an image exits 1`, `gate judge: missing slide rows exit 1`, `gate judge: svg load error exits 1`, `gate judge: html image load error exits 1`, `gate judge: font load error exits 1`, `gate judge: unknown or duplicate manifest row exits 1`, `gate judge: missing metrics exit 1`.
  - Static: `static fixture: source label below the floor is rejected`, `static fixture: curved connector in a source diagram is rejected`, `static fixture: classless curved path in a source diagram is rejected`.
  - Browser (offline, ADR-R11): `gate browser: clean fixture deck exits 0`, `gate browser: defective fixture deck exits 1`, `gate browser: nested viewBox, nonuniform scale, and shear sizes are measured`, `gate browser: label clipped by a nested svg is flagged`, `gate browser: clipped code block is flagged`, `gate browser: text overlapping an image is flagged`, `gate browser: transformed body text is flagged`, `gate browser: colliding labels are flagged and stacked lines are not`, `gate browser: diagram image is capped at 756 canvas px`, `gate browser: result is the same at two window sizes`, `gate browser: delayed and failed images are handled`, `gate browser: embedded svg font failure is flagged`, `gate browser: photo slide places the image beside the text`. The clean fixture deck includes a photo slide, and the photo case asserts the text rectangle ends left of the image rectangle; the two-window case also compares overflow results at both scales; the nested-svg case uses a `100` px viewport with text that extends past it, plus a second nested svg with `transform="translate(100 0)"` whose visible text must not be flagged; the image case puts the failed image on a non-current slide; the collision case uses `gggggg` over `HHHHHH` at `40` px with baselines `30` px apart.

#### Acceptance Criteria

Every assertion is a line in the check script under `## Verification`. The script prints `PASS` or `FAIL` per check and exits non-zero on any failure. It must fail against the unchanged repository (red first).

- **AC-1 (Real deck passes the gate)**: on the real deck the audit exits `0`, prints all defect counters as `0`, `N` equals the deck's slide count, `S` equals the number of SVG image lines in the deck, and `legacy-exempt` is greater than `0`. Assertions: `AC-1-gate-clean`, `AC-1-counts`, `AC-1-legacy-reported`, `AC-1-window`.
- **AC-2 (The gate fails the right way)**: the 35 judge, static, and browser cases above all pass. Assertion: `AC-2-cases` (a skipped browser case is a failure in this environment).
- **AC-3 (Compaction pilot stays valid)**: `compaction.svg` clears the static source rule. Assertions: `AC-3-labels`, `AC-3-straight`.
- **AC-4 (Template)**: no `vh` unit; `--body-size: 2.4rem` present; none of the removed class names; the only title matches are `Appendix` and `Part \d`; none of the retired sizes; `photo-slide` and `diagram-slide` present. Assertions: `AC-4-no-vh`, `AC-4-body-size`, `AC-4-no-special-cases`, `AC-4-title-matches`, `AC-4-no-small-sizes`, `AC-4-layouts`.
- **AC-5 (Subtitles)**: no SVG slide shows a paragraph, the `road-trip` slide keeps exactly its baseline list (with nesting), and each base paragraph appears in the paired slide's `Speaker notes` comment. Assertions: `AC-5-no-visible-text`, `AC-5-notes-keep-text`, `AC-5-road-trip-list`.
- **AC-6 (Appendix complete)**: the multiset of (group, complete list item with its continuation lines) and the multiset of (group, paragraph) in the `Appendix:` slides equal the base deck's, bold or not. Assertion: `AC-6-catalog`.
- **AC-7 (Plain Markdown)**: the deck contains no HTML tag outside comments, code spans, and fenced blocks. Assertion: `AC-7-plain`.
- **AC-8 (Policy)**: the fifteen clauses are present verbatim in their sections, the retired bullets are gone, and every other bullet of the base policy (derived from `BASE_REF`, so Narrative, Layout, References, and all others) is still present. Assertions: `AC-8-clauses`, `AC-8-retired`, `AC-8-preserved`.
- **AC-9 (Tickets)**: six child files exist; each has the ticket fields, the foundation `Blocked by`, the budget strings, a `## Diagrams` list, and the two verbatim acceptance bullets under `## Acceptance criteria`; the diagram bullets across all children equal the manifest's `legacy` names, each exactly once, with no other name; batch 6 lists batches 1 to 5 as blockers and carries its three verbatim acceptance bullets; the epic's `Blocked by` lists the foundation and the six slugs. Assertions: `AC-9-six-files`, `AC-9-content`, `AC-9-partition`, `AC-9-batch-6`, `AC-9-epic`.
- **AC-10 (Release and ADR)**: the ADR heading and its `ADR-INDEX` line exist and the entry names the superseded 2026-11-26 decision; `docs/announcements/v7.21.0.md` exists; `README.md` names `v7.21.0`; both banner-pin tests point at `v7.21.0`; `docs/protocol-validation-system.md` no longer states the 32-unit floor; the counts stay `28` policies, `19` procedures, `70` triggers, `41` tests. Assertions: `AC-10-adr`, `AC-10-adr-index`, `AC-10-adr-supersedes`, `AC-10-announcement`, `AC-10-readme`, `AC-10-banner-pins`, `AC-10-docs-sweep`, `AC-10-counts`.
- **AC-11 (Whole suite)**: markdownlint on every new or changed Markdown deliverable, `shellcheck -S warning` on every changed shell script, `validate-protocol.sh`, `validate-policy-authoring.sh` on the changed policy, and `tests/run-all.sh` pass. Assertions: `AC-11-lint`, `AC-11-shellcheck`, `AC-11-validator`, `AC-11-authoring`, `AC-11-suite` (`SKIP_SUITE=1` skips these for the red-first run).

#### Verification

1. Before implementation, run the check script with `SKIP_SUITE=1` on the unchanged tree and confirm a non-zero exit.
2. After implementation, run it without `SKIP_SUITE` and confirm every line is `PASS`; set `BASE_REF` to the baseline commit for the base-deck comparisons.
3. Work in loops with `bash support-files/render-slides-preview.sh N ...` (rendered at `1920x1080`) on the changed slides only. Before the commit, run the full gate once, render every slide once, and view the whole deck as contact sheets (`montage` tiles of 3x3 slides, about ten images). Then view the full-size PNG of the densest slide (most words or labels) of every layout kind: title, About, `Part` divider, photo, story with bullets, the tree slide, appendix, and titled diagram; plus every slide that looks doubtful on a sheet or that the gate flagged during the work. The gate covers overflow, clipping, text below body, transformed text, and text over images on all slides. Delete `ai/artifacts/slides-preview/` and the sheets afterwards.
4. Run the diff-scoped implementation peer review until `APPROVED`.
5. After the merge, rerun the check script on `master` with `BASE_REF` set to the baseline commit.

The check script (copy to a temporary file outside the repository and run with `bash`):

```bash
#!/usr/bin/env bash
# Acceptance checks for readable-slide-deck-foundation-type-scale-and-gate. Exit 0 only when every check passes.
# Usage: [BASE_REF=<sha>] [SKIP_SUITE=1] bash check.sh   (run from the repository root)
set -u
export LC_ALL=C
ROOT="${ROOT:-$PWD}"
BASE_REF="${BASE_REF:-master}"
DECK="$ROOT/docs/simple-ai-workflow-slides.md"
TPL="$ROOT/support-files/slides-html.template.html"
AUDIT="$ROOT/support-files/audit-slides.sh"
POLICY="$ROOT/ai/policies/ai-policy-presentation.md"
MANIFEST="$ROOT/docs/slides/diagrams/manifest.tsv"
DECISIONS="$ROOT/design-docs/protocol-decisions.md"
ISSUES="$ROOT/ai/issues"
PY="$(mktemp --suffix=.py)"
BASE_DECK="$(mktemp)"
trap 'rm -f "$PY" "$BASE_DECK"' EXIT
fails=0
ok() { printf 'PASS %s\n' "$1"; }
bad() { printf 'FAIL %s\n' "$1"; fails=$((fails + 1)); }
check() { local name="$1"; shift; if "$@" >/dev/null 2>&1; then ok "$name"; else bad "$name"; fi; }
has() { [ -f "$1" ] && grep -qF -- "$2" "$1"; }

# AC-1: the real deck through the gate.
audit_out="$(bash "$AUDIT" 2>&1)"; audit_rc=$?
printf '%s\n' "$audit_out" | grep -E '^(audited|slide )' | head -40
summary="$(printf '%s\n' "$audit_out" | grep -E '^audited ' | tail -1)"
zeros='overflow 0; text-below-body 0; text-overlap 0; labels-below-floor 0; labels-out-of-frame 0; labels-overlapping 0; measure-errors 0;'
if [ "$audit_rc" -eq 0 ] && printf '%s' "$summary" | grep -qF "$zeros"; then ok AC-1-gate-clean; else bad AC-1-gate-clean; fi
want_n=$(( $(grep -c '^---$' "$DECK") + 1 ))
want_s=$(grep -cE '^!\[.*\]\(slides/diagrams/[a-z0-9-]+\.svg\)' "$DECK")
if printf '%s' "$summary" | grep -qE "^audited $want_n slides; svg-slides $want_s;"; then ok AC-1-counts; else bad "AC-1-counts (want $want_n slides, $want_s svg)"; fi
if printf '%s' "$summary" | grep -qE 'legacy-exempt [1-9][0-9]*'; then ok AC-1-legacy-reported; else bad AC-1-legacy-reported; fi
check AC-1-window has "$AUDIT" '--window-size=1920,1080'

# AC-2: the durable cases live in the docs-audit test.
test_out="$(bash "$ROOT/tests/test-docs-audit.sh" 2>&1)"
cases=(
    "gate judge: clean metrics exit 0"
    "gate judge: overflow exits 1"
    "gate judge: clipped container exits 1"
    "gate judge: text 0.02 below body exits 1"
    "gate judge: text at body exits 0"
    "gate judge: transformed text exits 1"
    "gate judge: floor follows the reported body"
    "gate judge: source label below floor exits 1"
    "gate judge: source label at floor exits 0"
    "gate judge: legacy label below floor is exempt"
    "gate judge: source label out of frame exits 1"
    "gate judge: overlapping source labels exit 1"
    "gate judge: text overlapping an image exits 1"
    "gate judge: missing slide rows exit 1"
    "gate judge: svg load error exits 1"
    "gate judge: html image load error exits 1"
    "gate judge: font load error exits 1"
    "gate judge: unknown or duplicate manifest row exits 1"
    "gate judge: missing metrics exit 1"
    "static fixture: source label below the floor is rejected"
    "static fixture: curved connector in a source diagram is rejected"
    "static fixture: classless curved path in a source diagram is rejected"
    "gate browser: clean fixture deck exits 0"
    "gate browser: defective fixture deck exits 1"
    "gate browser: nested viewBox, nonuniform scale, and shear sizes are measured"
    "gate browser: label clipped by a nested svg is flagged"
    "gate browser: clipped code block is flagged"
    "gate browser: text overlapping an image is flagged"
    "gate browser: transformed body text is flagged"
    "gate browser: colliding labels are flagged and stacked lines are not"
    "gate browser: diagram image is capped at 756 canvas px"
    "gate browser: result is the same at two window sizes"
    "gate browser: delayed and failed images are handled"
    "gate browser: embedded svg font failure is flagged"
    "gate browser: photo slide places the image beside the text"
)
missing=0
for c in "${cases[@]}"; do
    printf '%s\n' "$test_out" | grep -qxF "PASS $c" || { printf 'missing: %s\n' "$c"; missing=1; }
done
if [ "$missing" -eq 0 ]; then ok AC-2-cases; else bad AC-2-cases; fi

# AC-3: the compaction pilot under the static source rule.
cat > "$PY" <<'PYEOF'
import re, sys
mode = sys.argv[1]
if mode == 'svg':
    svg = open(sys.argv[2], encoding='utf-8').read()
    vb = re.search(r'viewBox="[\d.]+ [\d.]+ ([\d.]+) ([\d.]+)"', svg)
    w, h = float(vb.group(1)), float(vb.group(2))
    sizes = [float(x) for x in re.findall(r'font-size:\s*([\d.]+)px', svg)]
    scale = min(1.0, 1472 / w, 756 / h)
    labels_ok = bool(sizes) and min(sizes) * scale + 0.01 >= 36.48
    stripped = re.sub(r'<(marker|defs)\b.*?</\1>', '', svg, flags=re.S)
    paths = re.findall(r'<path\b[^>]*>', stripped)
    curved = [p for p in paths if re.search(r'\sd="[^"]*[CcQqSsTtAa]', p)]
    sys.exit(0 if (labels_ok if sys.argv[3] == 'labels' else not curved) else 1)
sys.exit(2)
PYEOF
check AC-3-labels python3 "$PY" svg "$ROOT/docs/slides/diagrams/compaction.svg" labels
check AC-3-straight python3 "$PY" svg "$ROOT/docs/slides/diagrams/compaction.svg" straight

# AC-4: the template.
check AC-4-no-vh bash -c "! grep -qE '[0-9]vh' '$TPL'"
check AC-4-body-size has "$TPL" '--body-size: 2.4rem'
check AC-4-no-special-cases bash -c "! grep -qE 'daily-loop-slide|road-trip-slide|axe-slide|about-slide|solution-slide|close-slide|diagram-only' '$TPL'"
if [ "$(grep -cE '\.test\(part\)' "$TPL")" -eq 2 ] && ! grep -E '\.test\(part\)' "$TPL" | grep -vqE 'Appendix|Part \\d'; then ok AC-4-title-matches; else bad AC-4-title-matches; fi
check AC-4-no-small-sizes bash -c "! grep -qE '(1\.9|1\.65|1\.8|1\.5|2\.1|2\.2)rem|0\.85em|0\.48em' '$TPL'"
if has "$TPL" 'photo-slide' && has "$TPL" 'diagram-slide'; then ok AC-4-layouts; else bad AC-4-layouts; fi

# AC-5 to AC-7: the deck, compared with the base deck.
cat > "$PY" <<'PYEOF'
import re, sys
mode, new_path, base_path = sys.argv[1:4]

def slides(path):
    return open(path, encoding='utf-8').read().split('\n---\n')

def norm(text):
    return re.sub(r'\s+', ' ', text).strip()

def info(slide):
    notes = ' '.join(norm(m) for m in re.findall(r'<!--\s*Speaker notes:(.*?)-->', slide, re.S))
    body = re.sub(r'<!--.*?-->', '', slide, flags=re.S)
    lines = [l.rstrip() for l in body.splitlines() if l.strip()]
    img = None
    for l in lines:
        m = re.match(r'!\[.*\]\(slides/diagrams/([a-z0-9-]+)\.svg\)', l.strip())
        if m:
            img = m.group(1)
    heading = next((l for l in lines if l.startswith('## ')), '')
    raw = [l for l in lines if not l.startswith('#') and not l.strip().startswith('![')]
    visible = [l.strip() for l in raw]
    return img, heading, visible, notes, raw

def is_list(line):
    return bool(re.match(r'[-*] ', line))

def list_items(raw):
    """Complete list items: marker line plus indented continuation lines, with the nesting depth."""
    out, item = [], None
    for l in raw:
        if re.match(r'\s*[-*] ', l):
            if item is not None:
                out.append(item)
            item = '%d|%s' % (len(l) - len(l.lstrip()), norm(l))
        elif item is not None and l.startswith((' ', '\t')):
            item += ' ' + norm(l)
        else:
            if item is not None:
                out.append(item)
                item = None
    if item is not None:
        out.append(item)
    return out

new = [info(s) for s in slides(new_path)]
base = [info(s) for s in slides(base_path)]
new_svg = [x for x in new if x[0]]
base_svg = [x for x in base if x[0]]

if mode == 'visible':
    bad = []
    for img, _, vis, _, _ in new_svg:
        extra = [l for l in vis if not is_list(l)] if img == 'road-trip' else vis
        if extra:
            bad.append((img, extra[0][:40]))
    print('visible text on svg slides:', bad)
    sys.exit(1 if bad or not new_svg else 0)
if mode == 'notes':
    bad = []
    if [x[0] for x in new_svg] != [x[0] for x in base_svg]:
        print('svg slide order differs')
        sys.exit(1)
    for (img, _, vis, _, _), (_, _, _, notes, _) in zip(base_svg, new_svg):
        for line in vis:
            if not is_list(line) and norm(line) not in notes:
                bad.append((img, line[:40]))
    print('base paragraphs missing from notes:', bad)
    sys.exit(1 if bad else 0)
if mode == 'roadlist':
    def road(items):
        return [list_items(raw) for img, _, _, _, raw in items if img == 'road-trip']
    a, b = road(new_svg), road(base_svg)
    print('road-trip list items', a, 'vs base', b)
    sys.exit(0 if a == b and a and a[0] else 1)
if mode == 'catalog':
    def entries(items):
        lists, paras = [], []
        for _, heading, _, _, raw in items:
            if heading.startswith('## Appendix'):
                group = re.sub(r', \d+ of \d+$', '', heading[len('## Appendix:'):].strip())
                lists += [(group, i) for i in list_items(raw)]
                paras += [(group, norm(l)) for l in raw if not re.match(r'\s', l) and not is_list(l.strip())]
        return sorted(lists), sorted(paras)
    a, b = entries(new), entries(base)
    print('catalog items', len(a[0]), 'vs base', len(b[0]), '; paragraphs', len(a[1]), 'vs', len(b[1]))
    sys.exit(0 if a == b and a[0] else 1)
if mode == 'plain':
    text = open(new_path, encoding='utf-8').read()
    text = re.sub(r'<!--.*?-->', '', text, flags=re.S)
    text = re.sub(r'^```.*?^```', '', text, flags=re.S | re.M)
    text = re.sub(r'`[^`\n]*`', '', text)
    hits = re.findall(r'</?[A-Za-z][^>\n]*>', text)
    print('html tags:', hits[:5])
    sys.exit(1 if hits else 0)
sys.exit(2)
PYEOF
if git -C "$ROOT" show "$BASE_REF:docs/simple-ai-workflow-slides.md" > "$BASE_DECK" 2>/dev/null && [ -s "$BASE_DECK" ]; then
    check AC-5-no-visible-text python3 "$PY" visible "$DECK" "$BASE_DECK"
    check AC-5-notes-keep-text python3 "$PY" notes "$DECK" "$BASE_DECK"
    check AC-5-road-trip-list python3 "$PY" roadlist "$DECK" "$BASE_DECK"
    check AC-6-catalog python3 "$PY" catalog "$DECK" "$BASE_DECK"
else
    bad "AC-5/6: cannot read the base deck at $BASE_REF"
fi
check AC-7-plain python3 "$PY" plain "$DECK" "$DECK"

# AC-8: the policy.
section_has() {
    awk -v sec="## $1" -v want="- $2" '$0 == sec {on = 1; next} /^## / {on = 0} on && $0 == want {found = 1} END {exit found ? 0 : 1}' "$POLICY"
}
miss=0
while IFS='|' read -r sec clause; do
    section_has "$sec" "$clause" || { printf 'missing clause in %s: %s\n' "$sec" "$clause"; miss=1; }
done <<'EOF'
Type and Palette|Use one body text size of 2.4rem on every slide.
Type and Palette|Keep every slide text element at the body text size or larger, except the slide number and the controls.
Type and Palette|Use the teal and slate palette.
Type and Palette|Do not add stock art.
Source of Truth|Keep the Markdown deck free of HTML tags and CSS.
Diagram Pipeline|Keep every diagram label at 95% of the body text size or larger, measured on the rendered slide.
Diagram Pipeline|Keep every diagram label inside its frame and clear of every other label.
Diagram Pipeline|Draw every diagram connector straight or at right angles.
Diagram Pipeline|Treat a legacy diagram as exempt from the label, frame, overlap, and connector rules only until its conversion ticket lands.
Template|Size an image in canvas pixels and never in viewport units.
Template|Style a slide by its content shape, by being the first slide, or by a Part or Appendix heading, and never by another title.
Review|Run the static guard.
Review|Run the build.
Review|Run the render.
Review|Run the full gate once before the commit.
EOF
if [ "$miss" -eq 0 ]; then ok AC-8-clauses; else bad AC-8-clauses; fi
retired=0
retired_list=('Use one type scale: 2.4rem body, 1.9rem appendix, and a 3.3rem diagram-slide title.' 'Keep every generated diagram label at 32 units or above.' 'Keep a legacy hand-authored SVG at 24 units or above until it is converted.' 'Keep a diagram that the guide already carries; do not redraw it.' "Keep the deck's six-level ladder as the ladder standard." 'Use the teal and slate palette and do not add stock art.' 'Run the static guard, the build, and the render.')
for r in "${retired_list[@]}"; do
    grep -qxF -- "- $r" "$POLICY" && { printf 'retired clause present: %s\n' "$r"; retired=1; }
done
if [ "$retired" -eq 0 ]; then ok AC-8-retired; else bad AC-8-retired; fi
kept=0
base_policy="$(git -C "$ROOT" show "$BASE_REF:ai/policies/ai-policy-presentation.md" 2>/dev/null)"
[ -n "$base_policy" ] || { kept=1; printf 'cannot read the base policy at %s\n' "$BASE_REF"; }
while IFS= read -r line; do
    skip=0
    for r in "${retired_list[@]}"; do [ "$line" = "- $r" ] && skip=1; done
    [ "$skip" -eq 1 ] && continue
    grep -qxF -- "$line" "$POLICY" || { printf 'unaffected bullet missing: %s\n' "$line"; kept=1; }
done < <(printf '%s\n' "$base_policy" | grep '^- ')
if [ "$kept" -eq 0 ]; then ok AC-8-preserved; else bad AC-8-preserved; fi

# AC-9: child tickets and the epic.
FOUND="readable-slide-deck-foundation-type-scale-and-gate.md"
children=("$ISSUES"/open/readable-slide-diagrams-batch-[1-6]-*.md)
if [ "${#children[@]}" -eq 6 ] && [ -f "${children[0]}" ]; then ok AC-9-six-files; else bad AC-9-six-files; fi
content_ok=1
for f in "${children[@]}"; do
    [ -f "$f" ] || { content_ok=0; continue; }
    for field in Reported Reporter IssueType Severity Size Label URL Summary; do
        grep -qE "^$field:" "$f" || { content_ok=0; printf '%s lacks %s\n' "$f" "$field"; }
    done
    grep -qE "^Blocked by:.*$FOUND" "$f" || { content_ok=0; printf '%s lacks the foundation blocker\n' "$f"; }
    for s in '300 characters' '20 text elements' '36.48' '1472x756' 'straight or right-angle'; do
        grep -qF -- "$s" "$f" || { content_ok=0; printf '%s lacks %s\n' "$f" "$s"; }
    done
    awk '/^## Diagrams$/ {d = 1; next} /^## / {d = 0} d && /^- `[a-z0-9-]+`/ {n++} END {exit n >= 1 ? 0 : 1}' "$f" || { content_ok=0; printf '%s has no diagram bullets\n' "$f"; }
    awk '/^## Acceptance criteria$/ {a = 1; next} /^## / {a = 0} a && $0 == "- `bash support-files/audit-slides.sh` exits 0 with zero defects." {x = 1} a && $0 == "- Every diagram in this ticket has manifest status source." {y = 1} END {exit (x && y) ? 0 : 1}' "$f" || { content_ok=0; printf '%s lacks the verbatim acceptance bullets\n' "$f"; }
done
if [ "$content_ok" -eq 1 ]; then ok AC-9-content; else bad AC-9-content; fi
python3 - "$MANIFEST" "${children[@]}" <<'PYEOF' && ok AC-9-partition || bad AC-9-partition
import re, sys
legacy = sorted(l.split('|')[0] for l in open(sys.argv[1], encoding='utf-8') if '|legacy|' in l)
seen = []
for f in sys.argv[2:]:
    text = open(f, encoding='utf-8').read()
    section = re.search(r'^## Diagrams\n(.*?)(?=^## |\Z)', text, re.S | re.M)
    seen += re.findall(r'^- `([a-z0-9-]+)`', section.group(1), re.M) if section else []
print('legacy', len(legacy), 'listed', len(seen))
sys.exit(0 if sorted(seen) == legacy and len(legacy) == 27 else 1)
PYEOF
b6=("$ISSUES"/open/readable-slide-diagrams-batch-6-*.md)
b6_ok=1
if [ -f "${b6[0]}" ]; then
    for n in 1 2 3 4 5; do grep -qE "^Blocked by:.*readable-slide-diagrams-batch-$n-" "${b6[0]}" || b6_ok=0; done
    awk '/^## Acceptance criteria$/ {a = 1; next} /^## / {a = 0} a && $0 == "- The manifest has no legacy row." {x = 1} a && $0 == "- `bash support-files/audit-slides.sh` fails on a legacy row." {y = 1} a && $0 == "- The road-trip slide has no list and uses the diagram-slide size." {z = 1} END {exit (x && y && z) ? 0 : 1}' "${b6[0]}" || b6_ok=0
else b6_ok=0; fi
if [ "$b6_ok" -eq 1 ]; then ok AC-9-batch-6; else bad AC-9-batch-6; fi
epic="$ISSUES/open/readable-slide-deck-type-scale-and-diagrams.md"
epic_ok=1
[ -f "$epic" ] || epic_ok=0
grep -qE "^Blocked by:.*$FOUND" "$epic" 2>/dev/null || epic_ok=0
for n in 1 2 3 4 5 6; do grep -qE "^Blocked by:.*readable-slide-diagrams-batch-$n-" "$epic" 2>/dev/null || epic_ok=0; done
if [ "$epic_ok" -eq 1 ]; then ok AC-9-epic; else bad AC-9-epic; fi

# AC-10: ADR, release, counts.
adr='2026-12-09: Slide deck readability is enforced by a rendered-size gate'
check AC-10-adr grep -qF "## $adr" "$DECISIONS"
if [ "$(grep -cF "$adr" "$DECISIONS")" -eq 2 ]; then ok AC-10-adr-index; else bad AC-10-adr-index; fi
if awk -v h="## $adr" '$0 == h {on = 1; next} /^## / {on = 0} on' "$DECISIONS" | grep -qF '2026-11-26: Slides use a code-driven diagram pipeline and a presentation policy'; then ok AC-10-adr-supersedes; else bad AC-10-adr-supersedes; fi
check AC-10-announcement test -f "$ROOT/docs/announcements/v7.21.0.md"
check AC-10-readme grep -q 'v7.21.0' "$ROOT/README.md"
pin_ok=1
for tf in "$ROOT/tests/test-readme-shape.sh" "$ROOT/tests/test-docs-audit.sh"; do
    grep -qE '"\$README".*docs/announcements/v7\.21\.0\.md' "$tf" || pin_ok=0
    grep -qE '"\$README".*docs/announcements/v7\.20\.0\.md' "$tf" && pin_ok=0
done
if [ "$pin_ok" -eq 1 ]; then ok AC-10-banner-pins; else bad AC-10-banner-pins; fi
check AC-10-docs-sweep bash -c "! grep -qF 'the 32-unit font floor' '$ROOT/docs/protocol-validation-system.md'"
pol=$(find "$ROOT/ai/policies" -maxdepth 1 -name '*.md' | wc -l); proc=$(find "$ROOT/ai/procedures" -maxdepth 1 -name '*.md' | wc -l); tst=$(find "$ROOT/tests" -maxdepth 1 -name 'test-*.sh' | wc -l)
trig=0
for m in "$ROOT"/ai/policies/*.md "$ROOT"/ai/procedures/*.md; do
    trig=$((trig + $(awk '/^## Triggers/ {on = 1; next} /^## / {on = 0} on && /^- / {c++} END {print c + 0}' "$m")))
done
if [ "$pol" -eq 28 ] && [ "$proc" -eq 19 ] && [ "$trig" -eq 70 ] && [ "$tst" -eq 41 ]; then ok AC-10-counts; else bad "AC-10-counts ($pol/$proc/$trig/$tst)"; fi

# AC-11: the suite.
if [ "${SKIP_SUITE:-0}" != "1" ]; then
    MD="$HOME/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2"
    found_ticket="$(ls "$ISSUES/closed/$FOUND" "$ISSUES/in-progress/$FOUND" "$ISSUES/open/$FOUND" 2>/dev/null | head -1)"
    check AC-11-lint "$MD" "$ROOT/README.md" "$DECK" "$POLICY" "$ROOT/docs/announcements/v7.21.0.md" "$ROOT/docs/protocol-validation-system.md" "$DECISIONS" "$ROOT/ai/knowledge/slide-deck-visual-system.md" "$found_ticket" "$epic" "${children[@]}"
    check AC-11-shellcheck shellcheck -S warning "$AUDIT" "$ROOT/support-files/build-slides-html.sh" "$ROOT/support-files/render-slides-preview.sh" "$ROOT/tests/test-docs-audit.sh" "$ROOT/tests/test-readme-shape.sh"
    check AC-11-validator bash "$ROOT/support-files/validate-protocol.sh"
    check AC-11-authoring bash "$ROOT/support-files/validate-policy-authoring.sh" "$POLICY"
    check AC-11-suite bash "$ROOT/tests/run-all.sh"
fi

if [ "$fails" -ne 0 ]; then printf 'FAILED: %s check(s).\n' "$fails"; exit 1; fi
printf 'PASSED: all checks.\n'
```

#### Peer Review Log

- Round 1 (review-10, 2026-12-09 18:10): `CHANGES REQUESTED`: 2 Critical, 17 Major, 3 Minor. Resolutions in this revision:
  - Critical, manifest URL: LLD-002 resolves it with `new URL('diagrams/manifest.tsv', location.href)` and treats a failed fetch or missing row as `unknown`, a defect.
  - Critical, gate not wired: no CI exists; the gate is the pre-commit step by policy and the judge cases run in `tests/run-all.sh` (ADR-R11); the wording `fails the run` replaces `fails the build`.
  - Major, coordinates and nested viewBox: the page uses `getScreenCTM` and `getBoundingClientRect` (LLD-002) and a browser case covers a nested viewBox.
  - Major, completion and counts: `expected`, `expectedSvg`, awaited loads, `AC-1-counts`, and the judge cases for missing rows and load errors.
  - Major, tolerance, clipping, classless curves, `diagram-only` assertion, policy sections, policy wording, road-trip paragraph, catalog entries, child content, epic scope, release approval, CDN skip, verification sampling: addressed in LLD-001 to LLD-009, ADR-R11 to ADR-R13, AC-4 to AC-9, the Deltas, the Verification, and the Close Sequence.
  - Minor, evidence: the scale, the `187` character count, and the `29` SVG slides with `21` paragraphs are corrected above.
  - Added after the review: the supersession of the 2026-11-26 no-redraw rule (ADR-R12), found while preserving policy bullets.
- Round 2 (review-11, 2026-12-09 18:26): `CHANGES REQUESTED`: 1 Critical, 14 Major. Resolutions in this revision:
  - Critical, banner pins: `tests/test-readme-shape.sh:52` and `tests/test-docs-audit.sh:54,217-219` move to `v7.21.0` (Deltas, LLD-006, `AC-10-banner-pins`).
  - Major, body in pixels: a probe element resolves `var(--body-size)` (LLD-001).
  - Major, transforms and runs: `Range` rectangles per text node and the smaller axis scale of `getScreenCTM` (LLD-002); browser cases for nonuniform transforms and for colliding labels, with the shrink rationale in Evidence.
  - Major, readiness: object fonts and SVG `image` loads are awaited, and the manifest is parsed strictly (LLD-002).
  - Major, static floor and road-trip: the static rule is a pre-filter, the rendered gate is the authority, and batch 6 must put the road-trip list into the diagram or its note (LLD-006, LLD-010).
  - Major, title-slide `h2`: added to the type-scale rule (LLD-007).
  - Major, fixtures and CDN: pinned local copies of Reveal and `marked` make the browser cases offline (LLD-011, ADR-R11, ADR-R14); a defective-deck browser case proves that the gate fails.
  - Major, AC-5, AC-6, AC-8, AC-9, AC-10: road-trip list compared with nesting; appendix compared as complete list items plus paragraphs; palette bullet split into two clauses; child tickets checked on `## Diagrams` and `## Acceptance criteria` structure with exact single occurrences and both removal tasks; the trigger count derived and asserted.
  - Major, visual pass and docs sweep: a full-deck contact-sheet pass (`montage`, about ten images) plus full-size views of changed layouts; `docs/protocol-validation-system.md:40` is in the Deltas with `AC-10-docs-sweep`.
- Author controls before round 3 (synthetic implemented tree, then one mutation at a time): the good tree passes every `AC-4` to `AC-10` check; each mutation fails exactly the intended check: an unbolded Commands item removed, a continuation line removed, an appendix group renamed (`AC-6`); a nested road-trip item removed (`AC-5-road-trip-list`); the old palette bullet restored (`AC-8-clauses` and `AC-8-retired`); the audit criterion missing or under the wrong heading, a diagram listed twice in its section, an unknown diagram name, batch 6 without the exemption task (`AC-9`); one old banner pin back (`AC-10-banner-pins`); the 32-unit text back (`AC-10-docs-sweep`); one trigger removed (`AC-10-counts`). Two controls found weak checks (a duplicate listed outside its section, a banner pin satisfied by a stray comment); both were fixed in the script.
- Round 3 (review-12, 2026-12-09): `CHANGES REQUESTED`: 0 Critical, 13 Major, 1 Minor. Resolutions in this revision:
  - Readiness: listeners attach before the object is inserted, HTML images are decoded, font errors are counted, and a `source` SVG may not hold `<image>`, `<foreignObject>`, or an external `href` (LLD-002, LLD-006); browser cases for delayed and failed images.
  - Fixtures: all four jsDelivr URLs are rewritten, the Google Fonts import is dropped, and Chrome blocks every external request (LLD-011, ADR-R14).
  - Geometry: smallest singular value of the CTM (shear), transformed text flagged, canvas-unit normalization with a two-window-size case, nested-`svg` clip boundaries, and an explicit 50% flagged and 30% not flagged collision boundary (LLD-002, LLD-003, LLD-005).
  - Floor follows the reported body (LLD-001, judge case); manifest field validity (LLD-002).
  - Tickets: verbatim positive acceptance bullets and a manifest-status criterion (LLD-010, AC-9).
  - Policy: the combined Review bullet splits into three clauses (fifteen clauses in AC-8).
  - Visual and suite: render at 1920x1080, the densest slide of each layout kind in full size, `AC-11-shellcheck`, and a wider lint list; AC-6 compares paragraphs as a multiset.
  - Not changed, with reason: a right-angle check on path turns (the policy says straight or right-angle, and the clause plus the path-command rule keep every segment straight); the SVG `<image>` wait (replaced by banning `<image>` in source SVGs; no current SVG contains one).
- Author controls after round 3: the controls above ran again with the new verbatim criteria, plus a negated audit criterion, the combined Review bullet restored, a duplicated appendix paragraph, and a batch 6 without the strict-gate criterion; each failed exactly the intended check.
- Round 4 (review-13, 2026-12-09): `CHANGES REQUESTED`: 0 Critical, 8 Major (each reproduced by the reviewer in a browser). Resolutions in this revision:
  - Overlap: per-text-node boxes shrunk by 10% (not 20%), calibrated to `compaction` 0 pairs and the reviewer's `g` over `H` collision flagged (Evidence, LLD-003); a browser case uses that collision.
  - Nested svg: the clip boundary is the nested viewport rectangle mapped through the parent's `getScreenCTM()`, not its bounding box (LLD-002); a browser case uses a `100` px viewport.
  - Normalization: only screen-space HTML rectangles are divided by the Reveal scale; `scrollHeight`, computed sizes, and rectangles inside the SVG object are local (LLD-002); the two-window case compares overflow at both scales.
  - Embedded fonts: `contentDocument.fonts` is scanned for a failed face after `ready` (LLD-002); a browser case.
  - Transforms: the text-owning element's own transform is checked as well as its ancestors (LLD-002).
  - Photo layout: a browser case asserts the text rectangle ends left of the image rectangle (35 cases in AC-2).
  - AC-11: the ticket path search includes `in-progress/`, and the changed knowledge file is linted.
  - AC-8: unaffected bullets are derived from `BASE_REF`, so Narrative, Layout, and every other bullet is guarded.
- Round 5 (review-14, 2026-12-09): `CHANGES REQUESTED`: 0 Critical, 2 Major. Resolutions: the nested viewport maps through the nested svg's own `transform` as well as its parent's CTM, with a translated-viewport fixture; every `img` in the deck is decoded, including hidden slides, with a failed image on a non-current slide in the image case (LLD-002, Deltas).
- Round 6 (review-15, 2026-12-09): `APPROVED`: 0 Critical, 0 Major, 0 Minor. Both round-5 findings resolved.

#### Risks and Rollback

- **Dense diagrams lose words**: the floor forces roughly half the text out of most diagrams. Text moves to speaker notes or the guide; a diagram that carries two ideas becomes two slides. Mitigation: the text budget in each child ticket and the batch size of five.
- **Slide count grows**: the appendix at body size takes about nine more slides, the tree slide one more, and some diagrams may split. The appendix is a reference catalog; story slides keep one idea each.
- **Section, title, and About slides overflow** at `2.4rem`: the gate shows each; trim words on those slides only.
- **The page collector needs Chrome and the CDN**: offline runs cannot measure. The judge rules run without either; browser cases skip with a message, and the plan's check script reports a skip as a failure here.
- **Legacy diagrams stay below the floor** until each batch lands, so the deck is mixed for a while. The gate reports `legacy-exempt` on every run, and batch 6 depends on all earlier batches.
- **D2 curved connectors**: D2's default layout can emit curved paths. The static rule rejects them in source diagrams; the child tickets choose a layout and connector settings that give straight or right-angle segments (the pilot did).
- **Superseding the no-redraw rule** changes the guide's `blackbox-state` and `skills-layers` pictures and the ladder; their content stays. The user can veto ADR-R12 at plan review.
- **Rollback**: the branch is one squash commit; revert it on `master`. The child tickets are plain files and can be deleted without effect on the deck.

#### Close Sequence

- Repo: `Simple-AI-Workflow` (`/home/kamran/Projects/Personal/Simple-AI-Workflow`); base ref `master`; merge mode `direct` (from `ai-customization.md`); remote `origin`.
- Ticket: `ai/issues/open/readable-slide-deck-foundation-type-scale-and-gate.md`, moved to `ai/issues/closed/` in the branch with this plan attached under `## Implementation Plan`. The epic `ai/issues/open/readable-slide-deck-type-scale-and-diagrams.md` stays open; the branch updates its `Blocked by` line.
- Baseline: commit the current planning records as one `chore(plans)` commit on `master` before opening the branch: this plan, both tickets, the checkpoint (`ai/daily-checkpoints/2026-12-09.md`), and the state files. The implement preflight re-verifies the clean tree and the path list.
- Branch: `feature/slide-deck-readability-gate-and-type-scale`, opened after the baseline commit; the ticket moves to `in-progress/` on it.
- Work on the branch: the Deltas, the diff-scoped implementation peer review until `APPROVED`, the knowledge update, the checkpoint, and the plan attached to the ticket and deleted.
- Release drafts: write the announcement, the README banner text, and the GitHub release body to a temporary file, run the outbound scrub, show the exact text, and wait for the user's approval before finalizing the branch files and before publishing.
- Commit: one squash commit `feature(slides): enforce readable slide text and diagram labels with a rendered-size gate (v7.21.0)`; no AI attribution trailer.
- Ship: terminal gate (branch at least one commit ahead, clean tree); squash merge to `master`; delete the branch; push `master`.
- Release: after the merge, rerun the check script on `master` (`BASE_REF` set to the baseline commit), create the annotated tag `v7.21.0`, push it, and publish the GitHub Release from the approved text.
- Evidence: the check script output (all `PASS`), the audit summary line with zero defects, the validator and suite results, and the rendered PNGs of the changed slides.
