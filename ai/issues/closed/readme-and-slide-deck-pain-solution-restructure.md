Reported: 2026-12-06
Reporter: Kamran Azeem
IssueType: Documentation
Severity: P2
Size: L
Label:
URL:
Summary: Restructure README and slide deck around Pain, Solution, and How-to-Use

Description:

## Problem

First-time visitors landing on `README.md` or opening `docs/simple-ai-workflow-slides.md` do not immediately see the Day-1 AI setup pain this workflow solves, how quickly they can onboard (`sync --init --role` and `bootstrap`), or how day-to-day operations look in practice. `README.md` also leads with a large `v7.7.0` migration table above the table of contents.

## Scope

- Restructure `docs/simple-ai-workflow-slides.md` into three main sections plus `Appendix`:
  - `Part 1: The Pain`: cover all 17 pain points clearly and without softening, split across 4 to 5 slides to respect the `2.4rem` body scale and zero-overflow rule:
    1. Where to start.
    2. What your first prompt should be.
    3. Which roles to assign (`Your role is ...`).
    4. Which guardrails to set (`not allowed to do X, Y, Z`) and where that list comes from.
    5. Writing long, detailed setup prompts with no way to verify coverage, guardrail accuracy, or prompt quality.
    6. How to work with a Git repo (commit to main/master, branching strategy, PR vs. direct merge).
    7. How to onboard a project directory with AI.
    8. How to onboard a customer (all customer-related projects) with AI.
    9. How to manage the workflow.
    10. How to manage information and knowledge generated during a session.
    11. Where AI-managed files live, whether you can inspect or move them, and how to make sense of them.
    12. How to manage the behavior of your AI assistant.
    13. How to work the same way across a team.
    14. How to use and contribute to a team knowledge store.
    15. How to work confidently, securely, effectively, efficiently, and uniformly.
    16. Why setting up AI from scratch (understanding you, flow, file shapes) takes days to weeks.
    17. Why companies, teams, and customers will not wait days or weeks for AI alignment.
  - `Part 2: The Solution`: open with "Enter Simple-AI-Workflow" (5-minute onboarding because policies, procedures, guardrails, and file shapes already exist; `~/.ai/` user settings + tools; `sync --init --role ...` customization in project/customer root; under 5 configuration lines + expertise/roles; ready in minutes instead of days/weeks; team knowledge repo scanned on `load context`), followed by a simple 7-step setup slide (clone workflow, create `~/.ai/` subdirs, create `user-settings.md`, run `sync --init --role ...`, adjust `ai-customization.md`, open VS Code and run `bootstrap using AGENTS.md protocol`, start working). Keep `Solution: Concepts`, `Solution: The Workflow`, and `Solution: Proof` as light transition sub-sections inside `Part 2`, and cover `brainstorm` and `grilling` prominently in `Part 2`.
  - `Part 3: How to Use This Workflow`: group the 14 day-to-day operations across 5 walkthrough slides with prompt-and-outcome bullets and screenshot slots noted in speaker notes for later:
    1. Start a session (`load context using AGENTS.md protocol`) and capture notes.
    2. Intake, ideas, `brainstorm`/`grill me`, and planning (`file an issue`, `file an idea`, `plan the issue`).
    3. Examine, design docs, implement, and review (`examine this codebase`, `update design documents`, `implement the plan`, `peer review`/`code review`/`PR review`).
    4. Checkpoint, update knowledge (`update project/user/team knowledge`), put a task on hold to start another, and handoff (`create handoff`).
    5. Keep the workspace healthy (`repair state files`, `repair knowledge files`).
    Frame `create notes` and putting a task on hold as normal AI-handled work without claiming dedicated external policy or procedure triggers.
  - Omit the boot-time indexing-vs-full-read detail for team knowledge in the intro framing.
- Simplify `README.md` (keeping the 250-line cap) into an intuitive landing page following Pain -> Solution -> Quick Start (`sync --init --role`), covering `brainstorm` and `grilling`, tightening `## What you get` (`### Setup` through `### Team`) to concise two-bullet summaries linking to `docs/workflow-guide.md`, and replacing the `v7.7.0` migration table with a one-line pointer to `docs/announcements/v7.7.0.md` and `docs/setup.md`.
- Rebuild `docs/slides/simple-ai-workflow-slides.html` and update `ai/knowledge/slide-deck-visual-system.md`.
- Update affected tests (`tests/test-readme-shape.sh`, `tests/test-scope-migration.sh`, `tests/test-docs-audit.sh`) to replace `README.md` migration-table checks and remove heading/prose ceremony for `README.md` and `docs/simple-ai-workflow-slides.md`, keeping only mechanical checks (line cap, link verification, HTML rebuild sync, manifest/32px checks, derived counts, and retired/banned-token checks); `tests/test-slides.sh` retirement into `tests/test-docs-audit.sh` is already completed on `master` in `4d438e8`, and broader doc-test prose cleanup is tracked in `ai/issues/open/retire-ceremonial-prose-assertions-in-doc-tests.md`.
- Merge directly to `master` as a docs-only update with no release tag or announcement.

## Acceptance criteria

