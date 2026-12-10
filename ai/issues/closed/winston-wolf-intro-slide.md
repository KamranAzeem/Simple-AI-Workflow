Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Add Winston Wolf (Pulp Fiction) two-image slide right after introduction

Description:

Goal: add a slide at the beginning of `docs/simple-ai-workflow-slides.md` immediately after the `About me` introduction slide featuring two Pulp Fiction images side by side and a YouTube link at the bottom.

User requirements (captured from `ai/notes/notes.md`):

- Left image: "I am Winston Wolf. I solve problems." (`https://media0.giphy.com/media/v1.Y2lkPTc5MGI3NjExN3J5ZzJ3MTJ2bzV4aWJiM3lnb2o4djgycG02eG13YWQ1NDhkZmpycCZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3otPoCmoVM8gvKbAEo/giphy.gif`)
- Right image: "Do as I say, when I say it." (`https://media1.giphy.com/media/v1.Y2lkPTc5MGI3NjExaGNvdmxxN25qMTlzbGxlcWdtbWZkcTFseTMzODBpangzNHJjYTcwbSZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/xUA7bebzsiDP5Jmati/giphy.gif`)
- No heading, no title, and no body text on the slide — only the two images (loaded directly from their Giphy URLs) and a bottom Markdown YouTube link (`https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s`).

---
2026-12-10
Confirmed decisions: use `https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s` as a Markdown link (avoiding raw `<iframe>` for `MD033` lint and offline stability; `watch` opens directly in the browser, noting `end=54` is not enforced by `watch`), load both Pulp Fiction GIFs directly from their Giphy URLs, add a content-shape `.two-image-slide` layout in `support-files/slides-html.template.html`, and deliver as a docs-only squash merge (no release). Plan attached below. Implemented on `docs/winston-wolf-intro-slide`: added `.two-image-slide` CSS/JS in `support-files/slides-html.template.html`, inserted Slide 3 in `docs/simple-ai-workflow-slides.md`, rebuilt `docs/slides/simple-ai-workflow-slides.html`, added exact Slide 3 content and headless Chrome layout assertions in `tests/test-docs-audit.sh`, verified `audit-slides.sh` (`94/0`), inspected `slide-03.png` (`1920x1080`), passed `tests/run-all.sh` (`42/42`), `validate-protocol.sh` (`8/8`), `shellcheck` (`0`), `markdownlint-cli2` (`0`), and implementation peer review (`ai/code-review-reports/2026-12-10_22-29_review-39.md` **APPROVED**).

## Implementation Plan

```markdown
# Plan: Winston Wolf two-image introduction slide

## Goal

- Insert a headingless two-image slide immediately after `## About me` in `docs/simple-ai-workflow-slides.md` showing the two Pulp Fiction GIFs side by side and a bottom Markdown YouTube link (`https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s`).
- Add a content-shape `.two-image-slide` CSS/JS layout to `support-files/slides-html.template.html` (reusable for future two-image slides such as `multitool-vs-two-tools-slide.md`) and rebuild `docs/slides/simple-ai-workflow-slides.html` with `support-files/build-slides-html.sh`.

## Evidence

- Sources read in full: `ai/issues/open/winston-wolf-intro-slide.md`; `ai/notes/notes.md`; `docs/simple-ai-workflow-slides.md` (lines 1-115); `support-files/slides-html.template.html`; `support-files/build-slides-html.sh`; `support-files/audit-slides.sh`; `support-files/render-slides-preview.sh`; `ai/policies/ai-policy-presentation.md`; `ai/knowledge/slide-deck-visual-system.md`; `ai/policies/ai-policy-meta.md`; `tests/test-docs-audit.sh` (lines 415-465); `.markdownlint-cli2.jsonc`.
- Duplicate and blocker check: `Blocked by` is empty; 0 upstream open issues (`gh issue list`); no duplicate slide ticket exists.
- Template class trap observed in `support-files/slides-html.template.html:99-103`:
  - Existing JS classifies any slide after slide 1 that has a non-SVG `<img>` and non-empty text (`<p><a ...>`) as `.photo-slide`, which positions `img` absolutely on the right at `max-width: 30%`. Without a `.two-image-slide` check before `.photo-slide`, the two GIFs would overlap in the right column.
