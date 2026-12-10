Reported: 2026-12-09
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md
Summary: Redraw slide diagrams batch 2 in D2 (brain, ladder, and roles) to pass the rendered-size gate

Description:

## Diagrams

- `project-brain`
- `is-isnot`
- `ai-ladder`
- `root-files`
- `architect-peer`

## Scope

- Redraw each diagram above from a D2 source in `docs/slides/diagrams/src/` with a `1472x756` viewBox, labels at or above `36.48` canvas px, and straight or right-angle connectors.
- Keep each diagram within `300 characters` and `20 text elements` carrying one idea; move extra detail into the slide speaker note or the workflow guide, and split a two-idea diagram into two slides when needed.
- Keep the six levels in `ai-ladder` (level 2 marked for the workflow; levels 3 to 5 unlabelled).

## Acceptance criteria

- `bash support-files/audit-slides.sh` exits 0 with zero defects.
- Every diagram in this ticket has manifest status source.
- Every diagram uses straight or right-angle connectors and fits within `300 characters` and `20 text elements`.
- `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-10: Confirmed Batch 2 scope in Q&A (5 single-slide redraws, fix stale `shared/knowledge/` to `ai/knowledge/`, include `Plans the issue with human - using grilling/brainstorming` in `architect-peer`) and planned. Plan review `ai/code-review-reports/2026-12-10_00-59_review-03.md` **APPROVED**. Implemented all five D2 sources, updated manifest (`legacy-exempt 21`, `audit-slides.sh` `0` defects, visual check passed, `41/41` suite, `8/8` validator, `review-04` **APPROVED**). Plan attached below.

## Implementation Plan

```markdown
# Plan: Redraw slide diagrams batch 2 in D2 (brain, ladder, and roles)

## Goal

Replace the five Batch 2 legacy SVGs (`project-brain`, `is-isnot`, `ai-ladder`, `root-files`, `architect-peer`) with D2 source-backed SVGs in `docs/slides/diagrams/src/` keeping all spoken points visible on `1` slide each (`>= 36.48` canvas px, `<= 300` chars, `<= 20` `<text>` elements, `<= 1472x756` viewBox, straight/right-angle connectors, zero `foreignObject` tags), fixing `shared/knowledge/` to `ai/knowledge/` in `project-brain`, and adding `Plans the issue with human - using grilling/brainstorming` to `architect-peer`.

## Evidence

- Ticket: `ai/issues/open/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md` (`Reported: 2026-12-09`, `P2`, `M`, `Blocked by: readable-slide-deck-foundation-type-scale-and-gate.md`).
- Blocker verification: `ai/issues/closed/readable-slide-deck-foundation-type-scale-and-gate.md` is closed (`master` at `8b64a58`, `v7.21.0`). Zero open blockers remain.
- Legacy SVG inventory measured on disk (`docs/slides/diagrams/*.svg`):
  - `project-brain.svg`: `viewBox="0 0 1600 900"`, `37` `<text>` elements, `687` chars (carries stale `shared/knowledge/` path).
  - `is-isnot.svg`: `viewBox="0 0 1600 900"`, `21` `<text>` elements, `622` chars.
  - `ai-ladder.svg`: `viewBox="0 0 1600 900"`, `25` `<text>` elements, `510` chars.
  - `root-files.svg`: `viewBox="0 0 1600 900"`, `23` `<text>` elements, `679` chars.
  - `architect-peer.svg`: `viewBox="0 0 1600 900"`, `20` `<text>` elements, `436` chars.
- Reference locations verified: `docs/simple-ai-workflow-slides.md:223-295` (one reference per diagram); zero references in `docs/workflow-guide.md`, `README.md`, or `tests/`.
- Prototype label budgets verified in Python: `project-brain` (`233` chars), `is-isnot` (`245` chars), `ai-ladder` (`184` chars), `root-files` (`225` chars), `architect-peer` (`230` chars).
- Trunk baseline verified clean (`git status --short` empty, `master` at `4d4c7d2`).

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, backed by user Q&A (`2026-12-10`).

## Context

User Q&A (`2026-12-10`) settled all Batch 2 scope choices:

1. **`project-brain` (1 slide):** Five job cards naming the current `ai/` directories (`state/`, `daily-checkpoints/`, `ai/knowledge/`, `issues/, plans/, reports/`, `notes/, artifacts/, pending/`, `secrets/` local) plus `"Index first; open files only on demand."`, replacing the stale `shared/knowledge/` path.
2. **`ai-ladder` (1 slide):** Concise one-line labels for Levels `0`–`5`, marking Level `2` (`Editor chat: context, memory, tools, 100% of work`) for `THE WORKFLOW` and leaving Levels `3`–`5` unlabelled.
3. **`is-isnot` and `root-files` (1 slide each):** Shorter comparison cards keeping all key points under `300` chars without adding extra slides.
4. **`architect-peer` (1 slide):** Includes `Plans the issue with human - using grilling/brainstorming` on the AI peer card while keeping the whole diagram under `300` chars.
5. **No speaker-note-only offloading & low-token review:** Keep every spoken point on the visible slide and visually inspect only the 5 changed slide PNGs per `ai-policy-presentation.md`.

