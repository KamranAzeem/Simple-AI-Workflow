Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: XL)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md, readable-slide-diagrams-batch-1-assistant-and-memory.md, readable-slide-diagrams-batch-2-brain-ladder-and-roles.md, readable-slide-diagrams-batch-3-loop-roots-and-scopes.md, readable-slide-diagrams-batch-4-skills-quality-and-jobs.md, readable-slide-diagrams-batch-5-routing-safety-and-team.md, readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md
Summary: Make the slide deck readable on a projector: larger type, diagram labels as large as body text, straight arrows, and a cheaper presentation workflow

Description:

## Problem

- Slide text and diagram labels are hard to read on a projector or large screen. This is a long-standing complaint, and past deck iterations were slow and token heavy without fixing it.
- Slide body text is 2.4rem (about 38 units on the 1600-wide canvas), but diagram slides, the appendix, section slides, and the title slide drop to 1.9rem, 1.65rem, and 1.5rem.
- 27 of the 28 diagrams are legacy hand-authored SVGs; `compaction` is the one source-backed D2 diagram (the pilot, 40-unit labels, straight arrows). The legacy diagrams' effective label size is about 24 to 27 units (an internal CSS map raises raw `font-size="14"` to `24px`), so their labels are about 60% of body text size.
- Several flow diagrams use awkward curved arrows.
- `tests/test-docs-audit.sh` checks the 32-unit floor only on source-backed diagrams (only `compaction` today) and the 24-unit floor only on `moe-routing.svg`; the other legacy SVGs have no size guard.
- `support-files/audit-slides.sh` prints `audited N slides; overflow M` and exits `0` even when `M` is above `0`, so it cannot fail a check by itself; it needs a failing exit status.
- `support-files/slides-html.template.html` still carries per-slide CSS special cases matched on slide titles (`daily-loop-slide`, `road-trip-slide`, `axe-slide`, `about-slide`, `solution-slide`); each one is a hidden coupling that makes edits costly. The `compaction-slide` case was removed in the pilot.

## Scope

- Raise the type scale so no slide text is smaller than the body size on diagram, section, appendix, and title slides, and verify `0` overflow.
- Set one diagram rule: a label is never smaller than slide body text (about 40 units on the 1600-wide canvas), measured as the displayed size on the rendered slide (SVG units times the scale at which the slide fits the image), not as raw SVG units. The compaction pilot displays at about 37 px against 38 px body text.
- Redraw the legacy diagrams in D2 with straight or right-angle connectors, reusing the theme from the compaction pilot in `slide-deck-ordering-and-flow-improvements.md`; split into child tickets by batch before implementation (size `XL`).
- Make `tests/test-docs-audit.sh` enforce the label floor on every referenced SVG, legacy included, and give `support-files/audit-slides.sh` a failing exit status when overflow is above `0`.
- Update `ai-policy-presentation.md` for low-cost iteration: the Markdown deck stays plain (no embedded HTML or CSS), per-slide template special cases are avoided, and only changed slides are rebuilt and inspected.

## Acceptance criteria

- On a 1920x1080 render, no slide text is smaller than the body size, and `bash support-files/audit-slides.sh` reports `0` overflow.
- Every referenced diagram is source-backed with labels at or above the agreed floor, and `tests/test-docs-audit.sh` fails when any referenced SVG has a label below the floor.
- No diagram uses curved or squiggly connectors.
- `docs/simple-ai-workflow-slides.md` contains no HTML tags, and the presentation policy states the plain-Markdown and changed-slide-only rules.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh`, and `bash tests/run-all.sh` pass.

## Epic note

- 2026-12-09: this ticket is the epic. It stays open until its work lands through `readable-slide-deck-foundation-type-scale-and-gate.md` (type scale, gate, template, policy) and six child tickets that redraw the legacy diagrams in D2. Its original acceptance criteria stay in force and close with the last child. The foundation plan fixes the label floor at 95% of body text (`36.48` canvas px) instead of the 40-unit estimate above.
- 2026-12-10: Closed alongside `readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md` (`v7.21.1`) after shipping the readability foundation (`v7.21.0`), redrawing all 27 legacy diagrams in D2 across Batches 1 to 6 (`29` source-backed diagrams total), and enforcing the strict `source`-only slide gate (`0` legacy rows, `0` defects).