- External URL reachability verified (`curl -sIL --max-time 10`):
  - Left GIF (`3otPoCmoVM8gvKbAEo`): `HTTP/2 200`, `content-type: image/gif`, `1,136,123` bytes.
  - Right GIF (`xUA7bebzsiDP5Jmati`): `HTTP/2 200`, `content-type: image/gif`, `770,436` bytes.
  - YouTube watch link (`https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s`; `/embed/` failed direct click playback, so `watch` is used, noting `end=54` only applies to embeds).
- Markdown lint and test constraints:
  - `.markdownlint-cli2.jsonc` enforces `MD033` (no inline HTML), so the bottom video reference stays a pure Markdown link rather than an `<iframe>`.
  - `tests/test-docs-audit.sh:439-440` asserts `photo-slide` and `diagram-slide` in `support-files/slides-html.template.html`, and has no hardcoded `93` slide count.
  - `ai-policy-meta.md` exempts docs-only presentation/template layout additions (which alter no protocol rule, contract, procedure behavior, or validator/script CLI interface) from adding an ADR entry.

## Depth

Ticket size `S`; risk low (docs-only deck and slide template update, no release, no protocol rule change). Context plus Acceptance Criteria follow.

## Context

- User explicitly specified: use `https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s` as a plain Markdown URL (starting at `0s`; `/embed/` does not work when clicked directly), embed both Pulp Fiction GIFs directly via their Giphy URLs, omit slide heading/title/body text, place right after `## About me` (Slide 3), and deliver via a docs-only squash merge.
- Per `AGENTS.md` Precedence (Level 1 user instruction > Level 4 policy), omitting a slide title on this specific slide overrides `ai-policy-presentation.md` `## Narrative` (`Make the slide title the assertion`) for this slide alone, while `.two-image-slide` follows `## Template` by styling strictly on content shape (`2` non-SVG images without a list).

## Decisions (ADR)

- D1 Content-shape layout: add `.two-image-slide` in `support-files/slides-html.template.html` matching sections with at least two non-SVG `<img>` elements and no `<ul>`/`<ol>`, evaluated before `.photo-slide` so both images render side by side in a `1fr 1fr` CSS grid (`max-height: 620px`, canvas px only, zero `vh` units) and the bottom link spans full width (`grid-column: 1 / -1`) at `2.4rem`.
- D2 External GIFs and Markdown video link: use the two user-supplied Giphy URLs directly in `docs/simple-ai-workflow-slides.md` separated by a blank line so `marked` emits two `<p>` containers, followed by `[Watch the clip on YouTube](https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s)` (honoring `MD033`).
- D3 Audit test coverage: add a `.two-image-slide` assertion and check in `tests/test-docs-audit.sh` alongside `photo-slide` and `diagram-slide`.
- D4 Release: none (docs-only squash merge to `master`).

## Deltas

- Edit `support-files/slides-html.template.html`: add `.two-image-slide` CSS (2-column grid, `max-height: 620px`, centered full-width link footer, no `vh` units) and JS class detection before `.photo-slide`.
- Edit `docs/simple-ai-workflow-slides.md`: insert the headingless two-GIF + YouTube-link slide between `## About me` and `## Part 1: The Pain`.
- Rebuild `docs/slides/simple-ai-workflow-slides.html` via `bash support-files/build-slides-html.sh`.
- Edit `tests/test-docs-audit.sh`:
  - Assert `two-image-slide` exists in `support-files/slides-html.template.html`.
  - Add an exact Slide 3 content check on `docs/simple-ai-workflow-slides.md` verifying the section immediately after `## About me` and immediately before `## Part 1: The Pain` has exactly 3 non-empty lines: left image `![...](https://media0.giphy.com/media/v1.Y2lkPTc5MGI3NjExN3J5ZzJ3MTJ2bzV4aWJiM3lnb2o4djgycG02eG13YWQ1NDhkZmpycCZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3otPoCmoVM8gvKbAEo/giphy.gif)`, right image `![...](https://media1.giphy.com/media/v1.Y2lkPTc5MGI3NjExaGNvdmxxN25qMTlzbGxlcWdtbWZkcTFseTMzODBpangzNHJjYTcwbSZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/xUA7bebzsiDP5Jmati/giphy.gif)`, and bottom Markdown link `[...](https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s)` (zero ATX headings, zero other body text, and no extra images).
  - Add an offline headless Chrome fixture slide in `clean.html` asserting exclusive `two-image-slide` classification (never `photo-slide`), side-by-side image geometry (`img0.right <= img1.left` and overlapping vertical bounds), link below both images (`link.top >= max(img0.bottom, img1.bottom)`), and unchanged `photo-slide` behavior on 1-image slides.
