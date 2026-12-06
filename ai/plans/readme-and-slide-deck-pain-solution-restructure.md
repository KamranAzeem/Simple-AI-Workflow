# Plan: Restructure README and Slide Deck Around Pain, Solution, and How-to-Use

## Goal

Restructure `README.md` and `docs/simple-ai-workflow-slides.md` so first-time readers immediately see the 17 Day-1 AI setup pain points, the 5-minute `Simple-AI-Workflow` setup (`~/.ai/`, `sync --init --role`, `bootstrap using AGENTS.md protocol`), `brainstorm` and `grilling`, and how daily operations work in practice, while keeping `README.md` concise (`<= 250` lines) by replacing the `v7.7.0` migration table with a pointer to child docs.

## Evidence

- `ai/issues/open/readme-and-slide-deck-pain-solution-restructure.md` (P2, L): captures all 17 pain points, 8 "Enter Simple-AI-Workflow" value points, 7 setup steps, `brainstorm` and `grilling`, 14 Section-3 operations (with screenshots deferred), and the 5-round grilling decisions.
- `README.md`: currently opens with a 45-line `## Path migration in v7.7.0` table above `## Contents`, uses a manual copy Quick Start instead of `sync --init --role`, and lists 4 narrow symptoms under `## The gap`.
- `support-files/sync-agents-md.sh`: `--init --target-path DIR --role SLUG` copies `AGENTS.md` and `ai-customization.md` and replaces `**Workflow AI Directory**: /path/to/Simple-AI-Workflow` with the resolved clone path automatically.
- `docs/announcements/v7.7.0.md`: already contains `## Migration map` with the complete `v7.7.0` key/path migration table; `docs/setup.md` already contains `## Updating an Existing Project` and `## Initialize a new project`.
- `docs/simple-ai-workflow-slides.md`: currently 59 slides organized as `Part 1: Concepts`, `Part 2: The Workflow`, `Part 3: Proof`, and `Appendix`.
- `support-files/slides-html.template.html`: adds `.section-slide` (blue divider styling) to every slide matching `^##\s+Part \d/m`, uses `2.4rem` body text and `1.9rem` appendix text, and runs headless overflow checks against `limit = 876` (`1600x900`).
- `ai/policies/ai-policy-presentation.md` and `ai/knowledge/slide-deck-visual-system.md`: require `2.4rem` body text, `1.9rem` appendix, 0 overflow, Markdown deck as canonical source, HTML rebuild via `support-files/build-slides-html.sh`, and PNG inspection of changed/new slides via `support-files/render-slides-preview.sh`.
- Test dependencies inspected in full:
  - `tests/test-readme-shape.sh`: asserts `<= 250` lines, `## Path migration in v7.7.0`, `scope-migration-<date>`, `### Setup`..`### Team`, `26 policies`, `16 procedures`, `55 triggers`, `v7.12.6` banner, presets link, two-step approval, `Works with any assistant`, and local link resolution.
  - `tests/test-scope-migration.sh`: asserts `## Path migration in v7.7.0`, `Global AI Knowledge Directory`, and `User AI Knowledge Directory` in `README.md`, plus `## Migration map` in `docs/announcements/v7.7.0.md`.
  - `tests/test-docs-audit.sh`: asserts `## Path migration in v7.7.0` in `README.md`, plus the 4 mechanical slide checks migrated from retired `tests/test-slides.sh` (commit `4d438e8`).
  - `tests/test-skills-index.sh`: asserts `v7.7.0` and `docs/announcements/v7.7.0.md` in `README.md`, and `kanban-board` in `docs/simple-ai-workflow-slides.md`.
  - `tests/test-team-knowledge.sh`: asserts `knowledge/` in `README.md` and `docs/simple-ai-workflow-slides.md`.
  - `tests/test-customization-presets.sh`: asserts `platform engineer`, `software developer`, and `data engineer` in `docs/simple-ai-workflow-slides.md`.
  - `tests/test-azure-exercises.sh`: asserts `docs/exercises/azure-companion-architect/` in `README.md`.
- Confirmed facts: no protocol module (`AGENTS.md`, `ai/policies/*`, `ai/procedures/*`) or support script changes; `create notes` and putting a task on hold are handled as ordinary AI tasks without dedicated procedure triggers; `tests/test-slides.sh` is already retired in `4d438e8`.

