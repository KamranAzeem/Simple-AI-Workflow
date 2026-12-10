Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 4 in D2 (skills, quality, and jobs) to pass the rendered-size gate

Description:

## Diagrams

- `knowledge-skills`
- `skills-layers`
- `quality-loop`
- `six-jobs`
- `straight-vs-zigzag`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.
- Note that `skills-layers` is shared with `docs/workflow-guide.md`; keep its meaning intact across both files.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 4 grilling recommendations (`six-jobs` 1 compact 3x2 slide, `knowledge-skills` fixing `User & Workflow` roots with `~/.ai/skills/` and keeping 1 shared diagram across slides 37 and 55, condensed `skills-layers`, `quality-loop`, and `straight-vs-zigzag` on 1 slide each). Plan review `ai/code-review-reports/2026-12-10_02-06_review-07.md` **APPROVED**. Implemented all five Batch 4 D2 sources (`knowledge-skills`, `skills-layers`, `quality-loop`, `six-jobs`, `straight-vs-zigzag`), updated `manifest.tsv`, rebuilt deck HTML, and passed `audit-slides.sh` (`93/0`, `legacy-exempt 7`), visual inspection of slides `37, 38, 39, 43, 44, 55`, `41/41` suite, `8/8` validator, and `ai/code-review-reports/2026-12-10_02-09_review-08.md` **APPROVED**. Plan attached below.

## Implementation Plan

