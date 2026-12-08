Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: Add dedicated feature sections and slides for PR triage and open-issue triage

Description:

## Problem

PR triage (`v7.14.0`, `"triage prs"`) and open-issue triage (`v7.15.0`, `"triage issues"`) were added to `README.md`, `docs/workflow-guide.md`, and `docs/simple-ai-workflow-slides.md` only as brief command mentions and short subsections. Because these are major workflow features, they need dedicated feature descriptions in documentation and dedicated slides in the deck.

## Scope

Work on a docs-only branch (`docs/triage-features-docs-and-slides`, no release tag per `release-practices.md`):

- **`README.md`**: add a dedicated `### Triage` (or expanded feature bullets under `## What you get`) describing PR triage (`"triage prs"`) and open-issue triage (`"triage issues"`), read-only `gh`/`glab`/`az` CLI use, security-first and dependency-ordered ranking, stale/superseded/obsolete/invalid flags, and `ai/artifacts/` bulleted reports while staying under the 250-line cap.
- **`docs/workflow-guide.md`**: add a dedicated numbered section (`## 26. PR and Open-Issue Triage`) covering both features in plain English (triggers, local vs upstream scope, `in-progress/` context rule, configured host CLIs, targeted codebase checks, 4-tier ranking, staleness/size thresholds, 30-item cap, and `ai/artifacts/` output), and link Sections 12 and 16 to it.
- **`docs/simple-ai-workflow-slides.md` and `docs/slides/simple-ai-workflow-slides.html`**: add dedicated slides in `Part 1: The Pain` (backlog chaos, hidden dependencies, buried security PRs), `Part 2: The Solution` (PR triage and open-issue triage with configured CLIs), and `Part 3: How to Use This Workflow` (a dedicated triage walkthrough slide), rebuild HTML via `support-files/build-slides-html.sh`, and verify `support-files/audit-slides.sh` (`0` overflow).
- Run peer review (`APPROVED`), `markdownlint-cli2`, `support-files/validate-protocol.sh`, `tests/run-all.sh`, checkpoint, and squash-merge to `master`.

## Acceptance criteria

- `README.md` (`<= 250` lines), `docs/workflow-guide.md` (`## 26. PR and Open-Issue Triage`), and `docs/simple-ai-workflow-slides.md` (Pain, Solution, and Part 3 slides) describe both PR triage and open-issue triage clearly in plain English with zero broken links.
- `support-files/build-slides-html.sh`, `support-files/audit-slides.sh` (`0` overflow), `markdownlint-cli2`, `support-files/validate-protocol.sh` (`8/8`), and `tests/run-all.sh` (`38/38`) pass.

---
2026-12-08
Plan attached below.

---
2026-12-08
Added dedicated `### Triage` section to `README.md` (`171` lines), added `## 26. PR and Open-Issue Triage` (cross-linked from Sections 12 and 16) to `docs/workflow-guide.md`, added dedicated Pain, Solution, and Part 3 triage slides to `docs/simple-ai-workflow-slides.md` and rebuilt `docs/slides/simple-ai-workflow-slides.html` (`80` slides, `0` overflow). Verified with `audit-slides.sh` (`0` overflow), `markdownlint-cli2` (`0`), `validate-protocol.sh` (`8/8`), and `tests/run-all.sh` (`38/38`), with `AGENTS.md`, `ai/policies/`, and `ai/procedures/` untouched. Implementation peer review (`2026-12-08_12-26_review-07.md`) is `APPROVED`.

## Implementation Plan

### Plan: Dedicated feature sections and slides for PR triage and open-issue triage

#### Goal

Give PR triage (`v7.14.0`, `"triage prs"`) and open-issue triage (`v7.15.0`, `"triage issues"`) dedicated feature sections and plain-English descriptions in `README.md`, `docs/workflow-guide.md`, and `docs/simple-ai-workflow-slides.md` (plus rebuilt `docs/slides/simple-ai-workflow-slides.html`), without altering any protocol module or creating a release tag.