## Depth

Size `L` (`ai-policy-issue-management.md`): HLD, LLD, plan-local ADRs, and Acceptance Criteria with executable behavioral assertions per criterion.

## Context

New visitors landing on `README.md` or opening `docs/simple-ai-workflow-slides.md` face a large `v7.7.0` migration table and abstract LLM architecture before seeing what Day-1 pain `Simple-AI-Workflow` removes or how quickly `sync --init --role` and `bootstrap using AGENTS.md protocol` get a repository or customer directory running. Aligning both entry points around `The Pain -> The Solution -> How to Use This Workflow` keeps all existing protocol guarantees, test invariants, and slide-deck visual rules intact while offloading legacy migration tables to child documentation.

## Decisions (ADR)

- **ADR-P01: Offload `README.md` `v7.7.0` migration table to child docs**
  - Decision: Remove the 45-line `## Path migration in v7.7.0` table from `README.md` and replace it with a one-line pointer to `docs/announcements/v7.7.0.md` and `docs/setup.md`, updating `tests/test-readme-shape.sh`, `tests/test-scope-migration.sh`, and `tests/test-docs-audit.sh`.
  - Rationale: `docs/announcements/v7.7.0.md` already owns `## Migration map`. Removing the duplicate table lets `README.md` open directly with Pain -> Solution -> Quick Start and stay under 250 lines while preserving `test-skills-index.sh` (`v7.7.0` + link).
- **ADR-P02: Keep `<= 250` line cap on `README.md` by tightening `## What you get`**
  - Decision: Keep `<= 250` lines in `tests/test-readme-shape.sh` and tighten `## What you get` (`### Setup` through `### Team`) to concise two-bullet summaries linking to `docs/workflow-guide.md`.
  - Rationale: Preserves every section heading and link invariant while ensuring the Pain, Solution, and Quick Start opening dominates the landing page.
- **ADR-P03: Three top-level `Part` dividers with light `Solution:` sub-sections**
  - Decision: Use `## Part 1: The Pain`, `## Part 2: The Solution`, and `## Part 3: How to Use This Workflow` as blue `.section-slide` dividers, and convert `Part 1: Concepts`, `Part 2: The Workflow`, and `Part 3: Proof` into light transition slides (`## Solution: Concepts`, `## Solution: The Workflow`, `## Solution: Proof`) inside `Part 2`.
  - Rationale: `support-files/slides-html.template.html` matches `^##\s+Part \d` for `.section-slide`, so no template JS change is needed and visual hierarchy stays strictly 3 main Parts + Appendix.
- **ADR-P04: Split the 17 pain points across 4-5 slides and group the 14 `Part 3` operations across 5 slides**
  - Decision: Present all 17 pain points unsoftened across 4 to 5 `2.4rem` slides in `Part 1`, and group the 14 daily operations across 5 walkthrough slides in `Part 3` with prompt-and-outcome bullets and screenshot notes in speaker comments (no broken image paths).
  - Rationale: Fitting all 17 points on 1-2 slides at `2.4rem` overflows `limit = 876` in `audit-slides.sh`, and `test-docs-audit.sh` fails on missing asset paths. Framing `create notes` and putting a task on hold as ordinary AI work avoids inventing nonexistent procedure triggers.
- **ADR-P05: Direct docs-only merge with no release tag**
  - Decision: Ship via direct squash-merge to `master` with no version tag or release announcement.
  - Rationale: Only documentation, slide HTML, project knowledge, and doc tests change; no protocol module or support script changes.

## Deltas

### High-Level Design (HLD)