- `README.md` stays at or under 250 lines, covers all 17 pain points, "Enter Simple-AI-Workflow", `brainstorm`, `grilling`, and `sync --init --role` Quick Start, replaces the `v7.7.0` migration table with a pointer to `docs/announcements/v7.7.0.md` and `docs/setup.md`, and all local links resolve.
- `docs/simple-ai-workflow-slides.md` uses blue `section-slide` dividers only for `Part 1: The Pain` (4 to 5 slides covering all 17 pain points), `Part 2: The Solution` (5-minute value pitch, 7-step setup slide, `brainstorm`/`grilling`, and light `Solution: Concepts`, `Solution: The Workflow`, `Solution: Proof` sub-sections), and `Part 3: How to Use This Workflow` (5 grouped walkthrough slides with speaker-note screenshot slots).
- `ai/knowledge/slide-deck-visual-system.md` reflects the three-part structure and light `Solution:` sub-sections without breaking `ai-policy-knowledge.md` rules.
- `docs/slides/simple-ai-workflow-slides.html` matches a fresh `support-files/build-slides-html.sh` build, `support-files/audit-slides.sh` reports 0 overflow, and changed/new slide PNGs from `support-files/render-slides-preview.sh` pass visual inspection.
- `tests/test-readme-shape.sh`, `tests/test-scope-migration.sh`, `tests/test-docs-audit.sh`, `markdownlint-cli2`, `support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-06
Plan attached below.

---
2026-12-07
Implemented the README and slide-deck restructure (`README.md`, `docs/simple-ai-workflow-slides.md`, `docs/slides/simple-ai-workflow-slides.html`, `ai/knowledge/slide-deck-visual-system.md`, `docs/protocol-validation-system.md`, `tests/test-readme-shape.sh`, `tests/test-scope-migration.sh`, `tests/test-docs-audit.sh`). Implementation peer review (`2026-12-07_00-07_review-233.md`) is `APPROVED`; `audit-slides.sh` reports `75` slides with `0` overflow; `validate-protocol.sh` passes `8/8`; `tests/run-all.sh` passes `35/35`.

## Implementation Plan

### Plan: Restructure README and Slide Deck Around Pain, Solution, and How-to-Use

#### Goal

Restructure `README.md` and `docs/simple-ai-workflow-slides.md` so first-time readers immediately see the 17 Day-1 AI setup pain points, the 5-minute `Simple-AI-Workflow` setup (`~/.ai/`, `sync --init --role`, `bootstrap using AGENTS.md protocol`), `brainstorm` and `grilling`, and how daily operations work in practice, while keeping `README.md` concise (`<= 250` lines) by replacing the `v7.7.0` migration table with a pointer to child docs.

#### Evidence

- `ai/issues/open/readme-and-slide-deck-pain-solution-restructure.md` (P2, L): captures all 17 pain points, 8 "Enter Simple-AI-Workflow" value points, 7 setup steps, `brainstorm` and `grilling`, 14 Section-3 operations (with screenshots deferred), and the 5-round grilling decisions.
- `README.md`: opened with a 45-line `## Path migration in v7.7.0` table above `## Contents`, used a manual copy Quick Start instead of `sync --init --role`, and listed 4 narrow symptoms under `## The gap`.
- `support-files/sync-agents-md.sh`: `--init --target-path DIR --role SLUG` copies `AGENTS.md` and `ai-customization.md` and replaces `**Workflow AI Directory**: /path/to/Simple-AI-Workflow` with the resolved clone path automatically.
- `docs/announcements/v7.7.0.md`: already contains `## Migration map` with the complete `v7.7.0` key/path migration table; `docs/setup.md` already contains `## Updating an Existing Project` and `## Initialize a new project`.
- `docs/simple-ai-workflow-slides.md`: was 59 slides organized as `Part 1: Concepts`, `Part 2: The Workflow`, `Part 3: Proof`, and `Appendix`.
- `support-files/slides-html.template.html`: adds `.section-slide` (blue divider styling) to every slide matching `^##\s+Part \d/m`, uses `2.4rem` body text and `1.9rem` appendix text, and runs headless overflow checks against `limit = 876` (`1600x900`).
- `ai/policies/ai-policy-presentation.md` and `ai/knowledge/slide-deck-visual-system.md`: require `2.4rem` body text, `1.9rem` appendix, 0 overflow, Markdown deck as canonical source, HTML rebuild via `support-files/build-slides-html.sh`, and PNG inspection of changed/new slides via `support-files/render-slides-preview.sh`.
- Confirmed facts: no protocol module (`AGENTS.md`, `ai/policies/*`, `ai/procedures/*`) or support script changes; `create notes` and putting a task on hold are handled as ordinary AI tasks without dedicated procedure triggers; `tests/test-slides.sh` was retired in `4d438e8`.

#### Depth

Size `L` (`ai-policy-issue-management.md`): HLD, LLD, plan-local ADRs, and Acceptance Criteria with executable behavioral assertions per criterion.

#### Context

New visitors landing on `README.md` or opening `docs/simple-ai-workflow-slides.md` faced a large `v7.7.0` migration table and abstract LLM architecture before seeing what Day-1 pain `Simple-AI-Workflow` removes or how quickly `sync --init --role` and `bootstrap using AGENTS.md protocol` get a repository or customer directory running.