#### Evidence

- Ticket: `ai/issues/open/triage-features-docs-and-slides.md` (25 lines; `Documentation`, `Human-to-decide (AI estimate: P2)`, `Human-to-decide (AI estimate: S)`).
- `README.md` (166 lines, cap 250 lines per `tests/test-readme-shape.sh`): `## What you get` (`### Quality`) only lists `"PR triage"` and `"triage prs"`, `"triage issues"` in the commands bullet without explaining what triage solves, how it ranks security and dependencies, or how it uses configured CLIs (`gh`, `glab`, `az`).
- `docs/workflow-guide.md` (658 lines): mentions PR triage in a short `### Triaging multiple open pull requests` subsection under Section 12 and issue triage in one sentence at the end of Section 16 plus two rows in Section 25 (`## 25. Common Instructions`), with no dedicated numbered feature section.
- `docs/simple-ai-workflow-slides.md` (958 lines, 77 slides): only mentions `"triage prs"` / `"triage issues"` in one bullet of Part 3 (`Examine code, update design docs, and review`) and one bullet of `Appendix: Quality, 1 of 2`, with no dedicated Pain, Solution, or Part 3 triage walkthrough slides.
- Authoritative protocol rules (unchanged): `ai/policies/ai-policy-triage.md` (`Mode: trigger`, `triage standards`), `ai/procedures/triage-prs.md` (`triage prs`, `triage pull requests`, `triage mrs`, `triage merge requests`), `ai/procedures/triage-issues.md` (`triage issues`, `triage open issues`), `ai/knowledge/release-practices.md` (docs-only changes with no policy, procedure, trigger, or runtime behavior change land without a release tag).
- `tests/test-docs-audit.sh`: requires 0 em dashes and 0 banned AI-tell words in `README.md`, `docs/workflow-guide.md`, and `docs/simple-ai-workflow-slides.md`; verifies HTML rebuild sync via `support-files/build-slides-html.sh`; verifies live derived counts (`27 policies`, `19 procedures`, `64 triggers`, `38 tests`, `18 user-facing docs`).
- `support-files/audit-slides.sh`: verifies 0 slide overflow across all slides.

#### Depth

Size `S` (`ai-policy-issue-management.md` `### Plan`): Context, Decisions (ADR), Deltas, Acceptance Criteria with behavioral assertions, Verification, Risks and Rollback, and Close Sequence.

#### Context

- **`README.md`** (staying well under 250 lines): add a dedicated `### Triage` subheading under `## What you get` (right before or after `### Quality`, and keep `### Quality` focused on code examination, design docs, TDD, peer review, and skills) explaining PR triage (`"triage prs"`) and open-issue triage (`"triage issues"`): read-only `gh`/`glab`/`az` CLI use, security-first and dependency-ordered ranking, stale/superseded/obsolete/invalid flags, targeted codebase checks, and bulleted `ai/artifacts/` reports.
- **`docs/workflow-guide.md`**: add `## 26. PR and Open-Issue Triage` covering both features in plain English (problem solved, triggers, local `ai/issues/open/` vs upstream scope with `in-progress/` as dependency context, configured host CLIs `gh`/`glab`/`az`, targeted codebase checks instead of full codebase examination, 4-tier ranking rubric, cited security evidence, 30-day PR / 90-day issue staleness and `S`/`M`/`L`/`XL` size thresholds, Draft PR separation, 30-item two-pass cap, and `ai/artifacts/` bulleted report format) while avoiding internal protocol labels (`PROCEDURE ...`, `STEP-...`). Update Sections 12 and 16 to cross-reference `[Section 26](#26-pr-and-open-issue-triage)` cleanly.
- **`docs/simple-ai-workflow-slides.md` and `docs/slides/simple-ai-workflow-slides.html`**:
  - Add one Pain slide in `Part 1: The Pain` (after `## Backups, new machines, and deletion are guesswork`): `## Backlogs hide security fixes, dependencies, and stale work` (PR queues and mixed local/upstream issues without dependency or security ordering waste review time).
  - Add one Solution slide in `Part 2: The Solution` (after `## Backups, restore, and moving computers stay simple`): `## Triage PRs and open issues before you review or plan` (`"triage prs"` and `"triage issues"` query configured `gh`/`glab`/`az` CLIs read-only, check targeted files/trunk, rank security and blockers first, flag stale/obsolete/superseded items, and write bulleted reports to `ai/artifacts/`).
  - Add one Part 3 walkthrough slide (after `## Intake issues, explore ideas, and build a plan`): `## Triage open PRs and issues in one ordered queue` (prompt-and-outcome walkthrough for `"triage prs"` and `"triage issues local"`/`"triage issues"` with speaker-note screenshot slot).
  - Rebuild `docs/slides/simple-ai-workflow-slides.html` via `support-files/build-slides-html.sh` and verify `audit-slides.sh` (`0` overflow).