- `README.md` becomes a concise (`<= 250` lines) onboarding landing page: Announcement banner -> Title & promise -> Contents -> `## The pain` (all 17 Day-1 pain points in plain, unsoftened English, using `you/your`) -> `## The solution` ("Enter Simple-AI-Workflow", 5-minute onboarding, `brainstorm` and `grilling`) -> `## Quick start` (`clone`, `~/.ai/` subdirs + `user-settings.md`, `sync --init --role`, adjust `ai-customization.md`, `bootstrap using AGENTS.md protocol`, `load context using AGENTS.md protocol`, plus one-line `v7.7.0` upgrade pointer) -> condensed `## What you get` (`### Setup`..`### Team`) -> `## What it is not` -> `## Works with any assistant` -> `## Origin` -> `## Docs and slides`.
- `docs/simple-ai-workflow-slides.md` adopts the 3-part narrative (`Part 1: The Pain`, `Part 2: The Solution`, `Part 3: How to Use This Workflow`) followed by `Appendix`:
  - Title slide (`The Architect and the Peer`) unchanged in title-slide styling and wave-surfer framing.
  - `Part 1: The Pain`: divider slide + 4 to 5 slides covering all 17 pain points directly without softening.
  - `Part 2: The Solution`: divider slide + "Enter Simple-AI-Workflow" value slide + 7-step setup slide (`clone`, `~/.ai/`, `user-settings.md`, `sync --init --role ...`, adjust `ai-customization.md`, VS Code + `bootstrap using AGENTS.md protocol`, ready) + `brainstorm` and `grilling` prominence + `## Solution: Concepts` + `## Solution: The Workflow` + `## Solution: Proof` (carrying the existing Concepts, Workflow, and Proof slides cleanly, omitting boot-time indexing-vs-full-read detail from the intro pitch while keeping the existing JIT/MoE slides accurate).
  - `Part 3: How to Use This Workflow`: divider slide + 5 grouped walkthrough slides covering all 14 daily operations (speaker notes mark future screenshot slots).
  - `Appendix`: preserved with all 11 groups, 26 policies, 16 procedures, traits, skills, and commands.
- `docs/slides/simple-ai-workflow-slides.html` rebuilt cleanly from the Markdown source.
- `ai/knowledge/slide-deck-visual-system.md` updated for the 3-Part structure and light `Solution:` sub-sections.
- `tests/test-readme-shape.sh`, `tests/test-scope-migration.sh`, and `tests/test-docs-audit.sh` updated so they validate the new Pain/Solution/Quick-Start structure and child-doc `v7.7.0` migration table without requiring the 45-line table inside `README.md`.

### Low-Level Design (LLD)

- **LLD-01 (`README.md`)**:
  - Keep announcement table (`v7.12.6`, `docs/announcements/v7.12.6.md`) and top promise (`Stop improvising with AI. Work the same predictable way every time.`).
  - Update `## Contents` anchor links to match the renamed headings (`#the-pain`, `#the-solution`, removing `#path-migration-in-v770`) so every intra-page TOC link resolves.
  - Remove `## Path migration in v7.7.0` table block (`<!-- LEGACY-GLOBAL-START -->`..`<!-- LEGACY-GLOBAL-END -->`).
  - Replace `## The gap` and `## The fix` with `## The pain` (covering all 17 pain points in flat, crisp bullets using `you/your`, replacing banned `intricate` with `detailed` per `ai-policy-common.md`) and `## The solution` (covering all 8 "Enter Simple-AI-Workflow" points, 5-minute readiness, `sync --init --role`, team knowledge scan on `load context`, plus `brainstorm` and `grilling` before implementation, and the 60-second flow block).
  - Update `## Quick start` to the 7-step `sync --init --role` flow (keeping manual copy as a link to `docs/setup.md`, preserving the `AGENTS.md` full-phrase note, the two-step approval note, and the authoritative-modules note), and add a one-line `v7.7.0` upgrade pointer linking `docs/announcements/v7.7.0.md` and `docs/setup.md`.
  - Tighten `## What you get` (`### Setup`, `### Daily loop`, `### Memory`, `### Quality`, `### Delivery`, `### Maintenance`, `### Team`), preserving `knowledge/`, `skills/`, `Team AI Directory`, `Team AI Knowledge Repository`, `trust boundary`, `26 policies`, `16 procedures`, `55 triggers`, `docs/examples/customization-presets/`, `docs/exercises/azure-companion-architect/`, and every local link.
  - Preserve the remaining tokens/sections checked by existing tests (`## Works with any assistant`, `The implementation request is the approval for the branch, the commits, the push, and the close sequence named in the plan's ## Close Sequence`, `This page describes the protocol. The protocol modules`, `## Docs and slides`) and avoid forbidden close-order phrases checked by `tests/test-protocol-references.sh` (`Squash-merge to trunk`, `Run the checkpoint on the branch`, `Attach the final plan`, `Replace the active plan link`, `replace its link with`).
  - Keep total line count `<= 250`, zero em dashes, zero banned AI-tell words, and zero sensitive names.