#### Decisions (ADR)

- **ADR-P01: Offload `README.md` `v7.7.0` migration table to child docs**: remove `## Path migration in v7.7.0` from `README.md` and replace it with a pointer to `docs/announcements/v7.7.0.md` and `docs/setup.md`, updating `tests/test-readme-shape.sh`, `tests/test-scope-migration.sh`, and `tests/test-docs-audit.sh`.
- **ADR-P02: Keep `<= 250` line cap on `README.md` by tightening `## What you get`**: preserve concise section summaries linking to `docs/workflow-guide.md`.
- **ADR-P03: Three top-level `Part` dividers with light `Solution:` sub-sections**: `Part 1: The Pain`, `Part 2: The Solution` (`Solution: Concepts`, `Solution: The Workflow`, `Solution: Proof`), and `Part 3: How to Use This Workflow` before `Appendix`.
- **ADR-P04: Split the 17 pain points across 4-5 slides and group the 14 `Part 3` operations across 5 slides**: avoids `2.4rem` overflow and broken asset references until screenshots arrive; moves the closing slide to the end of `Part 3`.
- **ADR-P05: Direct docs-only merge with no release tag**: squash-merge directly to `master` with no version tag or release announcement.

#### Deltas

- **LLD-01 (`README.md`)**: replaced `## Path migration in v7.7.0` and `## The gap`/`## The fix` with `## The pain` (all 17 pain points, `detailed` instead of banned `intricate`), `## The solution` ("Enter Simple-AI-Workflow", `brainstorm`, `grilling`, 60-second flow), `sync --init --role` `## Quick start` with one-line `v7.7.0` pointer, tightened `## What you get`, and updated `## Contents` anchors (`156` lines).
- **LLD-02 (`docs/simple-ai-workflow-slides.md`)**: added `Part 1: The Pain` (divider + 5 slides), `Part 2: The Solution` (divider + 5-minute pitch + 7-step setup + `brainstorm`/`grilling` + light `Solution:` sub-sections), and `Part 3: How to Use This Workflow` (divider + 5 grouped walkthrough slides + moved closing slide before `Appendix`); tightened pre-existing slides 25 and 30 for zero `Arial`-fallback overflow (`75` slides total).
- **LLD-03 (`docs/slides/simple-ai-workflow-slides.html`)**: rebuilt via `support-files/build-slides-html.sh`.
- **LLD-04 (`ai/knowledge/slide-deck-visual-system.md`)**: updated act structure rule to the 3 main parts + light `Solution:` sub-sections and updated `Verify` audit phrasing.
- **LLD-05 (Test Fixtures and Validation Doc)**: stripped heading/prose ceremony from `tests/test-readme-shape.sh` and `tests/test-docs-audit.sh` (slide checks), updated `tests/test-scope-migration.sh` (`README.md` pointer + `docs/announcements/v7.7.0.md` table), and updated `docs/protocol-validation-system.md`.

#### Acceptance Criteria

- **AC-1 (`README.md` onboarding flow and size cap):** `bash tests/test-readme-shape.sh`, `bash tests/test-scope-migration.sh`, `bash tests/test-skills-index.sh`, `bash tests/test-team-knowledge.sh`, and `bash tests/test-azure-exercises.sh` exit 0, and `grep -q '^## Path migration in v7.7.0' README.md` returns non-zero.
- **AC-2 (`docs/simple-ai-workflow-slides.md` three-part restructure):** `bash tests/test-docs-audit.sh` and `bash tests/test-customization-presets.sh` exit 0, and `grep -cE '^## Part [0-9]' docs/simple-ai-workflow-slides.md` equals `3`.
- **AC-3 (HTML sync, layout overflow, and visual inspection):** `bash support-files/audit-slides.sh` outputs `overflow 0`, selective PNGs from `support-files/render-slides-preview.sh` pass inspection, `ai/artifacts/slides-preview/` is cleaned up, and `build-slides-html.sh` `cmp -s` exits 0.
- **AC-4 (Knowledge and suite health):** `markdownlint-cli2`, `support-files/validate-protocol.sh`, and `bash tests/run-all.sh` all exit 0.

#### Peer Review Log

- **Round 1 (`2026-12-06_23-50_review-229.md`)**: `CHANGES REQUESTED` (2 Major, 1 Minor). Resolved.
- **Round 2 (`2026-12-06_23-51_review-230.md`)**: `APPROVED`.
- **Round 3 (`2026-12-06_23-56_review-231.md`)**: `APPROVED`.
- **Round 4 (`2026-12-06_23-59_review-232.md`)**: `APPROVED`.

#### Close Sequence

- Repo: `KamranAzeem/Simple-AI-Workflow`, base `master`, branch `feature/readme-and-slide-deck-restructure`, merge mode `direct`, release `none`.
- Baseline chore commit `0bd8a4e` on `master`; closed ticket moved to `ai/issues/closed/`, plan deleted, branch checkpointed, squash-merged to `master`, branch deleted, and pushed.