## Decisions (ADR)

- **ADR-1 (Single-slide condensation across all 5 Batch 2 diagrams):** Condense each diagram to `<= 250` chars and `<= 12` `<text>` elements in D2 grid layout so no new slides are added and `svg-slides` stays `30`.
- **ADR-2 (Fix stale `shared/knowledge/` path in `project-brain`):** Use `ai/knowledge/` to match `v7.7.0` and `ai-policy-knowledge.md`.
- **ADR-3 (D2 grid pattern & scale):** Use `style.font-size: 40` (or `38`–`40` with compact padding so width `<= 1472` and height `<= 756`), plain quoted `\n` labels (zero `|md` `foreignObject`), teal/slate palette (`#0090C1`, `#007AA3`, `#2B3A42`, `#E6F5FA`, `#7A8A94`, `#FFFFFF`), and straight/right-angle connectors only.
- **ADR-4 (Docs-only change without release):** Per `ai/knowledge/release-practices.md`, Batch 2 changes only D2 sources, generated SVGs, `manifest.tsv`, and rebuilt HTML, so it squash-merges to `master` with no tag or release.

## Deltas

- `docs/slides/diagrams/src/project-brain.d2` -> `docs/slides/diagrams/project-brain.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Five job cards (`STATE`, `DIARY`, `KNOWLEDGE`, `WORK`, `INBOX`) showing `state/ (context, next-steps, progress)`, `daily-checkpoints/`, `ai/knowledge/`, `issues/, plans/, reports/`, `notes/, artifacts/, pending/`, `secrets/ local (not a vault)`, plus `near: bottom-center` takeaway `Index first; open files only on demand.`
- `docs/slides/diagrams/src/is-isnot.d2` -> `docs/slides/diagrams/is-isnot.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Two cards: `IT IS` (`A protocol: plain files, fixed order`, `One peer: human stays in charge`, `Local & portable across assistants`) and `IT IS NOT` (`A model, provider, or AI swarm`, `A team platform or secrets vault`, `Replacement for CI, tests, or review`), plus takeaway `Human in the loop; no lock-in.`
- `docs/slides/diagrams/src/ai-ladder.d2` -> `docs/slides/diagrams/ai-ladder.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Six stacked rows (`0  Not using AI`, `1  Browser chat (copy/paste)`, `2  Editor chat: context, memory, tools [WORKFLOW]`, `3  Multiple assistants`, `4  MCPs`, `5  Agentic / swarm mode`) with Level `2` highlighted in teal (`#E6F5FA` / `#0090C1`) and Levels `3`–`5` unlabelled, plus takeaway `Level 2: 100% of work; state in project.`
- `docs/slides/diagrams/src/root-files.d2` -> `docs/slides/diagrams/root-files.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Two cards: `AGENTS.md (pointer)` (`Thin, read-only (~150 lines)`, `Points to Workflow AI Directory`, `No policy dump, no state`) and `ai-customization.md (dial)` (`Expertise, traits, compliance`, `Design docs, merge, ~/.ai/`, `Local, git-ignored`), plus takeaway `Load context reads both.`
- `docs/slides/diagrams/src/architect-peer.d2` -> `docs/slides/diagrams/architect-peer.svg` (`<= 300` chars, `<= 20` `<text>` elements):
  - Two cards connected by a straight bidirectional connector (`pair programming`): `You, the architect` (`Set vision & decisions`, `Define done & approve plan`, `Merge the work`) and `The AI peer` (`Loads context`, `Plans the issue with human - using grilling/brainstorming`, `Implements, reviews, checkpoints`), plus takeaway `Pair programming; not an agent swarm.`
- `docs/slides/diagrams/manifest.tsv`:
  - Update `project-brain`, `is-isnot`, `ai-ladder`, `root-files`, and `architect-peer` rows from `legacy` to `source|<name>.d2|`.
- `docs/slides/simple-ai-workflow-slides.html`:
  - Rebuild from `docs/simple-ai-workflow-slides.md` via `bash support-files/build-slides-html.sh`.

## Acceptance Criteria

- **AC-1 (Manifest status `source` and D2 compilation):** Every Batch 2 diagram (`project-brain`, `is-isnot`, `ai-ladder`, `root-files`, `architect-peer`) has a `.d2` source in `docs/slides/diagrams/src/`, status `source` in `docs/slides/diagrams/manifest.tsv`, and zero `legacy` status on those five rows.
  - Behavioral assertion: `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh` exits `0`, and checking `manifest.tsv` confirms all five names have `status=source` and matching `.d2` sources.
- **AC-2 (Per-diagram size, connector, and element budget):** Each of the five generated SVGs fits `<= 300` text characters, `<= 20` `<text>` elements, zero `foreignObject` elements, and straight or right-angle connectors only.
  - Behavioral assertion: a Python check over the five SVGs confirms `text_count <= 20`, `char_count <= 300`, zero `foreignObject` tags, and passes `source_svg_problem` checks (`tests/test-docs-audit.sh`).
- **AC-3 (Rendered-size gate and visual inspection of changed slides):** `bash support-files/audit-slides.sh` exits `0` with `svg-slides 30`, `overflow 0`, `text-below-body 0`, `text-overlap 0`, `labels-below-floor 0`, `labels-out-of-frame 0`, `labels-overlapping 0`, `measure-errors 0`, and `legacy-exempt` strictly lower than baseline `26`, and rendered PNGs for the 5 Batch 2 slides show no clipped labels, colliding text, or illegible sizing at `1920x1080`.
  - Behavioral assertion: `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh` exits `0` with `svg-slides 30`, `legacy-exempt < 26`, and zero defects; `render-slides-preview.sh` renders the 5 Batch 2 PNGs for targeted visual inspection, with `ai/artifacts/slides-preview/` deleted before commit.
- **AC-4 (Content fidelity and full repository checks):** `project-brain.svg` uses `ai/knowledge/` (no `shared/knowledge/`), `ai-ladder.svg` keeps all 6 levels with Level `2` marked and `3`–`5` unlabelled, `architect-peer.svg` includes `Plans the issue with human - using grilling/brainstorming`, and all protocol, test, and lint checks pass.
  - Behavioral assertion: `markdownlint-cli2`, `shellcheck -S warning tests/*.sh support-files/*.sh`, `bash support-files/validate-protocol.sh` (`8/8`), and `bash tests/run-all.sh` (`41/41`) exit `0`.

## Verification

- **Red-first check before implementation edits:** verify `manifest.tsv` currently marks the five Batch 2 diagrams `legacy` (`legacy-exempt 26` in `audit-slides.sh`).
- **Targeted build, audit, and visual check (low-token path):**
  - `D2_BIN=~/.local/bin/d2 bash support-files/build-slide-diagrams.sh`
  - Python char/text-element count check on the 5 SVGs (`<= 300` chars, `<= 20` `<text>` elements, `0` `foreignObject`)
  - `bash support-files/build-slides-html.sh`
  - `bash support-files/audit-slides.sh` (must exit `0` with `svg-slides 30`, `0` defects, `legacy-exempt < 26`)
  - `bash support-files/render-slides-preview.sh` and inspect only the 5 changed Batch 2 slide PNGs (`project-brain`, `is-isnot`, `ai-ladder`, `root-files`, `architect-peer`), then delete `ai/artifacts/slides-preview/`.
- **Repo suite & lint:**
  - `markdownlint-cli2 ai/issues/in-progress/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md ai/plans/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md` (and `closed/` ticket at close)
  - `shellcheck -S warning tests/*.sh support-files/*.sh`
  - `bash support-files/validate-protocol.sh`
  - `bash tests/test-docs-audit.sh`
  - `bash tests/run-all.sh` (`41/41`)

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-10_00-59_review-03.md`): **APPROVED** (0 Critical, 0 Major, 0 Minor).

## Risks and Rollback

- **Risk 1 (D2 grid padding or long label widens container and lowers display scale below `36.48` px):** Wrap `"Plans the issue with human -\nusing grilling/brainstorming"` across two lines inside a `600`-wide card, keep `pad: 10`, and verify rendered scale via `audit-slides.sh`.
- **Risk 2 (Bidirectional arrow bending in `architect-peer`):** Keep `You, the architect` and `The AI peer` in one `grid-columns: 2` row with `w1 <-> w2` straight horizontal connector (same pattern as `compaction.d2`), verified by `audit-slides.sh` and `source_svg_problem`.
- **Rollback:** All edits stay on `docs/readable-slide-diagrams-batch-2`; drop the branch before squash-merge if aborted.

## Close Sequence

- **Repository:** `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref:** `master`
- **Merge mode:** `direct` (squash-merge to `master`, delete branch, push `origin/master`)
- **Feature branch:** `docs/readable-slide-diagrams-batch-2`
- **Baseline chore commit before branching:** stage and commit `ai/issues/open/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md` and `ai/plans/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md` on `master` after verifying `git status` matches that exact baseline path list.
- **Ticket:** move `ai/issues/open/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md` to `ai/issues/in-progress/` on branch open; at close, attach this plan under `## Implementation Plan`, replace active plan reference with `Plan attached below.`, move to `ai/issues/closed/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md`, and delete `ai/plans/readable-slide-diagrams-batch-2-brain-ladder-and-roles.md`. Leave the epic `readable-slide-deck-type-scale-and-diagrams.md` open until Batch 6 lands.
- **Checkpoint:** run `PROCEDURE WRITE-CHECKPOINT` on the branch before the final branch commit.
- **Release:** none (docs-only diagram batch per `ai/knowledge/release-practices.md`; release ships with Batch 6).
- **Evidence required:** `build-slide-diagrams.sh` exit `0`, char/text check (`<= 300` / `<= 20`), `audit-slides.sh` exit `0` with `0` defects, visual inspection of the 5 Batch 2 PNGs, `markdownlint-cli2` `0` issues, `validate-protocol.sh` `8/8`, `tests/run-all.sh` `41/41`, `APPROVED` implementation peer review report, clean terminal gate, and pushed `master`.
```