- **LLD-02 (`docs/simple-ai-workflow-slides.md`)**:
  - Keep Slide 1 (`# Simple AI Workflow` / `## The Architect and the Peer`) intact.
  - Insert `## Part 1: The Pain` divider, followed by 4 to 5 content slides covering all 17 pain points unambiguously while replacing banned `intricate` with `detailed` per `ai-policy-common.md` and `tests/test-docs-audit.sh` (1: First-session paralysis: where to start, first prompt, roles; 2: Guardrails and prompt uncertainty; 3: Git workflow, project onboarding, customer onboarding; 4: Workflow, session knowledge, AI files visibility, assistant behavior, team alignment and team knowledge store; 5: Confident/secure/efficient/uniform work, days-to-weeks setup cost, teams and clients will not wait).
  - Insert `## Part 2: The Solution` divider, followed by "Enter Simple-AI-Workflow" (5-minute onboarding, policies/guardrails/shapes ready, `<5` lines of config, team knowledge repo on `load context`) and "Seven steps from clone to your first task" (`clone`, `~/.ai/` 4 subdirs, `user-settings.md`, `sync --init --role ...`, adjust `ai-customization.md`, VS Code + `bootstrap using AGENTS.md protocol`, ready).
  - Convert `## Part 1: Concepts` -> `## Solution: Concepts`, `## Part 2: The Workflow` -> `## Solution: The Workflow`, and `## Part 3: Proof` -> `## Solution: Proof`; verify `brainstorm` and `grilling` are clearly presented in `Part 2` (in addition to `A session is not one script`), and preserve all existing diagrams and required assertions (`kanban-board`, `knowledge/`, `platform engineer`, `software developer`, `data engineer`, derived counts, 26 policies, 16 procedures).
  - Insert `## Part 3: How to Use This Workflow` divider before `## Appendix: Setup`, followed by 5 grouped walkthrough slides covering all 14 daily operations (with `create notes` and putting a task on hold explicitly framed as normal AI tasks without external policy/procedure triggers, and `<!-- Speaker notes: ... Screenshot slot: ... -->` on each), and move the closing slide (`## The trail is the same, even when the session is not`) to the end of `Part 3` right before `## Appendix: Setup`.
- **LLD-03 (`docs/slides/simple-ai-workflow-slides.html`)**:
  - Rebuild with `bash support-files/build-slides-html.sh`.
- **LLD-04 (`ai/knowledge/slide-deck-visual-system.md`)**:
  - Update the act-structure bullet in `## Rule or Fix` from `"Use three acts: Concepts, The Workflow, Proof"` to `"Use three main parts (Part 1: The Pain, Part 2: The Solution with light Solution: Concepts, Solution: The Workflow, and Solution: Proof sub-sections, and Part 3: How to Use This Workflow) before the Appendix"` while preserving the canonical knowledge header and all `ai-policy-knowledge.md` rules.
- **LLD-05 (Test Fixtures)**:
  - `tests/test-readme-shape.sh`: remove exact heading and prose-phrase pins (`## Contents`, `## The gap`, `## The fix`, `## What it is not`, `### Setup`..`### Team`, `## Works with any assistant`, `## Path migration in v7.7.0`, `## Docs and slides`, and exact sentence assertions); keep only mechanical checks (`<= 250` line cap, derived counts `26 policies` / `16 procedures` / `55 triggers`, `v7.7.0` and `docs/announcements/v7.7.0.md` pointer, `v7.12.6` banner link, no `## Path migration in v7.7.0` table, and local Markdown link resolution).
  - `tests/test-scope-migration.sh`: update lines 113-115 to verify the `v7.7.0` link (`docs/announcements/v7.7.0.md`) in `README.md`, and check the migration table keys (`Global AI Knowledge Directory`, `User AI Knowledge Directory`) in `docs/announcements/v7.7.0.md` (`## Migration map`).
  - `tests/test-docs-audit.sh`: update line 178 from `## Path migration in v7.7.0` in `README.md` to checking `docs/announcements/v7.7.0.md` in `README.md`; remove the Appendix policy/procedure wording pins for `docs/simple-ai-workflow-slides.md` while keeping the mechanical slide checks (HTML rebuild sync, manifest/SVG/asset link verification, `32px` floor, derived counts, and em-dash/banned-word/retired-term hygiene) without adding new slide-heading or phrase pins.
  - `docs/protocol-validation-system.md`: update line 39 (`the three failures`) to reflect the mechanical checks in `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh`.

