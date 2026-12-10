Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md, readable-slide-diagrams-batch-1-assistant-and-memory.md, readable-slide-diagrams-batch-2-brain-ladder-and-roles.md, readable-slide-diagrams-batch-3-loop-roots-and-scopes.md, readable-slide-diagrams-batch-4-skills-quality-and-jobs.md, readable-slide-diagrams-batch-5-routing-safety-and-team.md
Summary: Redraw slide diagrams batch 6 in D2 (assistants and first loop), move the road-trip list, and enforce the strict gate

Description:

## Diagrams

- `road-trip`
- `first-loop`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.
- Put the road-trip list into the `road-trip` diagram or its speaker note so the slide uses the standard `diagram-slide` size.
- Remove the `legacy` status from `docs/slides/diagrams/manifest.tsv` and remove the legacy exemption from `support-files/audit-slides.sh` and `ai/policies/ai-policy-presentation.md`.

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- The manifest has no legacy row.
- `bash support-files/audit-slides.sh` fails on a legacy row.
- The road-trip slide has no list and uses the diagram-slide size.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 6 grilling choices (`road-trip` list moved inside `road-trip.d2` on 1 `.diagram-slide`, `first-loop.d2` on 1 slide, strict source-only gate across `audit-slides.sh`, `build-slide-diagrams.sh`, `manifest.tsv`, `ai-policy-presentation.md` + ADR, `slide-deck-visual-system.md`, and `tests/test-docs-audit.sh`, plus `v7.21.1` PATCH release closing both Batch 6 and the epic). Plan review `ai/code-review-reports/2026-12-10_02-46_review-11.md` **APPROVED**. Implemented `road-trip.d2` and `first-loop.d2`, removed `legacy` exemptions and legacy-exempt tests, added protocol ADR, drafted and obtained user approval for `v7.21.1` announcement and README banner, and passed `audit-slides.sh` (`93/0`, `0` legacy), visual inspection of slides `57` and `58`, `validate-policy-authoring.sh`, `markdownlint-cli2` `0`, `shellcheck` `0`, `validate-protocol.sh` `8/8`, `tests/run-all.sh` `41/41`, and `ai/code-review-reports/2026-12-10_02-54_review-12.md` **APPROVED**. Plan attached below.

## Implementation Plan

