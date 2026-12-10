Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 5 in D2 (routing, safety, and team) to pass the rendered-size gate

Description:

## Diagrams

- `moe-routing`
- `git-safety`
- `before-after`
- `team-gate`
- `team-publish`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 5 grilling choices (all 5 diagrams on 1 slide each within `<= 300` chars; `before-after` updated with `Plan the issue (with grilling / brainstorming)` and 1 trimmed `BEFORE` line). Plan review `ai/code-review-reports/2026-12-10_02-22_review-09.md` **APPROVED**. Implemented all five Batch 5 D2 sources (`moe-routing`, `git-safety`, `before-after`, `team-gate`, `team-publish`), updated `manifest.tsv`, rebuilt deck HTML, and passed `audit-slides.sh` (`93/0`, `legacy-exempt 2`), visual inspection of slides `48, 50, 52, 54, 56`, `41/41` suite, `8/8` validator, and `ai/code-review-reports/2026-12-10_02-32_review-10.md` **APPROVED**. Plan attached below.

## Implementation Plan

```markdown
# Plan: Redraw slide diagrams batch 5 in D2 (routing, safety, and team)

## Goal

Replace the five Batch 5 legacy SVGs (`moe-routing`, `git-safety`, `before-after`, `team-gate`, `team-publish`) with D2 source-backed SVGs in `docs/slides/diagrams/src/` on `1` slide each (`>= 36.48` canvas px, `<= 300` chars, `<= 20` `<text>` elements, `<= 1472x756` viewBox, straight or right-angle connectors, zero `foreignObject` tags, zero speaker-note-only offloading), include `Plan the issue (with grilling / brainstorming)` in `before-after`, update `docs/slides/diagrams/manifest.tsv`, and rebuild `docs/slides/simple-ai-workflow-slides.html`.

## Evidence

- Ticket: `ai/issues/open/readable-slide-diagrams-batch-5-routing-safety-and-team.md` (`Reported: 2026-12-09`, `P2`, `M`, `Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md`).
- Blocker verification: `ai/issues/closed/readable-slide-deck-foundation-type-scale-and-gate.md` is closed (`master` at `8b64a58`, `v7.21.0`). Zero open GitHub issues remain.
- Legacy SVG inventory measured on disk (`docs/slides/diagrams/*.svg`):
  - `moe-routing.svg`: `viewBox='0 0 1600 900'`, `29` `<text>` elements, `660` chars, `0` curved paths, `0` `foreignObject`.
  - `git-safety.svg`: `viewBox='0 0 1600 900'`, `32` `<text>` elements, `525` chars, `0` curved paths, `0` `foreignObject`.
  - `before-after.svg`: `viewBox='0 0 1600 900'`, `19` `<text>` elements, `337` chars, `0` curved paths, `0` `foreignObject`; step `2` reads `Plan the issue`.
  - `team-gate.svg`: `viewBox='0 0 1600 900'`, `19` `<text>` elements, `371` chars, `0` curved paths, `0` `foreignObject`.
  - `team-publish.svg`: `viewBox='0 0 1600 900'`, `24` `<text>` elements, `656` chars, `0` curved paths, `0` `foreignObject`.
- Slide references verified in `docs/simple-ai-workflow-slides.md` (`93` slides total):
  - `moe-routing.svg` on slide `48` (`#/47`, line `504`)
  - `git-safety.svg` on slide `50` (`#/49`, line `520`)
  - `before-after.svg` on slide `52` (`#/51`, line `539`)
  - `team-gate.svg` on slide `54` (`#/53`, line `560`)
  - `team-publish.svg` on slide `56` (`#/55`, line `576`)
- Prototype label budgets checked in Python: `moe-routing` (`11` lines, `239` chars), `git-safety` (`13` lines, `250` chars), `before-after` (`13` lines, `270` chars), `team-gate` (`10` lines, `207` chars), `team-publish` (`13` lines, `237` chars).
- Trunk `master` is at `a30a96e` with three uncommitted post-Batch-4 checkpoint files (`ai/daily-checkpoints/2026-12-10.md`, `ai/state/context.md`, `ai/state/progress.md`) and `audit-slides.sh` reporting `93` slides, `0` defects, and `legacy-exempt 7`.

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, backed by user grilling (`2026-12-10`).

## Context

User grilling (`2026-12-10`) confirmed both Batch 5 choices:

1. **All `5` diagrams on `1` slide each (`<= 300` chars):** Keep `moe-routing`, `git-safety`, `before-after`, `team-gate`, and `team-publish` on `1` slide each (`~207` to `270` chars), condensing `moe-routing` (`660` -> `239` chars) and `team-publish` (`656` -> `237` chars) while preserving their core concepts.
2. **`before-after` `(with grilling / brainstorming)` update:** Update step `2` in `AFTER: Fixed loop` to `Plan the issue (with grilling / brainstorming)` per the user's earlier deck-wide request, and trim one redundant line in `BEFORE: Ad-hoc` so the diagram stays at `~270` chars.

## Decisions (ADR)

- **ADR-1 (Single-slide condensation across all 5 Batch 5 diagrams):** Condense all five diagrams to `1` slide each within `<= 300` chars and `<= 20` `<text>` elements, keeping `docs/simple-ai-workflow-slides.md` at `93` slides and `30` SVG slots with zero speaker-note-only offloading.
- **ADR-2 (Add `(with grilling / brainstorming)` inside `before-after`):** Include `Plan the issue (with grilling / brainstorming)` in `docs/slides/diagrams/src/before-after.d2` while trimming `BEFORE` lines to stay within `<= 300` chars.
- **ADR-3 (Docs-only change without release):** Per `ai/knowledge/release-practices.md`, Batch 5 changes only D2 sources, SVGs, `manifest.tsv`, and rebuilt deck HTML, so it squash-merges to `master` with no tag or release.

## Deltas

- `docs/slides/diagrams/src/moe-routing.d2` -> `docs/slides/diagrams/moe-routing.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Two side-by-side cards (`MODEL: MoE`: `token router -> 2 of 6`, `Cloud, Code (active)`, `Medicine, Finance, Law`, `Saves compute/token`; `PROTOCOL: ROUTED`: `expertise / trigger`, `common + state (on)`, `knowledge/skills index`, `cloud active; others off`) plus bottom takeaway `Sparse activation is not sparse context.`.
- `docs/slides/diagrams/src/git-safety.d2` -> `docs/slides/diagrams/git-safety.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Four connected horizontal steps (`1. Branch` -> `2. Commit` -> `3. Review` -> `4. Squash merge`) plus bottom takeaway `No placeholder commits. Merge, tag, release, and push need explicit approval.`.
- `docs/slides/diagrams/src/before-after.d2` -> `docs/slides/diagrams/before-after.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - `BEFORE: Ad-hoc` (`What did we decide?`, `Where is the plan?`, `Did we review this?`, `No state or record.`) connected by `same task` arrow to `AFTER: Fixed loop` (`Load context`, `Plan the issue (with grilling / brainstorming)`, `Implement, review`, `Checkpoint`, `State. Plan. Review.`), plus bottom takeaway `The difference is the shape, not the model.`.
- `docs/slides/diagrams/src/team-gate.d2` -> `docs/slides/diagrams/team-gate.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - `SOLO (COMPLETE)` (`One project, one peer`, `One memory; no team store`, `You can stop here`) -> `GATE` -> `TEAM (OPTIONAL)` (`Shared lessons & skills`, `One reviewer merges`, `Add when needed`) plus bottom takeaway `Team layer is additive; daily loop never changes.`.
- `docs/slides/diagrams/src/team-publish.d2` -> `docs/slides/diagrams/team-publish.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Four connected steps (`1. Lesson or skill`: `Secrets scrubbed;`, `hash/title deduped` -> `2. Branch`: `Lesson written;`, `skill copied` -> `3. Pull request`: `AI opens PR;`, `never merges` -> `4. One reviewer`: `Trust boundary;`, `repo access = privacy`) plus bottom takeaway `One contribution, one reviewer, one shared memory.`.
- `docs/slides/diagrams/manifest.tsv`:
  - Update `moe-routing`, `git-safety`, `before-after`, `team-gate`, and `team-publish` from `legacy|...` to `source|<name>.d2|`.
- `docs/slides/simple-ai-workflow-slides.html`:
  - Rebuild HTML via `bash support-files/build-slides-html.sh`.

## Acceptance Criteria

- **AC-1 (Manifest status `source` and D2 compilation):** Every Batch 5 diagram (`moe-routing`, `git-safety`, `before-after`, `team-gate`, `team-publish`) has a `.d2` source in `docs/slides/diagrams/src/`, status `source` in `docs/slides/diagrams/manifest.tsv`, and zero `legacy` status on those five rows.
  - Behavioral assertion: `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh` exits `0`, and inspecting `docs/slides/diagrams/manifest.tsv` shows all five names have `status=source` and matching `.d2` sources.
- **AC-2 (Per-diagram size, connector, element budget, and grilling label):** Each of the five generated SVGs fits `<= 300` text characters, `<= 20` `<text>` elements, zero `foreignObject` elements, and straight or right-angle connectors only (zero `C`/`Q`/`A` path segments), and `docs/slides/diagrams/before-after.svg` contains `Plan the issue (with grilling / brainstorming)`.
  - Behavioral assertion: a Python XML/regex check over all five Batch 5 SVGs verifies `text_count <= 20`, `char_count <= 300`, `foreignObject == 0`, `curved_paths == 0`, and whitespace-normalized `<text>` content in `before-after.svg` contains `Plan the issue (with grilling / brainstorming)`, and `bash tests/test-docs-audit.sh` passes.
- **AC-3 (Rendered-size gate and targeted visual inspection):** `bash support-files/audit-slides.sh` exits `0` with `svg-slides 30`, `overflow 0`, `text-below-body 0`, `text-overlap 0`, `labels-below-floor 0`, `labels-out-of-frame 0`, `labels-overlapping 0`, `measure-errors 0`, and `legacy-exempt < 7`, and headless Chrome PNGs for slides `48, 50, 52, 54, 56` (`#/47, #/49, #/51, #/53, #/55`) show readable, unclipped, non-overlapping labels.
  - Behavioral assertion: `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh` exits `0` with zero defects and `legacy-exempt < 7`; targeted Chrome PNG screenshots of those 5 slides are visually inspected and deleted (`rm -rf ai/artifacts/slides-preview/`) before commit.
- **AC-4 (Full repository lint, validator, and test suite):** All markdown lint, shellcheck, protocol validation, and automated tests pass.
  - Behavioral assertion: `markdownlint-cli2`, `shellcheck -S warning tests/*.sh support-files/*.sh`, `bash support-files/validate-protocol.sh` (`8/8`), and `bash tests/run-all.sh` (`41/41`) exit `0`.

## Verification

- **Red-first baseline check before implementation edits:** verify `manifest.tsv` marks all five Batch 5 rows `legacy` and `bash support-files/audit-slides.sh` reports `legacy-exempt 7`.
- **Targeted build, SVG metrics, audit, and low-token PNG check:**
  - `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh`
  - Python check on the 5 Batch 5 SVGs (`<= 300` chars, `<= 20` `<text>`, `0` `foreignObject`, `0` curved `<path>` segments, and whitespace-normalized `Plan the issue (with grilling / brainstorming)` in `before-after.svg`)
  - `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh`
  - Render only the 5 changed slide hashes (`#/47`, `#/49`, `#/51`, `#/53`, `#/55`) to `ai/artifacts/slides-preview/` via headless Chrome, inspect with `view`, then remove `ai/artifacts/slides-preview/`
- **Repo suite & lint:**
  - `markdownlint-cli2 ai/issues/in-progress/readable-slide-diagrams-batch-5-routing-safety-and-team.md ai/plans/readable-slide-diagrams-batch-5-routing-safety-and-team.md ai/daily-checkpoints/2026-12-10.md ai/state/context.md ai/state/progress.md`
  - `shellcheck -S warning tests/*.sh support-files/*.sh`
  - `bash support-files/validate-protocol.sh`
  - `bash tests/test-docs-audit.sh`
  - `bash tests/run-all.sh`

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-10_02-22_review-09.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor).
- Implementation (`ai/code-review-reports/2026-12-10_02-32_review-10.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor).

## Risks and Rollback

- **Risk 1 (Wide 4-step rows or edge-label overlap in `git-safety`, `team-publish`, or `before-after`):** Four cards in a row (`git-safety`, `team-publish`) or an arrow label (`same task` in `before-after`) can exceed `1472` px width or overlap neighboring borders at `font-size: 38`–`40`. Mitigation: keep card widths around `310`–`330` px with `horizontal-gap: 28`–`36` (or `2x2` grid if a 4-column row shrinks below `36.48` px), verify `audit-slides.sh` `0` defects, and inspect the 5 slide PNGs.
- **Risk 2 (Card text overflow on `Plan the issue (with grilling / brainstorming)` in `before-after`):** A long single line inside a card widens the card and shrinks the diagram scale. Mitigation: wrap `Plan the issue\n(with grilling / brainstorming)` across two lines inside the `AFTER` card and verify rendered PNG alignment.
- **Rollback:** All implementation edits stay on `docs/readable-slide-diagrams-batch-5`; drop the branch before squash-merge if aborted.

## Close Sequence

- **Repository:** `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref:** `master`
- **Merge mode:** `direct` (squash-merge to `master`, delete branch, push `origin/master`)
- **Feature branch:** `docs/readable-slide-diagrams-batch-5`
- **Baseline chore commit before branching:** stage and commit `ai/daily-checkpoints/2026-12-10.md`, `ai/state/context.md`, `ai/state/progress.md`, `ai/issues/open/readable-slide-diagrams-batch-5-routing-safety-and-team.md`, and `ai/plans/readable-slide-diagrams-batch-5-routing-safety-and-team.md` on `master` after verifying `git status` matches that exact baseline path list.
- **Ticket:** move `ai/issues/open/readable-slide-diagrams-batch-5-routing-safety-and-team.md` to `ai/issues/in-progress/` on branch open; at close, attach this plan under `## Implementation Plan`, replace active plan reference with `Plan attached below.`, move to `ai/issues/closed/readable-slide-diagrams-batch-5-routing-safety-and-team.md`, and delete `ai/plans/readable-slide-diagrams-batch-5-routing-safety-and-team.md`. Leave the epic `readable-slide-deck-type-scale-and-diagrams.md` open until Batch 6 lands.
- **Checkpoint:** run `PROCEDURE WRITE-CHECKPOINT` on the branch before the final branch commit.
- **Release:** none (docs-only diagram batch per `ai/knowledge/release-practices.md`; release ships with Batch 6).
- **Evidence required:** `build-slide-diagrams.sh` exit `0`, Python SVG budget check (`<= 300` chars, `<= 20` `<text>`, `0` `foreignObject`, `0` curves, and `Plan the issue (with grilling / brainstorming)` in `before-after.svg`), `audit-slides.sh` exit `0` with `0` defects and `legacy-exempt < 7`, visual inspection of slides `48, 50, 52, 54, 56`, `markdownlint-cli2` `0` issues, `shellcheck` `0` warnings, `validate-protocol.sh` `8/8`, `tests/run-all.sh` `41/41`, `APPROVED` implementation peer review report, clean terminal gate, and pushed `master`.
```