## Acceptance Criteria

- **AC-1 (`README.md` onboarding flow and size cap):** `README.md` opens with Pain (all 17 pain points), Solution ("Enter Simple-AI-Workflow", `brainstorm`, `grilling`), and `sync --init --role` Quick Start, has no `v7.7.0` migration table (only a link to `docs/announcements/v7.7.0.md` and `docs/setup.md`), stays at or under 250 lines, and passes all local link checks; `tests/test-readme-shape.sh` enforces only mechanical invariants (cap, links, derived counts, announcement pointers) with no heading/prose ceremony.
  - Behavioral assertion: `bash tests/test-readme-shape.sh`, `bash tests/test-scope-migration.sh`, `bash tests/test-skills-index.sh`, `bash tests/test-team-knowledge.sh`, and `bash tests/test-azure-exercises.sh` exit 0, and `grep -q '^## Path migration in v7.7.0' README.md` returns non-zero.
- **AC-2 (`docs/simple-ai-workflow-slides.md` three-part restructure):** The deck has exactly three blue `section-slide` dividers (`## Part 1: The Pain`, `## Part 2: The Solution`, `## Part 3: How to Use This Workflow`), covers all 17 pain points across 4-5 slides in `Part 1`, opens `Part 2` with the 5-minute value pitch, 7-step setup slide, and `brainstorm`/`grilling` followed by `## Solution: Concepts`, `## Solution: The Workflow`, and `## Solution: Proof`, and covers all 14 daily operations across 5 grouped walkthrough slides in `Part 3` (with `create notes` and putting a task on hold framed without invented triggers); `tests/test-docs-audit.sh` drops slide-deck Appendix wording ceremony and checks only mechanical invariants (HTML sync, assets/manifest, counts, banned tokens).
  - Behavioral assertion: `bash tests/test-docs-audit.sh` and `bash tests/test-customization-presets.sh` exit 0, and `grep -cE '^## Part [0-9]' docs/simple-ai-workflow-slides.md` equals `3`.
- **AC-3 (HTML sync, layout overflow, and visual inspection):** `docs/slides/simple-ai-workflow-slides.html` matches a fresh build, every slide passes the `1600x900` audit with 0 overflow, rendered PNGs for all new and changed slides pass visual inspection with no clipping or overlap, and temporary `ai/artifacts/slides-preview/` outputs are cleaned up after inspection.
  - Behavioral assertion: `bash support-files/audit-slides.sh` outputs `overflow 0` and exits 0, `bash support-files/render-slides-preview.sh <changed-slide-indices>` generates PNGs for the new and changed slides per `ai-policy-presentation.md`, `ai/artifacts/slides-preview/` is removed after review, and `build-slides-html.sh` temp-file `cmp -s` in `test-docs-audit.sh` exits 0.