- Note: if `support-files/audit-slides.sh` hits transient external-GIF latency under `10s` `decodeAllImages`, keep `support-files/audit-slides.sh` / `slides-html.template.html` strictly within `<= 10000ms` unless network failure requires flagging to the user.

## Acceptance Criteria

- AC1: Slide placement, order, and headingless content. Assertion: the new Slide 3 check in `tests/test-docs-audit.sh` passes on `docs/simple-ai-workflow-slides.md`, verifying Slide 3 sits strictly between `## About me` and `## Part 1: The Pain` and contains exclusively the left Giphy image URL (`https://media0.giphy.com/media/v1.Y2lkPTc5MGI3NjExN3J5ZzJ3MTJ2bzV4aWJiM3lnb2o4djgycG02eG13YWQ1NDhkZmpycCZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3otPoCmoVM8gvKbAEo/giphy.gif`), followed by the right Giphy image URL (`https://media1.giphy.com/media/v1.Y2lkPTc5MGI3NjExaGNvdmxxN25qMTlzbGxlcWdtbWZkcTFseTMzODBpangzNHJjYTcwbSZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/xUA7bebzsiDP5Jmati/giphy.gif`), followed by the Markdown link `[...](https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s)`, with zero headings, zero extra body lines, and `2` images total.
- AC2: Template layout, behavioral geometry, and HTML sync. Assertion: `support-files/slides-html.template.html` defines `.two-image-slide` with zero `vh` units; `tests/test-docs-audit.sh` offline Chrome fixture passes proving 2-image slides get `two-image-slide` (never `photo-slide`), render both images side by side (`img0.right <= img1.left`), place the link strictly below both images, and leave 1-image `photo-slide` layout unchanged; `docs/slides/simple-ai-workflow-slides.html` matches a fresh `bash support-files/build-slides-html.sh` output byte-for-byte.
- AC3: Visual and automated slide audit. Assertion: `bash support-files/audit-slides.sh` passes on all `94` slides (`overflow 0; text-below-body 0; text-overlap 0; labels-below-floor 0; labels-out-of-frame 0; labels-overlapping 0; measure-errors 0`), and visual inspection of rendered `slide-03.png` at `1920x1080` confirms both GIFs appear side by side with the YouTube link cleanly below and no clipping.
- AC4: Lint, docs audit, and full suite. Assertion: `npx --no-install markdownlint-cli2` over changed non-ignored markdown files reports `0` issues, `bash tests/test-docs-audit.sh` passes, `bash support-files/validate-protocol.sh` passes `8/8`, and `bash tests/run-all.sh` passes `42/42`.

## Verification

- Rebuild `docs/slides/simple-ai-workflow-slides.html` via `bash support-files/build-slides-html.sh`.
- Run `bash support-files/audit-slides.sh` (`94` slides, `0` errors).
- Render Slide 3 (`bash support-files/render-slides-preview.sh 3`), inspect `ai/artifacts/slides-preview/slide-03.png` with `view`, and delete `ai/artifacts/slides-preview/`.
- Run `npx --no-install markdownlint-cli2` on changed non-ignored `.md` files, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` (which runs `tests/test-docs-audit.sh` including the AC1 Slide 3 content/order check and AC2 `.two-image-slide` / `.photo-slide` Chrome assertions).

## Peer Review Log

- Round 1, `ai/code-review-reports/2026-12-10_22-16_review-36.md`: CHANGES REQUESTED (0 Critical, 4 Major). Fixed in revision 1: added Slide 3 left/right GIF order + executable content check to AC1, added behavioral side-by-side/link-below/exclusive-class/`photo-slide`-regression assertions in `tests/test-docs-audit.sh` (AC2), and fixed `Close Sequence` ordering.
- Round 2, `ai/code-review-reports/2026-12-10_22-18_review-37.md`: CHANGES REQUESTED (0 Critical, 2 Major). Fixed in revision 2: moved the runnable AC1 Slide 3 exact-URL/exact-3-line check into `tests/test-docs-audit.sh` (`## Deltas`, `## Acceptance Criteria`, `## Verification`), and explicitly excluded `.markdownlint-cli2.jsonc`-ignored `ai/notes/notes.md` from the baseline `markdownlint-cli2` lint gate (`## Close Sequence`).
- Round 3, `ai/code-review-reports/2026-12-10_22-22_review-38.md`: **APPROVED** (0 Critical, 0 Major, 0 Minor). Ready to implement.