#### Decisions (ADR)

- **ADR-L1 (Docs-only merge without release tag)**: Per `2026-11-26: Docs-only changes may land without a release` in `design-docs/protocol-decisions.md` and `ai/knowledge/release-practices.md`, merge on `docs/triage-features-docs-and-slides` without tagging a new release or editing `design-docs/protocol-decisions.md` (no policy, procedure, trigger, or behavior changes).
- **ADR-L2 (Dedicated `### Triage` in README and `## 26. PR and Open-Issue Triage` in guide)**: Promote triage from inline command mentions to first-class documented sections while preserving `README.md` <= 250 lines and plain-English prose without internal protocol labels.

#### Deltas

- Update `README.md`: add `### Triage` under `## What you get` describing PR triage and open-issue triage (staying <= 250 lines, keeping existing `v7.15.0` banner and counts intact).
- Update `docs/workflow-guide.md`: add `## 26. PR and Open-Issue Triage` and point Section 12 and Section 16 to `#26-pr-and-open-issue-triage`.
- Update `docs/simple-ai-workflow-slides.md` and rebuild `docs/slides/simple-ai-workflow-slides.html`: add dedicated Pain, Solution, and Part 3 triage slides; keep all counts (`27 policies`, `19 procedures`, `64 triggers`, `38 tests`, `18 user-facing docs`) exact and `0` slide overflow.
- Keep `AGENTS.md`, `ai/policies/`, `ai/procedures/`, and `tests/` code untouched.

#### Acceptance Criteria

- **AC-1 (`README.md` dedicated feature description and cap)**:
  - Behavioral assertion: `grep -q '^### Triage$' README.md` exits 0; `bash tests/test-readme-shape.sh` exits 0 (`<= 250` lines, counts, links, prose hygiene).
- **AC-2 (`docs/workflow-guide.md` dedicated feature section and links)**:
  - Behavioral assertion: `grep -q '^## 26. PR and Open-Issue Triage$' docs/workflow-guide.md` exits 0; `grep -q '#26-pr-and-open-issue-triage' docs/workflow-guide.md` exits 0; `bash tests/test-docs-audit.sh` exits 0 (no em dashes, no banned words).
- **AC-3 (`docs/simple-ai-workflow-slides.md` dedicated slides, HTML rebuild, and zero overflow)**:
  - Behavioral assertion: `docs/simple-ai-workflow-slides.md` has dedicated triage slides in Part 1, Part 2, and Part 3; `bash support-files/build-slides-html.sh` syncs `docs/slides/simple-ai-workflow-slides.html`; `bash support-files/audit-slides.sh` exits 0 with `overflow 0`.
- **AC-4 (Lint, validator, and full suite pass)**:
  - Behavioral assertion: `markdownlint-cli2`, `bash support-files/validate-protocol.sh` (`8/8`), and `bash tests/run-all.sh` (`38/38`) exit 0, and `git diff -- AGENTS.md ai/policies ai/procedures` is empty.