```markdown
# Plan: Redraw slide diagrams batch 4 in D2 (skills, quality, and jobs)

## Goal

Replace the five Batch 4 legacy SVGs (`knowledge-skills`, `skills-layers`, `quality-loop`, `six-jobs`, `straight-vs-zigzag`) with D2 source-backed SVGs in `docs/slides/diagrams/src/` on `1` slide each (`>= 36.48` canvas px, `<= 300` chars, `<= 20` `<text>` elements, `<= 1472x756` viewBox, straight or right-angle connectors, zero `foreignObject` tags, zero speaker-note-only offloading), update `docs/slides/diagrams/manifest.tsv`, preserve `skills-layers` meaning in `docs/workflow-guide.md`, and rebuild `docs/slides/simple-ai-workflow-slides.html`.

## Evidence

- Ticket: `ai/issues/open/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md` (`Reported: 2026-12-09`, `P2`, `M`, `Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md`).
- Blocker verification: `ai/issues/closed/readable-slide-deck-foundation-type-scale-and-gate.md` is closed (`master` at `8b64a58`, `v7.21.0`). `gh issue list --state open --limit 10` shows `0` open GitHub issues. Zero open blockers remain.
- Legacy SVG inventory measured on disk (`docs/slides/diagrams/*.svg`):
  - `knowledge-skills.svg`: `viewBox='0 0 1600 900'`, `35` `<text>` elements, `825` chars, `0` curved paths, `0` `foreignObject`.
  - `skills-layers.svg`: `viewBox='0 0 1600 900'`, `16` `<text>` elements, `505` chars, `0` curved paths, `0` `foreignObject`.
  - `quality-loop.svg`: `viewBox='0 0 1600 900'`, `16` `<text>` elements, `396` chars, `2` curved paths, `0` `foreignObject`.
  - `six-jobs.svg`: `viewBox='0 0 1600 900'`, `34` `<text>` elements, `625` chars, `0` curved paths, `0` `foreignObject`.
  - `straight-vs-zigzag.svg`: `viewBox='0 0 1600 900'`, `15` `<text>` elements, `315` chars, `0` curved paths, `0` `foreignObject`.
- Slide and guide references verified:
  - `docs/simple-ai-workflow-slides.md` (`93` slides total): `knowledge-skills.svg` on slide `37` (`#/36`, line `386`) and slide `55` (`#/54`, line `568`); `skills-layers.svg` on slide `38` (`#/37`, line `394`); `quality-loop.svg` on slide `39` (`#/38`, line `402`); `six-jobs.svg` on slide `43` (`#/42`, line `447`); `straight-vs-zigzag.svg` on slide `44` (`#/43`, line `455`).
  - `docs/workflow-guide.md`: embeds `slides/diagrams/skills-layers.svg` at line `572` under `### Skills are not the workflow`.
- Downstream test constraint: `tests/test-team-knowledge.sh` (`174`, `191`) asserts literal `"team/knowledge/"` and forbids `team-knowledge/` or `lessons/` inside `docs/slides/diagrams/knowledge-skills.svg`.
- Prototype label budgets checked in Python: `knowledge-skills` (`11` lines, `219` chars), `skills-layers` (`7` lines, `203` chars), `quality-loop` (`13` lines, `268` chars), `six-jobs` (`13` lines, `278` chars), `straight-vs-zigzag` (`12` lines, `133` chars).
- Trunk `master` is at `cf7b722` with three uncommitted post-Batch-3 checkpoint files (`ai/daily-checkpoints/2026-12-10.md`, `ai/state/context.md`, `ai/state/progress.md`).

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, backed by user grilling (`2026-12-10`).

## Context

User grilling (`2026-12-10`) confirmed all Batch 4 design choices:

1. **`six-jobs` (1 slide):** Compact `3x2` D2 grid (`<= 280` chars) with the `6` job titles, key capabilities per box, and takeaway (`Daily loop is default; team layer is optional.`), keeping the whole lifecycle in one view.
2. **`knowledge-skills` (1 shared diagram across slides 37 and 55):** `3` columns (`PROJECT`, `USER & WORKFLOW`, `TEAM (OPTIONAL)`) fixing the legacy omission of `~/.ai/skills/` alongside `(clone)/ai/skills/` in column `2`, plus the precedence and JIT-index takeaway (`<= 240` chars), keeping reuse on both slides with no extra bullet slide.
3. **`skills-layers`, `quality-loop`, and `straight-vs-zigzag` (1 slide each):**
   - `skills-layers` (`~203` chars): `3` stacked layer bars (`Policies & procedures`, `Knowledge`, `Skills (on demand)`) plus the shared workflow-guide takeaway.
   - `quality-loop` (`~268` chars): `3x2` clockwise straight-arrow loop (`1. Acceptance criteria` -> `2. Test first` -> `3. Implement` -> `4. Peer review` -> `5. Ship` -> `6. Design docs` -> `1`) with box-edge arrowheads and takeaway.
   - `straight-vs-zigzag` (`~133` chars): side-by-side comparison of an `Ad-hoc (zigzag)` multi-turn chain (`Rework -> Re-brief -> Re-decide -> Repeat`) and the `Protocol (straight)` horizontal line (`load -> plan -> implement -> review -> checkpoint`), keeping `plan` short here (reserving `(with grilling / brainstorming)` for `Plan the issue` in Batch 5's `before-after`).

## Decisions (ADR)

- **ADR-1 (Single-slide condensation across all 5 Batch 4 diagrams):** Condense all five diagrams to `1` slide each within `<= 300` chars and `<= 20` `<text>` elements, keeping `docs/simple-ai-workflow-slides.md` at `93` slides and `30` SVG slots with zero speaker-note-only offloading.
- **ADR-2 (Fix missing `~/.ai/skills/` root in `knowledge-skills`):** Label column `2` `USER & WORKFLOW` and list `~/.ai/knowledge/`, `~/.ai/skills/`, and `(clone)/ai/skills/` so the diagram matches the four-root skill precedence rule (`project -> team -> user -> workflow`).
- **ADR-3 (Column-major `grid-columns: 3` ordering for D2 `v0.9.0` multi-row grids):** Declare `quality-loop` (`n1, n6, n2, n5, n3, n4`) and `six-jobs` (`setup, quality, daily, delivery, memory, maint`) column-major inside `grid-columns: 3` per `/home/kamran/.ai/knowledge/d2-fixed-size-grid-diagrams.md` so rows and clockwise arrows align without crossing.
- **ADR-4 (Docs-only change without release):** Per `ai/knowledge/release-practices.md`, Batch 4 changes only D2 sources, SVGs, `manifest.tsv`, and rebuilt deck HTML, so it squash-merges to `master` with no tag or release.

## Deltas

- `docs/slides/diagrams/src/knowledge-skills.d2` -> `docs/slides/diagrams/knowledge-skills.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Three cards (`PROJECT`: `ai/knowledge/`, `ai/skills/`; `USER & WORKFLOW`: `~/.ai/knowledge/`, `~/.ai/skills/`, `(clone)/ai/skills/`; `TEAM (OPTIONAL)`: `team/knowledge/`, `team/skills/`) plus bottom takeaway `Precedence: project -> team -> user -> workflow. Indexed at boot; read on demand.`.
- `docs/slides/diagrams/src/skills-layers.d2` -> `docs/slides/diagrams/skills-layers.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Three stacked horizontal bars (`1. Policies & procedures`: `Always-on rules & workflows`; `2. Knowledge`: `Durable project & user memory`; `3. Skills (on demand)`: `Narrow task packages; one task only`) plus bottom takeaway `Use skills inside the workflow, never instead of it.`, preserving meaning for both slide `38` and `docs/workflow-guide.md:572`.
- `docs/slides/diagrams/src/quality-loop.d2` -> `docs/slides/diagrams/quality-loop.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - `3x2` clockwise straight-arrow loop (`1. Acceptance criteria` -> `2. Test first` -> `3. Implement` -> `4. Peer review` -> `5. Ship` -> `6. Design docs` -> `1`) with box-edge connectors (`M`/`L` segments only) and bottom takeaway `Tests prove behavior; review proves change; design docs prove intent.`.
- `docs/slides/diagrams/src/six-jobs.d2` -> `docs/slides/diagrams/six-jobs.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - `3x2` D2 card grid (`1. Setup`, `2. Daily loop`, `3. Memory`, `4. Quality`, `5. Delivery`, `6. Maintenance`) plus bottom takeaway `Daily loop is default; team layer is optional.`.
- `docs/slides/diagrams/src/straight-vs-zigzag.d2` -> `docs/slides/diagrams/straight-vs-zigzag.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Two containers comparing `Ad-hoc (zigzag)` (`Rework -> Re-brief -> Re-decide -> Repeat` staggered across two rows with straight angled `M`/`L` connectors) and `Protocol (straight)` (`load -> plan -> implement -> review -> checkpoint` in one straight horizontal row), plus bottom takeaway `Fewer wrong turns, not faster typing.`.
- `docs/slides/diagrams/manifest.tsv`:
  - Update `knowledge-skills`, `skills-layers`, `quality-loop`, `six-jobs`, and `straight-vs-zigzag` from `legacy|...` to `source|<name>.d2|`.
- `docs/slides/simple-ai-workflow-slides.html`:
  - Rebuild HTML via `bash support-files/build-slides-html.sh`.

## Acceptance Criteria

- **AC-1 (Manifest status `source` and D2 compilation):** Every Batch 4 diagram (`knowledge-skills`, `skills-layers`, `quality-loop`, `six-jobs`, `straight-vs-zigzag`) has a `.d2` source in `docs/slides/diagrams/src/`, status `source` in `docs/slides/diagrams/manifest.tsv`, and zero `legacy` status on those five rows.
  - Behavioral assertion: `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh` exits `0`, and inspecting `docs/slides/diagrams/manifest.tsv` shows all five names have `status=source` and matching `.d2` sources.
- **AC-2 (Per-diagram size, connector, and element budget):** Each of the five generated SVGs fits `<= 300` text characters, `<= 20` `<text>` elements, zero `foreignObject` elements, and straight or right-angle connectors only (zero `C`/`Q`/`A` path segments).
  - Behavioral assertion: a Python XML/regex check over all five Batch 4 SVGs verifies `text_count <= 20`, `char_count <= 300`, `foreignObject == 0`, and `curved_paths == 0`, and `bash tests/test-docs-audit.sh` passes.
- **AC-3 (Rendered-size gate and targeted visual inspection):** `bash support-files/audit-slides.sh` exits `0` with `svg-slides 30`, `overflow 0`, `text-below-body 0`, `text-overlap 0`, `labels-below-floor 0`, `labels-out-of-frame 0`, `labels-overlapping 0`, `measure-errors 0`, and `legacy-exempt < 15`, and headless Chrome PNGs for slides `37, 38, 39, 43, 44, 55` (`#/36, #/37, #/38, #/42, #/43, #/54`) show readable, unclipped, non-overlapping labels.
  - Behavioral assertion: `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh` exits `0` with zero defects and `legacy-exempt < 15`; targeted Chrome PNG screenshots of those 6 slides are visually inspected and deleted (`rm -rf ai/artifacts/slides-preview/`) before commit.
- **AC-4 (Shared guide and test alignment plus full repository checks):** `docs/workflow-guide.md:572` still renders `skills-layers.svg` cleanly with its layer-order meaning preserved, `knowledge-skills.svg` keeps literal `team/knowledge/` without legacy path strings (`tests/test-team-knowledge.sh`), and all repo checks pass.
  - Behavioral assertion: `markdownlint-cli2`, `shellcheck -S warning tests/*.sh support-files/*.sh`, `bash support-files/validate-protocol.sh` (`8/8`), `bash tests/test-team-knowledge.sh`, and `bash tests/run-all.sh` (`41/41`) exit `0`.

## Verification

- **Red-first baseline check before implementation edits:** verify `manifest.tsv` marks all five Batch 4 rows `legacy` and `bash support-files/audit-slides.sh` reports `legacy-exempt 15`.
- **Targeted build, SVG metrics, audit, and low-token PNG check:**
  - `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh`
  - Python check on the 5 Batch 4 SVGs (`<= 300` chars, `<= 20` `<text>`, `0` `foreignObject`, `0` curved `<path>` segments)
  - `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh`
  - Render only the 6 changed slide hashes (`#/36`, `#/37`, `#/38`, `#/42`, `#/43`, `#/54`) to `ai/artifacts/slides-preview/` via headless Chrome, inspect with `view`, then remove `ai/artifacts/slides-preview/`
- **Repo suite & lint:**
  - `markdownlint-cli2 ai/issues/in-progress/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md ai/plans/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md ai/daily-checkpoints/2026-12-10.md ai/state/context.md ai/state/progress.md`
  - `shellcheck -S warning tests/*.sh support-files/*.sh`
  - `bash support-files/validate-protocol.sh`
  - `bash tests/test-docs-audit.sh`
  - `bash tests/run-all.sh`

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-10_02-06_review-07.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor).
- Implementation (`ai/code-review-reports/2026-12-10_02-09_review-08.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor).

## Risks and Rollback

- **Risk 1 (Curved connector routing or tall viewBox in `straight-vs-zigzag` or `quality-loop`):** D2 `dagre` can introduce Bezier `C` path segments on diagonal zigzag steps or loop wraps. Mitigation: verify zero `C`/`Q`/`A` commands via Python and `tests/test-docs-audit.sh`; switch layout options (such as straight row/column grid alignment or `elk` orthogonal routing) if `dagre` emits curves or shrinks scale below `36.48` px.
- **Risk 2 (Card overflow or label overlap in `six-jobs` or `knowledge-skills`):** Multi-line body text inside `grid-columns: 3` containers can exceed `1472x756` or overlap borders. Mitigation: verify `<= 1472x756` dimensions, `audit-slides.sh` `0` defects, and inspect the 6 targeted slide PNGs.
- **Rollback:** All implementation edits stay on `docs/readable-slide-diagrams-batch-4`; drop the branch before squash-merge if aborted.

## Close Sequence

- **Repository:** `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref:** `master`
- **Merge mode:** `direct` (squash-merge to `master`, delete branch, push `origin/master`)
- **Feature branch:** `docs/readable-slide-diagrams-batch-4`
- **Baseline chore commit before branching:** stage and commit `ai/daily-checkpoints/2026-12-10.md`, `ai/state/context.md`, `ai/state/progress.md`, `ai/issues/open/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md`, and `ai/plans/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md` on `master` after verifying `git status` matches that exact baseline path list.
- **Ticket:** move `ai/issues/open/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md` to `ai/issues/in-progress/` on branch open; at close, attach this plan under `## Implementation Plan`, replace active plan reference with `Plan attached below.`, move to `ai/issues/closed/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md`, and delete `ai/plans/readable-slide-diagrams-batch-4-skills-quality-and-jobs.md`. Leave the epic `readable-slide-deck-type-scale-and-diagrams.md` open until Batch 6 lands.
- **Checkpoint:** run `PROCEDURE WRITE-CHECKPOINT` on the branch before the final branch commit.
- **Release:** none (docs-only diagram batch per `ai/knowledge/release-practices.md`; release ships with Batch 6).
- **Evidence required:** `build-slide-diagrams.sh` exit `0`, Python SVG budget check (`<= 300` chars, `<= 20` `<text>`, `0` `foreignObject`, `0` curves), `audit-slides.sh` exit `0` with `0` defects and `legacy-exempt < 15`, visual inspection of slides `37, 38, 39, 43, 44, 55`, `markdownlint-cli2` `0` issues, `shellcheck` `0` warnings, `validate-protocol.sh` `8/8`, `tests/run-all.sh` `41/41`, `APPROVED` implementation peer review report, clean terminal gate, and pushed `master`.
```