## Risks and Rollback

- External GIF availability: direct Giphy URLs depend on internet access during live `audit-slides.sh` runs and offline talks; accepted explicitly by the user. Note `tests/test-docs-audit.sh` offline fixture uses `AUDIT_CHROME_ARGS` blocking external network only for its local fixture HTML, which uses local `axe.jpg`.
- Rollback: revert `docs/simple-ai-workflow-slides.md`, `docs/slides/simple-ai-workflow-slides.html`, `support-files/slides-html.template.html`, and `tests/test-docs-audit.sh`.

## Close Sequence

- Repo: `KamranAzeem/Simple-AI-Workflow`, local clone at the project root.
- Base ref: `master`. Merge mode: `direct` (squash), docs-only (`no release`, `no tag`, `no announcement`).
- Baseline: lint `ai/plans/winston-wolf-intro-slide.md` and `ai/issues/open/winston-wolf-intro-slide.md` with `markdownlint-cli2` (`ai/notes/notes.md` is ignored by `.markdownlint-cli2.jsonc`), verify `git status --short` matches the exact three-file list (`ai/plans/winston-wolf-intro-slide.md`, `ai/issues/open/winston-wolf-intro-slide.md`, `ai/notes/notes.md`), commit as `chore(plans): record approved Winston Wolf slide plan`, and verify clean tree before opening the branch.
- Branch to create at implementation: `docs/winston-wolf-intro-slide`.
- Implementation close order (`STEP-REVIEW` -> `STEP-RECORD` -> `STEP-COMMIT` -> Terminal Gate -> `STEP-SHIP`):
  1. Run implementation peer review (`STEP-REVIEW`) until `APPROVED`.
  2. In `STEP-RECORD`: attach this plan verbatim under `## Implementation Plan` in the ticket, replace the plan link with `Plan attached below.`, `git mv` to `ai/issues/closed/winston-wolf-intro-slide.md`, `git rm` `ai/plans/winston-wolf-intro-slide.md`, write the branch checkpoint (`PROCEDURE WRITE-CHECKPOINT`), and run `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint` **before** committing.
  3. In `STEP-COMMIT`: run `markdownlint-cli2` over changed `.md` files, `bash support-files/audit-slides.sh`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh`, then commit all changes on `docs/winston-wolf-intro-slide`.
  4. Terminal gate (clean tree): confirm branch `>= 1` commit ahead of `master`, `git status --short` clean, and `bash tests/test-write-checkpoint-artifacts.sh --range master HEAD --expect-checkpoint` passes.
  5. Squash-merge (`docs(slides): add Winston Wolf two-image introduction slide`) to `master`, delete the branch, and push `origin/master` (no release, no tag, no announcement).
```

Acceptance criteria (to refine during planning):

- Slide added immediately after `About me` in `docs/simple-ai-workflow-slides.md` and rebuilt into `docs/slides/simple-ai-workflow-slides.html` with no heading/title/body text, two side-by-side images, and the bottom YouTube link.
- Passes `support-files/audit-slides.sh`, visual PNG inspection at `1920x1080`, `markdownlint-cli2`, `tests/test-docs-audit.sh`, and `tests/run-all.sh`.

Related: `docs/simple-ai-workflow-slides.md`, `docs/slides/assets/kamran-azeem.jpg`, `ai/knowledge/slide-deck-visual-system.md`, `ai/policies/ai-policy-presentation.md`.
