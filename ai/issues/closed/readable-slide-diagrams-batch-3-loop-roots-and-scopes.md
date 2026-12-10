Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 3 in D2 (loop, roots, and scopes) to pass the rendered-size gate

Description:

## Diagrams

- `architect-solution`
- `daily-loop`
- `three-roots`
- `two-scopes`
- `compliance`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 3 grilling choices (`three-roots` top-level folders on 1 slide, `daily-loop` straight/right-angle flow with `Plan the issue (with grilling / brainstorming)`, condensed `architect-solution`, `two-scopes`, and `compliance`, plus `(with grilling / brainstorming)` text updates in slides and guide) and planned. Plan review `ai/code-review-reports/2026-12-10_01-19_review-05.md` **APPROVED**. Implemented all five D2 sources, updated manifest and `(with grilling / brainstorming)` deck/guide text (`legacy-exempt 15`, `audit-slides.sh` `0` defects, visual check passed, `41/41` suite, `8/8` validator, `review-06` **APPROVED**). Plan attached below.

## Implementation Plan

```markdown
# Plan: Redraw slide diagrams batch 3 in D2 (loop, roots, and scopes)

## Goal

Replace the five Batch 3 legacy SVGs (`architect-solution`, `daily-loop`, `three-roots`, `two-scopes`, `compliance`) with D2 source-backed SVGs in `docs/slides/diagrams/src/` on `1` slide each (`>= 36.48` canvas px, `<= 300` chars, `<= 20` `<text>` elements, `<= 1472x756` viewBox, straight/right-angle connectors, zero `foreignObject` tags, zero speaker-note-only offloading), and add `(with grilling / brainstorming)` beside `Plan the issue` / `"plan the issue"` in `daily-loop`, `docs/simple-ai-workflow-slides.md`, and `docs/workflow-guide.md`.

## Evidence

- Ticket: `ai/issues/open/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md` (`Reported: 2026-12-09`, `P2`, `M`, `Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md`).
- Blocker verification: `ai/issues/closed/readable-slide-deck-foundation-type-scale-and-gate.md` is closed (`master` at `8b64a58`, `v7.21.0`). Zero open blockers remain.
- Legacy SVG inventory measured on disk (`docs/slides/diagrams/*.svg`):
  - `architect-solution.svg`: `viewBox="0 0 1600 900"`, `30` `<text>` elements, `629` chars.
  - `daily-loop.svg`: `viewBox="0 0 1600 900"`, `17` `<text>` elements, `206` chars, curved `<path>` connectors, step 2 reads `Plan the issue`.
  - `three-roots.svg`: `viewBox="0 0 1600 900"`, `45` `<text>` elements, `846` chars.
  - `two-scopes.svg`: `viewBox="0 0 1600 900"`, `30` `<text>` elements, `683` chars, curved `<path>` connectors.
  - `compliance.svg`: `viewBox="0 0 1600 900"`, `26` `<text>` elements, `683` chars.
- Slide & guide references verified (`docs/simple-ai-workflow-slides.md:315,323,362,370,378`; `Plan the issue` text at `264,464,642,651,1027`; `docs/workflow-guide.md:639,665,692`).
- Prototype label budgets validated in Python (`<= 250` chars, `6`–`7` lines across all five designs).
- Clean trunk baseline verified on `master` at `7e1a0ad`.

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, backed by user grilling (`2026-12-10`).

## Context

User grilling (`2026-12-10`) settled all Batch 3 choices:

1. **`three-roots` (1 slide):** Top-level folders only for `User (~/.ai/)`, `Workflow clone (Simple-AI-Workflow/)`, and `Project root (my-webapp/)`, avoiding repeating `ai/` subfolders already shown in `project-brain`.
2. **`daily-loop` (1 slide):** Straight/right-angle 5-step D2 flow with step 2 reading `2. Plan the issue (with grilling / brainstorming)`.
3. **`architect-solution` & `two-scopes` (1 slide each):** Condensed D2 slides (`<= 270` chars each), keeping `customer-joe/` + 4 core rules and both dials feeding `load context` via straight/orthogonal connectors.
4. **`compliance` (1 slide):** Condensed D2 slide (`<= 280` chars) keeping the 6 standards + `dora` validation guard and the 5 control areas + `"Not a certification"`.
5. **`(with grilling / brainstorming)` text updates:** Add `(with grilling / brainstorming)` beside `Plan the issue` / `"plan the issue"` in `docs/simple-ai-workflow-slides.md` and `docs/workflow-guide.md` while keeping quoted trigger syntax intact.

## Decisions (ADR)

- **ADR-1 (Single-slide condensation across all 5 Batch 3 diagrams):** Keep all 5 diagrams at `1` slide each (`<= 250` chars, `<= 12` `<text>` elements, `svg-slides` stays `30`).
- **ADR-2 (Straight/right-angle 5-step flow for `daily-loop` and `two-scopes`):** Use D2 straight/right-angle connectors so `audit-slides.sh` and `source_svg_problem` pass curved-connector checks.
- **ADR-3 (Preserve literal trigger strings in prose):** Place `(with grilling / brainstorming)` outside quoted `"plan the issue ..."` command examples so `tests/test-docs-audit.sh` and users still see the exact trigger phrase.
- **ADR-4 (Docs-only change without release):** Per `ai/knowledge/release-practices.md`, Batch 3 changes only D2 sources, SVGs, `manifest.tsv`, `docs/simple-ai-workflow-slides.md`, `docs/slides/simple-ai-workflow-slides.html`, and `docs/workflow-guide.md`, so it squash-merges to `master` with no tag or release.

## Deltas

- `docs/slides/diagrams/src/architect-solution.d2` -> `docs/slides/diagrams/architect-solution.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Two cards: `CUSTOMER ROOT: customer-joe/` (`AGENTS.md`, `ai-customization.md`, `ai/ (state, knowledge, plans, diary)`, `web-api/, infrastructure/, static-website/`) and `WHY ONE ROOT` (`One brain across repos`, `One shared customer memory`, `Each repo keeps its .git + code`, `Scoped to opened directory`), plus takeaway `Start with one project; add customer root for multi-repo work.`
- `docs/slides/diagrams/src/daily-loop.d2` -> `docs/slides/diagrams/daily-loop.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Orthogonal 5-step D2 flow (`1. Load context` -> `2. Plan the issue (with grilling / brainstorming)` -> `3. Implement` -> `4. Review` -> `5. Checkpoint`) with takeaway `Same fixed shape every session.`
- `docs/slides/diagrams/src/three-roots.d2` -> `docs/slides/diagrams/three-roots.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Three cards (`USER (~/.ai/)`: `settings/, knowledge/, skills/, backups/`; `WORKFLOW CLONE`: `AGENTS.md, ai/policies/, procedures/, skills/, docs/`; `PROJECT ROOT`: `AGENTS.md, ai-customization.md, ai/, design-docs/, src/`), plus takeaway `Load context reads all three.`
- `docs/slides/diagrams/src/two-scopes.d2` -> `docs/slides/diagrams/two-scopes.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - `User settings (~/.ai/settings/user-settings.md)` + `ai-customization.md (this project)` connected with straight/orthogonal arrows into `load context` -> `Active policies + index -> Behavior`.
- `docs/slides/diagrams/src/compliance.d2` -> `docs/slides/diagrams/compliance.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Two cards: `## Required Compliance` (`SOC 2, ISO-27001, GDPR, HIPAA, PCI-DSS, CCPA`, `No files to scan`, `dora rejected (not compliance)`) and `What AI applies` (`Data, auth, logging, encryption, evidence`, `Not a certification; evidence ready`), plus takeaway `Change list, reload context, controls follow.`
- `docs/slides/diagrams/manifest.tsv`:
  - Update `architect-solution`, `daily-loop`, `three-roots`, `two-scopes`, and `compliance` rows from `legacy` to `source|<name>.d2|`.
- `docs/simple-ai-workflow-slides.md` (`264, 464, 642, 651, 1027`), `docs/workflow-guide.md` (`639, 665, 692`), and `docs/slides/simple-ai-workflow-slides.html`:
  - Add `(with grilling / brainstorming)` beside `Plan the issue` / `"plan the issue"`, and rebuild HTML via `bash support-files/build-slides-html.sh`.

## Acceptance Criteria

- **AC-1 (Manifest status `source` and D2 compilation):** Every Batch 3 diagram (`architect-solution`, `daily-loop`, `three-roots`, `two-scopes`, `compliance`) has a `.d2` source in `docs/slides/diagrams/src/`, status `source` in `docs/slides/diagrams/manifest.tsv`, and zero `legacy` status on those five rows.
  - Behavioral assertion: `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh` exits `0`, and checking `manifest.tsv` confirms all five names have `status=source` and matching `.d2` sources.
- **AC-2 (Per-diagram size, connector, and element budget):** Each of the five generated SVGs fits `<= 300` text characters, `<= 20` `<text>` elements, zero `foreignObject` elements, and straight or right-angle connectors only.
  - Behavioral assertion: a Python check over the five SVGs confirms `text_count <= 20`, `char_count <= 300`, zero `foreignObject` tags, and passes `source_svg_problem` checks (`tests/test-docs-audit.sh`).
- **AC-3 (Rendered-size gate and visual inspection of changed slides):** `bash support-files/audit-slides.sh` exits `0` with `svg-slides 30`, `overflow 0`, `text-below-body 0`, `text-overlap 0`, `labels-below-floor 0`, `labels-out-of-frame 0`, `labels-overlapping 0`, `measure-errors 0`, and `legacy-exempt < 21`, and rendered PNGs for the 5 Batch 3 diagram slides plus updated text slides show no clipped labels, colliding text, or overflow at `1920x1080`.
  - Behavioral assertion: `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh` exits `0` with `svg-slides 30`, `legacy-exempt < 21`, and zero defects; `render-slides-preview.sh` renders the PNGs for targeted visual inspection, with `ai/artifacts/slides-preview/` deleted before commit.
- **AC-4 (`(with grilling / brainstorming)` updates and full repository checks):** `Plan the issue (with grilling / brainstorming)` appears in `daily-loop.svg` and beside `Plan the issue` / `"plan the issue"` in `docs/simple-ai-workflow-slides.md` and `docs/workflow-guide.md`, and all protocol, test, and lint checks pass.
  - Behavioral assertion: `markdownlint-cli2`, `shellcheck -S warning tests/*.sh support-files/*.sh`, `bash support-files/validate-protocol.sh` (`8/8`), and `bash tests/run-all.sh` (`41/41`) exit `0`.

## Verification

- **Red-first check before implementation edits:** verify `manifest.tsv` currently marks the five Batch 3 diagrams `legacy` (`legacy-exempt 21` in `audit-slides.sh`).
- **Targeted build, audit, and visual check (low-token path):**
  - `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh`
  - Python char/text-element count check on the 5 SVGs (`<= 300` chars, `<= 20` `<text>` elements, `0` `foreignObject`)
  - `bash support-files/build-slides-html.sh`
  - `bash support-files/audit-slides.sh` (must exit `0` with `svg-slides 30`, `0` defects, `legacy-exempt < 21`)
  - Inspect PNGs for the 5 changed diagram slides plus the 4 updated text slides (`slide-26`, `slide-43`, `slide-59`, `slide-60`, `slide-90` / matching slides), then delete `ai/artifacts/slides-preview/`.
- **Repo suite & lint:**
  - `markdownlint-cli2 docs/simple-ai-workflow-slides.md docs/workflow-guide.md ai/issues/in-progress/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md ai/plans/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md`
  - `shellcheck -S warning tests/*.sh support-files/*.sh`
  - `bash support-files/validate-protocol.sh`
  - `bash tests/test-docs-audit.sh`
  - `bash tests/run-all.sh` (`41/41`)

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-10_01-19_review-05.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor).

## Risks and Rollback

- **Risk 1 (Curved D2 connector routing on loop/fan-in edges):** D2's default `dagre` engine can draw curved Bezier `<path d="... C ...">` connectors on multi-step loops (`daily-loop`) or converging arrows (`two-scopes`). Mitigation: use straight grid/orthogonal connectors (`grid-columns` straight edges or `--layout=elk`) and confirm zero `C`/`Q`/`A` commands via `audit-slides.sh` and `source_svg_problem`.
- **Risk 2 (Added `(with grilling / brainstorming)` text causes slide overflow at `2.4rem`):** Check `audit-slides.sh` `overflow 0` and visually inspect the updated text slides (`264, 464, 642, 651, 1027`).
- **Rollback:** All edits stay on `docs/readable-slide-diagrams-batch-3`; drop the branch before squash-merge if aborted.

## Close Sequence

- **Repository:** `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref:** `master`
- **Merge mode:** `direct` (squash-merge to `master`, delete branch, push `origin/master`)
- **Feature branch:** `docs/readable-slide-diagrams-batch-3`
- **Baseline chore commit before branching:** stage and commit `ai/issues/open/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md` and `ai/plans/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md` on `master` after verifying `git status` matches that exact baseline path list.
- **Ticket:** move `ai/issues/open/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md` to `ai/issues/in-progress/` on branch open; at close, attach this plan under `## Implementation Plan`, replace active plan reference with `Plan attached below.`, move to `ai/issues/closed/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md`, and delete `ai/plans/readable-slide-diagrams-batch-3-loop-roots-and-scopes.md`. Leave the epic `readable-slide-deck-type-scale-and-diagrams.md` open until Batch 6 lands.
- **Checkpoint:** run `PROCEDURE WRITE-CHECKPOINT` on the branch before the final branch commit.
- **Release:** none (docs-only diagram batch per `ai/knowledge/release-practices.md`; release ships with Batch 6).
- **Evidence required:** `build-slide-diagrams.sh` exit `0`, char/text check (`<= 300` / `<= 20`), `audit-slides.sh` exit `0` with `0` defects, visual inspection of changed PNGs, `markdownlint-cli2` `0` issues, `validate-protocol.sh` `8/8`, `tests/run-all.sh` `41/41`, `APPROVED` implementation peer review report, clean terminal gate, and pushed `master`.
```