```markdown
# Plan: Redraw slide diagrams batch 6 in D2 (assistants and first loop), move the road-trip list, enforce the strict gate, close the epic, and ship v7.21.1

## Goal

Replace the final two legacy SVGs (`road-trip`, `first-loop`) with D2 source-backed SVGs in `docs/slides/diagrams/src/` on `1` slide each (`>= 36.48` canvas px, `<= 300` chars, `<= 20` `<text>` elements, `<= 1472x756` viewBox, straight or right-angle connectors, zero `foreignObject` tags), move the bullet list on slide `57` into `road-trip.d2` so slide `57` uses `.diagram-slide` sizing (`756` px), remove the `legacy` exemption from `docs/slides/diagrams/manifest.tsv`, `support-files/audit-slides.sh`, `support-files/build-slide-diagrams.sh`, `ai/policies/ai-policy-presentation.md`, `ai/knowledge/slide-deck-visual-system.md`, and `tests/test-docs-audit.sh`, add the ADR entry to `design-docs/protocol-decisions.md`, close both Batch 6 and the readability epic `readable-slide-deck-type-scale-and-diagrams.md`, and release `v7.21.1` (`PATCH`).

## Evidence

- Ticket: `ai/issues/open/readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md` (`Reported: 2026-12-09`, `P2`, `M`).
- Blocker verification: all six `Blocked by` prerequisites live in `ai/issues/closed/` (`readable-slide-deck-foundation-type-scale-and-gate.md`, `readable-slide-diagrams-batch-1-assistant-and-memory.md`, `readable-slide-diagrams-batch-2-brain-ladder-and-roles.md`, `readable-slide-diagrams-batch-3-loop-roots-and-scopes.md`, `readable-slide-diagrams-batch-4-skills-quality-and-jobs.md`, `readable-slide-diagrams-batch-5-routing-safety-and-team.md`). Zero open blockers remain.
- Legacy SVG inventory measured on disk (`docs/slides/diagrams/*.svg`):
  - `road-trip.svg`: `viewBox='0 0 1600 900'`, `13` `<text>` elements, `239` chars, `2` curved paths, `0` `foreignObject`.
  - `first-loop.svg`: `viewBox='0 0 1600 900'`, `30` `<text>` elements, `532` chars, `0` curved paths, `0` `foreignObject`.
- Slide references verified in `docs/simple-ai-workflow-slides.md` (`93` slides total):
  - `road-trip.svg` on slide `57` (`#/56`), preceded by a `4`-bullet list (`Turn by turn`, `Handoffs`, `Some parallelism`, `The condition`).
  - `first-loop.svg` on slide `58` (`#/57`).
- Legacy gate locations verified across the repository:
  - `docs/slides/diagrams/manifest.tsv`: `2` remaining `legacy` rows (`road-trip`, `first-loop`), `27` `source` rows.
  - `support-files/audit-slides.sh` (`179, 208, 246, 253`): allows `status == 'legacy'`, exempts legacy labels from floor/frame/overlap checks, and prints `legacy-exempt`.
  - `support-files/build-slide-diagrams.sh` (`57-64`): permits `status == 'legacy'`.
  - `ai/policies/ai-policy-presentation.md` (`64, 68`): documents the temporary legacy exemption and `legacy` manifest status.
  - `tests/test-docs-audit.sh` (`385-387, 547-550`): accepts `legacy` in the manifest loop and tests `legacy label below floor is exempt` (`exit 0`).
  - `ai/knowledge/slide-deck-visual-system.md`: notes temporary legacy exemption until Batch 6 lands.
  - `tests/test-readme-shape.sh:52`: pins `docs/announcements/v7.21.0.md` in `README.md` (`present "$README" "docs/announcements/v7.21.0.md"`), so the `v7.21.1` banner update requires updating that assertion in lockstep.
- Prototype label budgets checked in Python: `road-trip` (`10` lines, `210` chars), `first-loop` (`16` lines, `273` chars).
- Trunk `master` is at `a2674d3` with three uncommitted post-Batch-5 checkpoint files (`ai/daily-checkpoints/2026-12-10.md`, `ai/state/context.md`, `ai/state/progress.md`) and `audit-slides.sh` reporting `93` slides, `0` defects, and `legacy-exempt 2`.

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, backed by user grilling (`2026-12-10`).

## Context

User grilling (`2026-12-10`) settled all Batch 6 choices:

1. **`road-trip` and `first-loop` (`1` slide each, `<= 300` chars):** Move the `4` bullet points on slide `57` directly into `road-trip.d2` (`~210` chars: `1. Turn by turn`, `2. Parallel handoffs`, `ai/state/` files, and takeaway) so slide `57` has no list and gets full `756`-px `.diagram-slide` height while keeping every point visible on the slide (no speaker notes). Condense `first-loop.d2` (`5` steps plus no-installs takeaway, `~273` chars) onto `1` slide (`58`).
2. **Strict source-only gate cleanup:** Remove the `legacy` exemption across `support-files/audit-slides.sh`, `support-files/build-slide-diagrams.sh`, `docs/slides/diagrams/manifest.tsv`, `ai/policies/ai-policy-presentation.md` (with ADR in `design-docs/protocol-decisions.md`), `ai/knowledge/slide-deck-visual-system.md`, and `tests/test-docs-audit.sh`.
3. **Epic closure and release (`v7.21.1` `PATCH`):** Close both Batch 6 (`readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md`) and the readability epic (`readable-slide-deck-type-scale-and-diagrams.md`), draft `docs/announcements/v7.21.1.md`, `README.md` banner, and GitHub Release body in a temp file for user approval before finalizing, tag `v7.21.1`, and publish the GitHub Release.

## Decisions (ADR)

- **ADR-1 (Include road-trip list content inside `road-trip.d2`):** Remove the bullet list from slide `57` in `docs/simple-ai-workflow-slides.md` and express turn-by-turn continuation, independent parallel handoffs, and `ai/state/` inside `road-trip.d2` (`<= 300` chars) so slide `57` becomes a standard `.diagram-slide` with zero speaker-note reliance.
- **ADR-2 (Enforce strict source-only diagrams across gate, build, policy, and tests):** Remove the temporary `legacy` exemption in `support-files/audit-slides.sh`, `support-files/build-slide-diagrams.sh`, `ai/policies/ai-policy-presentation.md`, `ai/knowledge/slide-deck-visual-system.md`, and `tests/test-docs-audit.sh`, failing with `measure-errors` on any `legacy` manifest entry while keeping `slides-html.template.html` reporting `'legacy'` so the Python judge prints a clear `status=legacy` error.
- **ADR-3 (Protocol ADR entry for removing legacy exemption in `ai-policy-presentation.md`):** Per `ai-policy-meta.md` and `ai-policy-design-docs.md`, add a dated decision entry and `ADR-INDEX` line in `design-docs/protocol-decisions.md` documenting strict source-only enforcement.
- **ADR-4 (`v7.21.1` `PATCH` release closing Batch 6 and the epic):** Per user grilling (`2026-12-10`) and `ai/knowledge/release-practices.md`, draft the `v7.21.1` announcement, `README.md` banner, and release notes for user approval, keep release docs on the branch, close both Batch 6 and `readable-slide-deck-type-scale-and-diagrams.md`, tag `v7.21.1` after squash-merge, and publish the GitHub Release.

## Deltas

- `docs/slides/diagrams/src/road-trip.d2` -> `docs/slides/diagrams/road-trip.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Three connected cards/boxes (`1. Turn by turn`: `Assistant A -> checkpoint ->\nAssistant B continues`; `2. Parallel handoffs`: `Main track + independent\nhandoff track`; `ai/state/`: `context, next-steps,\nprogress`) plus bottom takeaway `One stops; the next reads state and continues.`.
- `docs/slides/diagrams/src/first-loop.d2` -> `docs/slides/diagrams/first-loop.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Five connected horizontal steps (`1. Clone`: `Central\nworkflow repo` -> `2. Create ~/.ai`: `settings, knowledge,\nskills, backups` -> `3. Copy two`: `AGENTS.md +\nai-customization.md` -> `4. Set keys`: `Workflow + User\ndirectory paths` -> `5. Bootstrap`: `"bootstrap" then\n"load context"`) plus bottom takeaway `No install scripts, admin, pip, or npm. State builds on boot.`.
- `docs/simple-ai-workflow-slides.md` and `docs/slides/simple-ai-workflow-slides.html`:
  - Remove the `4`-bullet list above `![The road trip](slides/diagrams/road-trip.svg)` on slide `57` and rebuild HTML via `bash support-files/build-slides-html.sh`.
- `docs/slides/diagrams/manifest.tsv`:
  - Update `road-trip` and `first-loop` from `legacy|...` to `source|<name>.d2|`, leaving `29` `source` rows and `0` `legacy` rows.
- `support-files/audit-slides.sh` and `support-files/build-slide-diagrams.sh`:
  - Remove `legacy_exempt` and the `legacy` exemption branch in `audit-slides.sh` (`st != 'source'` triggers `measure_errors += 1` and exit `1`). Reject `status == 'legacy'` in `build-slide-diagrams.sh` as well.
- `ai/policies/ai-policy-presentation.md` and `design-docs/protocol-decisions.md`:
  - Remove the temporary `legacy` exemption and `legacy` manifest option from `ai/policies/ai-policy-presentation.md` (`## Diagram Pipeline`), and append the new ADR entry and `ADR-INDEX` line to `design-docs/protocol-decisions.md`.
- `ai/knowledge/slide-deck-visual-system.md`:
  - Update legacy-exemption statements and `## Verify` output format (`no legacy-exempt` counter) to match strict source-only enforcement.
- `tests/test-docs-audit.sh`:
  - Update `# 10` (`gate judge: legacy status exits 1`) to assert exit `1` and `measure-errors 1;` on `status == 'legacy'`, and update the manifest loop (`385-387`) to fail on any `legacy` row.
- `docs/announcements/v7.21.1.md`, `README.md`, and `tests/test-readme-shape.sh`:
  - Draft `v7.21.1` announcement, `README.md` banner, and release notes in a temp file, obtain explicit user edits/approval, then commit `docs/announcements/v7.21.1.md`, updated `README.md`, and `tests/test-readme-shape.sh:52` (`docs/announcements/v7.21.1.md`) on the branch.

## Acceptance Criteria

- **AC-1 (Manifest status `source`, zero `legacy` rows, and D2 compilation):** All `29` rows in `docs/slides/diagrams/manifest.tsv` carry status `source` with `.d2` sources in `docs/slides/diagrams/src/`, and `road-trip` and `first-loop` compile cleanly.
  - Behavioral assertion: `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh` exits `0`, and checking `docs/slides/diagrams/manifest.tsv` finds `0` `legacy` rows and `29` `source` rows.
- **AC-2 (Per-diagram size, connector, element budget, and `road-trip` slide shape):** Both `road-trip.svg` and `first-loop.svg` fit `<= 300` text characters, `<= 20` `<text>` elements, zero `foreignObject` elements, and straight or right-angle connectors only (`0` `C`/`Q`/`A` commands), and slide `57` (`## Multiple assistants, turn by turn`) has no bullet list so it uses `.diagram-slide` sizing (`756` px).
  - Behavioral assertion: a Python XML/regex check over `road-trip.svg` and `first-loop.svg` confirms `text_count <= 20`, `char_count <= 300`, `foreignObject == 0`, and `curved_paths == 0`; `audit-slides.sh` reports `755 <= h <= 756.5` for `road-trip.svg` and `first-loop.svg`.
- **AC-3 (Strict gate fails on `legacy` and passes clean on live deck):** `bash support-files/audit-slides.sh` exits `0` with `svg-slides 30`, `overflow 0`, `text-below-body 0`, `text-overlap 0`, `labels-below-floor 0`, `labels-out-of-frame 0`, `labels-overlapping 0`, `measure-errors 0` (with no `legacy-exempt` exemption), exits `1` when given a `legacy` row in `tests/test-docs-audit.sh`, and headless Chrome PNGs for slides `57` (`#/56`) and `58` (`#/57`) show readable, unclipped, non-overlapping labels.
  - Behavioral assertion: `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh` exits `0` with zero defects; `bash tests/test-docs-audit.sh` passes the strict `legacy status exits 1` judge check and manifest `0`-legacy check; targeted Chrome PNGs for slides `57` and `58` are inspected and `ai/artifacts/slides-preview/` is deleted before commit.
- **AC-4 (Policy authoring, ADR sync, full repository checks, epic close, and `v7.21.1` release):** `ai/policies/ai-policy-presentation.md` passes policy-authoring validation with matching ADR in `design-docs/protocol-decisions.md`, all repo checks pass, both Batch 6 and the readability epic close cleanly, and `v7.21.1` is tagged and published after user approval of the draft announcement.
  - Behavioral assertion: `markdownlint-cli2`, `shellcheck -S warning tests/*.sh support-files/*.sh`, `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-presentation.md`, `bash support-files/validate-protocol.sh` (`8/8`), and `bash tests/run-all.sh` (`41/41`) exit `0`; `git tag -l v7.21.1` and `gh release view v7.21.1` verify the published release.

## Verification

- **Red-first baseline check before implementation edits:** verify `manifest.tsv` marks `road-trip` and `first-loop` as `legacy` and `bash support-files/audit-slides.sh` reports `legacy-exempt 2`.
- **Targeted build, SVG metrics, strict audit, and low-token PNG check:**
  - `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh`
  - Python check on `road-trip.svg` and `first-loop.svg` (`<= 300` chars, `<= 20` `<text>`, `0` `foreignObject`, `0` curved `<path>` segments)
  - `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh`
  - Render only slides `57` and `58` (`#/56` and `#/57`) to `ai/artifacts/slides-preview/` via headless Chrome, inspect with `view`, then remove `ai/artifacts/slides-preview/`
- **Policy, ADR, lint, and full suite:**
  - `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-presentation.md`
  - `markdownlint-cli2` across all modified markdown files (`README.md`, `docs/announcements/v7.21.1.md`, `docs/simple-ai-workflow-slides.md`, `ai/policies/ai-policy-presentation.md`, `ai/knowledge/slide-deck-visual-system.md`, `design-docs/protocol-decisions.md`, tickets, plan, state files)
  - `shellcheck -S warning tests/*.sh support-files/*.sh`
  - `bash support-files/validate-protocol.sh`
  - `bash tests/test-docs-audit.sh`
  - `bash tests/run-all.sh`

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-10_02-46_review-11.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor).
- Implementation (`ai/code-review-reports/2026-12-10_02-54_review-12.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor).

## Risks and Rollback

- **Risk 1 (Wide 5-step horizontal layout in `first-loop.d2` shrinks below `36.48` px):** Five boxes in a single horizontal row (`grid-columns: 5`) can exceed `1472` px width and scale labels below `36.48` px. Mitigation: use a compact `3x2` grid (`5` step cards + `No install scripts` highlight card, or `265`-px 5-col cards) if needed and verify `audit-slides.sh` passes `labels-below-floor 0` and visually inspect `slide-58.png`.
- **Risk 2 (Strict gate breaks existing offline fixture cases in `tests/test-docs-audit.sh`):** Line `918` in `defective.md` tests `leg.svg` (`display:none` ancestor) expecting an `image-load` `measureError`. Mitigation: verify `tests/test-docs-audit.sh` passes all `51`+ offline cases after updating `# 10` (`legacy status exits 1`) and the manifest loop.
- **Rollback:** All implementation edits stay on `docs/readable-slide-diagrams-batch-6`; drop the branch before squash-merge if aborted.

## Close Sequence

- **Repository:** `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref:** `master`
- **Merge mode:** `direct` (squash-merge to `master`, delete branch, push `origin/master`)
- **Feature branch:** `docs/readable-slide-diagrams-batch-6`
- **Baseline chore commit before branching:** stage and commit `ai/daily-checkpoints/2026-12-10.md`, `ai/state/context.md`, `ai/state/progress.md`, `ai/issues/open/readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md`, and `ai/plans/readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md` on `master` after verifying `git status` matches that exact baseline path list.
- **Tickets:** move `ai/issues/open/readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md` to `ai/issues/in-progress/` on branch open; at close, attach this plan under `## Implementation Plan`, replace active plan reference with `Plan attached below.`, move Batch 6 to `ai/issues/closed/readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md`, close the epic `readable-slide-deck-type-scale-and-diagrams.md` by moving it to `ai/issues/closed/readable-slide-deck-type-scale-and-diagrams.md` with a dated completion note, and delete `ai/plans/readable-slide-diagrams-batch-6-assistants-first-loop-and-strict-gate.md`.
- **Checkpoint:** run `PROCEDURE WRITE-CHECKPOINT` on the branch before the final branch commit.
- **Release:** `v7.21.1` (`PATCH`). Draft `docs/announcements/v7.21.1.md`, `README.md` banner, and release notes in a temp file and obtain user approval before committing them on the branch; after squash-merge and pushing `master`, create annotated tag `v7.21.1`, push the tag, and publish the GitHub Release `v7.21.1`.
- **Evidence required:** `build-slide-diagrams.sh` exit `0`, Python SVG check (`<= 300` chars, `<= 20` `<text>`, `0` `foreignObject`, `0` curves), `audit-slides.sh` exit `0` with `0` defects and `0` `legacy` rows, visual inspection of slides `57` and `58`, `validate-policy-authoring.sh` `0` errors, `markdownlint-cli2` `0` issues, `shellcheck` `0` warnings, `validate-protocol.sh` `8/8`, `tests/run-all.sh` `41/41`, `APPROVED` implementation peer review report, clean terminal gate, pushed `master`, `v7.21.1` tag and GitHub Release live, and post-merge `audit-slides.sh`, `validate-protocol.sh`, and `test-docs-audit.sh` passing.
```