#### Verification

- `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh`
- `~/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2 README.md docs/workflow-guide.md docs/simple-ai-workflow-slides.md`
- `bash support-files/validate-protocol.sh`
- `bash tests/run-all.sh`

#### Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-08_12-18_review-06.md`): `APPROVED` (0 Critical/Major/Minor findings; place Section 26 after Section 25 to preserve `#25-common-instructions`).

#### Risks and Rollback

- **Risk**: New slide bullets could overflow viewport height in `audit-slides.sh`. **Mitigation**: Keep each new slide to 3 concise bullets and run `bash support-files/audit-slides.sh` right after `build-slides-html.sh`.
- **Risk**: `README.md` could exceed the 250-line cap (`tests/test-readme-shape.sh`). **Mitigation**: `README.md` is 166 lines today; adding a 4-line `### Triage` subsection leaves > 75 lines of headroom, verified by `tests/test-readme-shape.sh`.
- **Rollback**: Changes live on `docs/triage-features-docs-and-slides` before squash-merging to `master`; discard on branch before merge or revert the single squash commit on `master` after human approval.

#### Close Sequence

- **Repository**: `KamranAzeem/Simple-AI-Workflow` (`/home/kamran/Projects/Personal/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Merge mode**: `direct` (docs-only change; no release tag or announcement per `2026-11-26: Docs-only changes may land without a release`)
- **Baseline chore commit on `master`** (executed at `PROCEDURE IMPLEMENT-PLAN` `STEP-PREFLIGHT` before opening the branch): stage and commit `ai/state/context.md`, `ai/state/progress.md`, `ai/state/next-steps.md`, `ai/daily-checkpoints/2026-12-08.md`, `ai/issues/open/peer-review-pipeline-blast-radius-and-testing-gaps.md`, `ai/issues/open/issue-management-dedup-dependencies-and-tracker-cli.md`, `ai/issues/open/codebase-examination-map-refresh-and-ci-entrypoints.md`, `ai/issues/open/thinking-modes-contradiction-reask-and-interactive-mode-guard.md`, `ai/issues/open/define-shapes-for-unstructured-workflow-items.md`, `ai/issues/open/triage-features-docs-and-slides.md`, and `ai/plans/triage-features-docs-and-slides.md`, then verify a clean tree and matching baseline path list.
- **Branch**: `docs/triage-features-docs-and-slides` (move `ai/issues/open/triage-features-docs-and-slides.md` to `ai/issues/in-progress/triage-features-docs-and-slides.md` on branch start).
- **Ticket close & checkpoint on branch**: run implementation peer review (`PROCEDURE RUN-PEER-REVIEW`) until `APPROVED`, attach this plan under `## Implementation Plan` in the ticket, replace the active plan link with `Plan attached below.`, delete `ai/plans/triage-features-docs-and-slides.md`, move the ticket to `ai/issues/closed/triage-features-docs-and-slides.md`, confirm `ai/knowledge/` current, run `PROCEDURE WRITE-CHECKPOINT` on the branch, and commit on `docs/triage-features-docs-and-slides`.
- **Terminal gate & ship**: confirm `docs/triage-features-docs-and-slides` is >= 1 commit ahead of `master` and working tree is clean; squash-merge `docs/triage-features-docs-and-slides` to `master`; delete `docs/triage-features-docs-and-slides`; push `master` to `origin` (no tag, no release); verify post-merge `validate-protocol.sh`, `audit-slides.sh`, and `tests/run-all.sh`.
- **Evidence recorded at close**: `audit-slides.sh` (`0` overflow), `markdownlint-cli2` (`0`), `validate-protocol.sh` (`8/8`), `tests/run-all.sh` (`38/38`), implementation `review-NN` `APPROVED`, and clean post-merge `master`.
