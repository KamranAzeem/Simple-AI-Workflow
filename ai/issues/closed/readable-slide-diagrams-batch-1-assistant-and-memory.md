Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 1 in D2 (assistant and memory) to pass the rendered-size gate

Description:

## Diagrams

- `ai-nutshell`
- `context-window`
- `memory-gap`
- `blackbox-state`
- `out-of-band`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.
- Note that `blackbox-state` is shared with `docs/workflow-guide.md`; keep its meaning intact across both files.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Grilled scope decisions (no speaker notes used on any slide; split `context-window` into two D2 diagrams and split `out-of-band` into tree diagram + concise bullet slide) and planned. Plan review `ai/code-review-reports/2026-12-10_00-34_review-01.md` **APPROVED**. Implemented all six D2 sources, updated manifest and 93-slide deck (`audit-slides.sh` `0` defects, visual check passed, `41/41` suite, `8/8` validator, `review-02` **APPROVED**). Plan attached below.

## Implementation Plan

```markdown
# Plan: Redraw slide diagrams batch 1 in D2 (assistant and memory)

## Goal

Replace the five Batch 1 legacy SVGs (`ai-nutshell`, `context-window`, `memory-gap`, `blackbox-state`, `out-of-band`) with D2 source-backed SVGs in `docs/slides/diagrams/src/`, splitting `context-window` and `out-of-band` so all spoken points stay visible on slides at `>= 36.48` canvas px (`<= 300` chars and `<= 20` text elements per diagram) while preserving `blackbox-state` parity for `docs/workflow-guide.md`.

## Evidence

- Ticket: `ai/issues/open/readable-slide-diagrams-batch-1-assistant-and-memory.md` (`Reported: 2026-12-09`, `P2`, `M`, `Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md`).
- Blocker verification: `ai/issues/closed/readable-slide-deck-foundation-type-scale-and-gate.md` is closed (`master` at `8b64a58`, `v7.21.0`). Zero open blockers remain.
- Duplicate/trunk check: `git log -n 5 --oneline` (`8b64a58` .. `2bb5c0a`) and `ai/issues/open/*.md` show no overlapping Batch 1 implementation on trunk or in progress.
- Legacy SVG inventory measured on disk (`docs/slides/diagrams/*.svg`):
  - `ai-nutshell.svg`: `viewBox="0 0 1600 900"`, `31` text elements, `567` chars (Memory/Brain/Tools cards; per `ai/knowledge/slide-deck-visual-system.md`, Memory must sit left, Brain/Model middle, Tools right).
  - `context-window.svg`: `viewBox="0 0 1600 900"`, `34` text elements, `658` chars (two concepts: 4-slot stage + Web chat vs. Local assistant comparison).
  - `memory-gap.svg`: `viewBox="0 0 1600 900"`, `19` text elements, `498` chars (3 cards: Prompt tax, Context loss, Scattered state).
  - `blackbox-state.svg`: `viewBox="0 0 1600 900"`, `26` text elements, `582` chars (shared with `docs/workflow-guide.md:20`; compares per-assistant hidden dirs against `ai/state/`, `ai/issues/`, `ai/knowledge/`, `ai/daily-checkpoints/`).
  - `out-of-band.svg`: `viewBox="0 0 1600 900"`, `36` text elements, `872` chars (two concepts: Single Project vs. Solution Root trees + 5 "Why out of band" bullets and "Not a vault" rule).
- Reference slides (`docs/simple-ai-workflow-slides.md:155-192`) and guide (`docs/workflow-guide.md:18-20`) confirmed; `tests/test-docs-audit.sh` dynamically reads `docs/slides/diagrams/manifest.tsv` and asserts every deck diagram reference exists in the manifest with no hardcoded slide count.
- Tooling verified: `d2` (`~/.local/bin/d2`), `support-files/build-slide-diagrams.sh`, `support-files/build-slides-html.sh`, `support-files/audit-slides.sh`, and `support-files/render-slides-preview.sh` are live on `master`.
- Uncommitted trunk state verified (`git status --short`): `ai/daily-checkpoints/2026-12-09.md`, `ai/daily-checkpoints/2026-12-10.md`, `ai/state/context.md`, and `ai/state/progress.md` hold the checkpoint updates (`v7.21.0` ship + pre-implementation Batch 1 checkpoint).

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, backed by user grilling (`2026-12-10`).

## Context

User grilling (`2026-12-10`) settled three rules for Batch 1 (and saved the no-speaker-notes rule for future batches):

1. **No hidden speaker-note talking points:** the presenter does not use speaker notes on any slide, so every talking point must remain visible on the slides rather than moving into speaker notes.
2. **Split dense or two-idea diagrams:** instead of hiding content in speaker notes, split `context-window` into two diagram slides (`context-window.svg` for the 4-slot stage + `web-vs-local.svg` for the Web chat vs. Local assistant comparison) and split `out-of-band` into a two-tree diagram (`out-of-band.svg`) plus one concise `2.4rem` Markdown bullet slide (`Why ai/ stays out of band, and not a vault`).
3. **Time and token budget:** keep D2 files minimal (reusing the `compaction.d2` grid/teal-slate class style, avoiding unnecessary arrows on card grids, and visually inspecting only the changed Batch 1 slides per `ai-policy-presentation.md` `## Review`).

## Decisions (ADR)

- **ADR-1 (No speaker-note-only offloading):** Keep every spoken point on the visible slide (in D2 diagram labels within `300` chars or on a split slide) rather than relying on speaker notes, and record this rule in `ai/knowledge/slide-deck-visual-system.md` for Batches 2-6.
- **ADR-2 (Split `context-window` into two D2 diagrams):** Move the `Web chat` vs. `Local assistant` comparison into `docs/slides/diagrams/src/web-vs-local.d2` (`web-vs-local.svg`, added to `manifest.tsv` as `source`) so `context-window.svg` keeps the 4 competing slots (`RULES`, `STATE`, `WORK`, `CODE`) clean and readable under `300` chars.
- **ADR-3 (Split `out-of-band` into tree diagram + plain Markdown slide):** Keep `out-of-band.d2` focused on the `Single project (.git/)` vs. `Solution root (no .git)` trees, and place the five rationale bullets plus `"Not a password vault"` / `"backup ai"` into a new `2.4rem` Markdown bullet slide (`## Why ai/ stays out of band, and not a vault`) to save D2 layout tokens and guarantee readability.
- **ADR-4 (D2 grid pattern and font scale):** Use D2 `grid-columns` + `style.font-size: 40` (or `38-40` with compact padding so rendered width stays near `1472` px and scale stays near `1.0`, keeping all labels `>= 36.48` canvas px), plain quoted `\n` labels (never `|md` `foreignObject`), zero curved connectors, and teal/slate palette (`#0090C1`, `#007AA3`, `#2B3A42`, `#E6F5FA`, `#F7FAFB`, `#FFFFFF`).
- **ADR-5 (Docs-only change without release):** Per `ai/knowledge/release-practices.md`, Batch 1 changes only diagrams, slides, manifest, and visual-system knowledge (no policy, procedure, trigger, or validator change), so it squash-merges to `master` with no tag or release.

## Deltas

- `docs/slides/diagrams/src/ai-nutshell.d2` -> `docs/slides/diagrams/ai-nutshell.svg` (new source replacing legacy SVG, `<= 300` chars, `<= 20` `<text>` elements):
  - Three cards left-to-right: `MEMORY` (`Context + ai/ files`, `Forgets without disk`), `BRAIN` (`The model (LLM)`, `Swappable, not workflow`), `TOOLS` (`Your machine`, `Files, grep, git, tests`), plus `near: bottom-center` takeaway `Model is rented. Memory and tools are yours.`
- `docs/slides/diagrams/src/context-window.d2` -> `docs/slides/diagrams/context-window.svg` (new source replacing legacy SVG, `<= 300` chars, `<= 20` `<text>` elements):
  - Container `CONTEXT WINDOW (bounded)` with 4 horizontal slots (`RULES: AGENTS.md`, `STATE: ai/state/`, `WORK: issues, plans`, `CODE: src/, tests`), plus bottom takeaway `Context costs tokens, latency, and attention.`
- `docs/slides/diagrams/src/web-vs-local.d2` -> `docs/slides/diagrams/web-vs-local.svg` (new source + new slide, `<= 300` chars, `<= 20` `<text>` elements):
  - Two cards: `Web chat` (`Prompt only`, `No project files`, `Lost when tab closes`) and `Local assistant` (`Reads rules, state, code`, `Memory saved in ai/`, `Resumes next session`).
- `docs/slides/diagrams/src/memory-gap.d2` -> `docs/slides/diagrams/memory-gap.svg` (new source replacing legacy SVG, `<= 300` chars, `<= 20` `<text>` elements):
  - Three cards: `PROMPT TAX` (`Repeat stack & rules`, `Every session`), `CONTEXT LOSS` (`Next steps live in chat`, `Gone when tab closes`), `SCATTERED STATE` (`Two tools, two truths`, `No shared trail`), plus bottom takeaway `Put state on disk, not in chat.`
- `docs/slides/diagrams/src/blackbox-state.d2` -> `docs/slides/diagrams/blackbox-state.svg` (new source replacing legacy SVG, `<= 300` chars, `<= 20` `<text>` elements; shared with `docs/workflow-guide.md:20`):
  - Two cards: `Without a protocol` (`Assistant A: ~/.assistant-a/`, `Assistant B: ~/.assistant-b/`, `logs, memory, config`, `No shared truth`) and `With the workflow` (`ai/state/ (now & next)`, `ai/issues/ (work)`, `ai/knowledge/ (lessons)`, `ai/daily-checkpoints/ (trail)`), plus bottom takeaway `Memory belongs to the project, not the tool.`
- `docs/slides/diagrams/src/out-of-band.d2` -> `docs/slides/diagrams/out-of-band.svg` (new source replacing legacy SVG, `<= 300` chars, `<= 20` `<text>` elements):
  - Two tree cards: `SINGLE PROJECT (.git/)` (`my-webapp/`, `src/, design-docs/`, `ai/ (git-ignored)`) and `SOLUTION ROOT (no .git)` (`solution/`, `ai/ (out of band)`, `web-api/, infra/, web/`), plus bottom takeaway `ai/ sits beside code, out of product git history.`
- `docs/slides/diagrams/manifest.tsv`:
  - Update `ai-nutshell`, `context-window`, `memory-gap`, `blackbox-state`, and `out-of-band` rows to `source|<name>.d2|`.
  - Add row `web-vs-local|source|web-vs-local.d2|`.
- `docs/simple-ai-workflow-slides.md` and `docs/slides/simple-ai-workflow-slides.html`:
  - Keep slides for `ai-nutshell`, `context-window`, `memory-gap`, `blackbox-state`, and `out-of-band` plain Markdown (`## Heading` + `![Alt](slides/diagrams/<name>.svg)`).
  - Add `## Web chat forgets; a local assistant reads disk` with `![Web chat vs local assistant](slides/diagrams/web-vs-local.svg)` right after `context-window`.
  - Add `## Why ai/ stays out of band, and not a vault` with five concise bullets (`Clean product tree`, `Clean git history`, `Local by default`, `Not a password vault`, `Easy backup` with `"backup ai"`) right after `out-of-band`.
  - Rebuild `docs/slides/simple-ai-workflow-slides.html` via `bash support-files/build-slides-html.sh`.
- `docs/workflow-guide.md`:
  - Verify `blackbox-state.svg` reference (`docs/workflow-guide.md:20`) matches the updated diagram and surrounding prose (`18`).
- `ai/knowledge/slide-deck-visual-system.md`:
  - Add one rule under `## Rule or Fix` noting that the presenter does not use speaker notes, so spoken points stay on visible slides (splitting dense diagrams rather than hiding content in speaker notes).

## Acceptance Criteria

- **AC-1 (Manifest status `source` and D2 compilation):** Every Batch 1 diagram (`ai-nutshell`, `context-window`, `web-vs-local`, `memory-gap`, `blackbox-state`, `out-of-band`) has a `.d2` source in `docs/slides/diagrams/src/`, status `source` in `docs/slides/diagrams/manifest.tsv`, and zero `legacy` status on those six rows.
  - Behavioral assertion: `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh` exits `0`, and checking `manifest.tsv` confirms all six names have `status=source` and matching `.d2` sources.
- **AC-2 (Per-diagram size, connector, and element budget):** Each of the six generated SVGs fits `<= 300` text characters, `<= 20` `<text>` elements, zero `foreignObject` elements, and straight or right-angle connectors only.
  - Behavioral assertion: a Python check over the six SVGs confirms `text_count <= 20`, `char_count <= 300`, zero `foreignObject` tags, and passes `source_svg_problem` logic (`tests/test-docs-audit.sh`).
- **AC-3 (Rendered-size gate and visual inspection of changed slides):** `bash support-files/audit-slides.sh` exits `0` with `svg-slides 30` (`29` + `web-vs-local`), `overflow 0`, `text-below-body 0`, `text-overlap 0`, `labels-below-floor 0`, `labels-out-of-frame 0`, `labels-overlapping 0`, `measure-errors 0`, and `legacy-exempt` strictly lower than baseline `32`, and rendered PNGs for the changed Batch 1 slides show no clipped labels, colliding text, or illegible sizing at `1920x1080`.
  - Behavioral assertion: `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh` exits `0` with `svg-slides 30`, `legacy-exempt < 32`, and zero defects; `render-slides-preview.sh` renders the Batch 1 slide PNGs for targeted visual check, with temporary preview artifacts removed before commit.
- **AC-4 (Shared guide parity and full repository checks):** `docs/workflow-guide.md:20` continues pointing to `slides/diagrams/blackbox-state.svg` with all four `ai/` directories intact in the diagram, all talking points from the two split slides remain visible on slides, and all protocol, test, and lint checks pass.
  - Behavioral assertion: `markdownlint-cli2`, `shellcheck -S warning tests/*.sh support-files/*.sh`, `bash support-files/validate-protocol.sh` (`8/8`), and `bash tests/run-all.sh` (`41/41`) exit `0`.

## Verification

- **Red-first check before implementation edits:** verify `manifest.tsv` currently marks the five Batch 1 diagrams `legacy` (while `audit-slides.sh` reports `svg-slides 29` and `legacy-exempt 32`, counting `below + out_frame + overlap` defect flags across legacy SVGs per `support-files/audit-slides.sh:246`).
- **Targeted build, audit, and visual check (low-token path):**
  - `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh`
  - Python char/text-element count check on the 6 SVGs (`<= 300` chars, `<= 20` `<text>` elements)
  - `bash support-files/build-slides-html.sh`
  - `bash support-files/audit-slides.sh` (must exit `0` with `svg-slides 30` and `0` defects)
  - `bash support-files/render-slides-preview.sh` and inspect only the 7 changed Batch 1 slide PNGs (`ai-nutshell`, `context-window`, `web-vs-local`, `memory-gap`, `blackbox-state`, `out-of-band`, `Why ai/ stays out of band, and not a vault`), then delete `ai/artifacts/slides-preview/`.
- **Repo suite & lint:**
  - `markdownlint-cli2 docs/simple-ai-workflow-slides.md docs/workflow-guide.md ai/knowledge/slide-deck-visual-system.md ai/issues/open/readable-slide-diagrams-batch-1-assistant-and-memory.md`
  - `bash support-files/validate-protocol.sh`
  - `bash tests/test-docs-audit.sh`
  - `bash tests/run-all.sh` (`41/41`)

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-10_00-34_review-01.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor; 1 optional suggestion on horizontal D2 box widths).

## Risks and Rollback

- **Risk 1 (D2 grid padding reduces display scale below `36.48` px floor):** D2 `v0.9.0` adds ~90 units horizontal padding around a grid container. Mitigation: keep box widths compact and `pad: 10`, set `style.font-size: 40` (or `42` if needed), and verify actual canvas px via `audit-slides.sh`.
- **Risk 2 (D2 connector bending if arrows are added later):** D2 card grids with zero connectors cannot fail straight-connector checks; if any layout uses arrows, verify orthogonal/straight paths via `audit-slides.sh` and `source_svg_problem`.
- **Rollback:** All implementation edits stay on `docs/readable-slide-diagrams-batch-1`; drop the branch before squash-merge if aborted.

## Close Sequence

- **Repository:** `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref:** `master`
- **Merge mode:** `direct` (squash-merge to `master`, delete branch, push `origin/master`)
- **Feature branch:** `docs/readable-slide-diagrams-batch-1`
- **Baseline chore commit before branching:** stage and commit `ai/daily-checkpoints/2026-12-09.md`, `ai/daily-checkpoints/2026-12-10.md`, `ai/state/context.md`, `ai/state/progress.md`, `ai/issues/open/readable-slide-diagrams-batch-1-assistant-and-memory.md`, and `ai/plans/readable-slide-diagrams-batch-1-assistant-and-memory.md` on `master` after verifying `git status` matches that baseline list.
- **Ticket:** move `ai/issues/open/readable-slide-diagrams-batch-1-assistant-and-memory.md` to `ai/issues/in-progress/` on branch open; at close, attach this plan under `## Implementation Plan`, move to `ai/issues/closed/readable-slide-diagrams-batch-1-assistant-and-memory.md`, and delete `ai/plans/readable-slide-diagrams-batch-1-assistant-and-memory.md`. Leave the epic `readable-slide-deck-type-scale-and-diagrams.md` open until Batch 6 lands.
- **Checkpoint:** run `PROCEDURE WRITE-CHECKPOINT` on the branch before the final branch commit.
- **Release:** none (docs-only diagram batch per `ai/knowledge/release-practices.md`; release ships with Batch 6).
- **Evidence required:** `build-slide-diagrams.sh` exit `0`, char/text check (`<= 300` / `<= 20`), `audit-slides.sh` exit `0` with `0` defects, visual inspection of the changed Batch 1 PNGs, `markdownlint-cli2` `0` issues, `validate-protocol.sh` `8/8`, `tests/run-all.sh` `41/41`, `APPROVED` implementation peer review report, clean terminal gate, and pushed `master`.
```