- **AC-4 (Knowledge and suite health):** `ai/knowledge/slide-deck-visual-system.md` matches the restructured deck while keeping its canonical knowledge header and size/format rules, and the full validation and test suites pass.
  - Behavioral assertion: `/home/kamran/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2 README.md docs/simple-ai-workflow-slides.md ai/knowledge/slide-deck-visual-system.md`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` all exit 0.

## Verification

- `markdownlint-cli2` on `README.md`, `docs/simple-ai-workflow-slides.md`, `ai/knowledge/slide-deck-visual-system.md`, and closed ticket.
- `shellcheck -S warning tests/test-readme-shape.sh tests/test-scope-migration.sh tests/test-docs-audit.sh`.
- `bash support-files/build-slides-html.sh` and `bash support-files/audit-slides.sh` (expect `0` overflow).
- `bash support-files/render-slides-preview.sh <changed-slide-indices>` and visual inspection of new/changed slide PNGs (`Part 1`, `Part 2` opening/sub-sections, `Part 3`, and moved closing slide), followed by cleanup of `ai/artifacts/slides-preview/`.
- `bash support-files/validate-protocol.sh` (expect `8/8`).
- `bash tests/run-all.sh` (expect `35/35` passed).

## Peer Review Log

- **Round 1 (`2026-12-06_23-50_review-229.md`)**: `CHANGES REQUESTED` (2 Major: `MD038` nested backticks on LLD-04, banned word `intricate` in pain point #5 failing `tests/test-docs-audit.sh`; 1 Minor: explicitly list `tests/test-readme-shape.sh` lines 53-63 in LLD-05). All three findings fixed in the plan and issue.
- **Round 2 (`2026-12-06_23-51_review-230.md`)**: `APPROVED` (0 Critical, 0 Major, 0 Minor; `markdownlint-cli2` 0 issues).
- **Round 3 (`2026-12-06_23-56_review-231.md`)**: `APPROVED` (folded four plan refinements: `ai-policy-presentation.md` selective PNG render + `ai/artifacts/slides-preview/` cleanup in AC-3, moving closing slide to end of `Part 3`, `README.md` `## Contents` anchors + `test-protocol-references.sh` guard + remaining pins in LLD-01, and `test-docs-audit.sh` line 178 + `docs/protocol-validation-system.md` line 39 in LLD-05; `markdownlint-cli2` 0 issues).
- **Round 4 (`2026-12-06_23-59_review-232.md`)**: `APPROVED` (removed heading/prose test ceremony for `README.md` and `docs/simple-ai-workflow-slides.md` in LLD-05/AC-1/AC-2, keeping mechanical checks only; `markdownlint-cli2` 0 issues).

## Risks and Rollback

- **Risk 1 (Slide overflow at `2.4rem`):** Packing too many pain points or walkthrough bullets onto one slide causes `audit-slides.sh` overflow. Mitigation: cap each `Part 1` and `Part 3` slide at 3 to 5 crisp bullets and verify with `audit-slides.sh` + `render-slides-preview.sh`.
- **Risk 2 (Cross-test regressions on `README.md`):** Tightening `README.md` could drop tokens pinned by `test-skills-index.sh`, `test-team-knowledge.sh`, `test-azure-exercises.sh`, or `test-protocol-references.sh`. Mitigation: keep all pinned tokens/links explicitly in LLD-01 and run full `tests/run-all.sh`.
- **Rollback:** All work runs on `feature/readme-and-slide-deck-restructure`; before merge, `git checkout master && git branch -D feature/readme-and-slide-deck-restructure` restores trunk cleanly, and after squash-merge a single `git revert` reverses the commit.

## Close Sequence

- **Repo:** `KamranAzeem/Simple-AI-Workflow` (project root)
- **Base ref:** `master`
- **Branch:** `feature/readme-and-slide-deck-restructure`
- **Merge mode:** `direct` (squash-merge to `master`, delete branch, push `origin/master`)
- **Release:** none (docs-only update; no version tag or GitHub Release)
- **Baseline chore commit on `master` (before opening branch):** `ai/daily-checkpoints/2026-12-04.md`, `ai/daily-checkpoints/2026-12-06.md`, `ai/state/context.md`, `ai/state/next-steps.md`, `ai/state/progress.md`, `ai/issues/open/readme-and-slide-deck-pain-solution-restructure.md`, `ai/plans/readme-and-slide-deck-pain-solution-restructure.md`
- **Ticket close:** move `ai/issues/open/readme-and-slide-deck-pain-solution-restructure.md` to `ai/issues/closed/readme-and-slide-deck-pain-solution-restructure.md` in the branch commit with `## Implementation Plan` attached, replace the dated plan link with `Plan attached below.`, delete `ai/plans/readme-and-slide-deck-pain-solution-restructure.md`, and run `checkpoint` on the branch before committing.
- **Terminal gate and evidence:** verify clean tree, branch at least 1 commit ahead of `master`, `APPROVED` implementation peer review, `markdownlint-cli2` 0, `shellcheck` 0, `validate-protocol.sh` 8/8, `audit-slides.sh` 0 overflow, rendered PNG inspection of new/changed slides, and `tests/run-all.sh` 35/35 passed.
