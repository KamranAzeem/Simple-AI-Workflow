Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Add pipeline impact, caller blast radius, testing, and security/compliance waiver tracking to peer review

Description:

## Problem

`ai-policy-code-review.md` and `ai/procedures/run-peer-review.md` check the touched files and seven review dimensions, but miss CI/CD pipeline impact, cross-file caller blast radius, a dedicated Testing dimension, PR metadata/conflict checks, and a clear path for flagging and documenting user-approved security or compliance waivers (such as POC/test exemptions or accepted production risks).

## Scope

- **CI/CD and pipeline impact check**: in PR and branch reviews, inspect live CI check runs via configured provider CLIs (`gh`, `glab`, `az`, etc.) when available, and evaluate whether modified scripts, paths, permissions, environment variables, or workflow files (`.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Dockerfile`, test runners) will pass or break pipelines.
- **Cross-file caller and consumer blast radius**: extend `Scope Discipline` beyond the touched file to search untouched files for callers, imports, schemas, configs, and tests referencing modified symbols or paths.
- **Testing dimension and PR metadata checks**: add a `Testing` dimension (missing tests for new or fixed behavior, weakened/skipped assertions, unrun suites), and update `run-peer-review.md` to check PR descriptions against linked ticket acceptance criteria, merge conflicts, and existing review threads via host CLIs.
- **Security and compliance check plus waiver documentation**: explicitly check PRs/MRs and implementation plans for security and `## Required Compliance` violations (`ai-customization.md`); when a violation is found and the user chooses to skip or accept the risk (for example on a small/POC/test project, or an accepted risk on a production project), flag the risk clearly and record the user's explicit decision (project context, waived rule, rationale, date, and follow-up/expiry) in the review report, ticket, or Project Knowledge rather than waiving silently.
- Update `ai-policy-code-review.md`, `ai/procedures/run-peer-review.md`, `design-docs/protocol-decisions.md`, tests, and docs during implementation.

## Acceptance criteria

- `ai-policy-code-review.md` and `ai/procedures/run-peer-review.md` require CI/pipeline impact evaluation, cross-file caller/consumer blast-radius search, a Testing dimension, PR metadata/conflict inspection, and security/compliance checks with explicit user-decision documentation for POC or production waivers.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan attached below. Implemented on `feature/peer-review-pipeline-blast-radius-and-testing-gaps`; `review-11` (`CHANGES REQUESTED`) and `review-12` (`APPROVED`). Ready for squash merge and `v7.16.0` release.

## Implementation Plan

# Plan: Peer review pipeline impact, caller blast radius, testing, and waiver tracking

## Goal

Close the four substantive gaps in [ai-policy-code-review.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-code-review.md) and [run-peer-review.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/run-peer-review.md) without changing `AGENTS.md`: CI/CD pipeline impact checks, cross-file caller/consumer blast-radius search, a dedicated `Testing` review dimension plus PR metadata/conflict/thread checks via provider CLIs (`gh`, `glab`, `az`), and explicit security/compliance waiver tracking (`## Accepted Risks / Waivers`) when a user approves a POC/test exemption or production accepted risk.

## Evidence

- [peer-review-pipeline-blast-radius-and-testing-gaps.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/issues/open/peer-review-pipeline-blast-radius-and-testing-gaps.md): defines scope and acceptance criteria (`P2`, `M`).
- [ai-policy-code-review.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-code-review.md): currently has 5 `Scope Discipline` items (diff, touched file, live state, telemetry, `Not Checked`), 7 `Review Dimensions` (no `Testing` dimension, no CI/pipeline or caller blast-radius check), and `# Peer Review Report` without `## Accepted Risks / Waivers`.
- [run-peer-review.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/run-peer-review.md): `STEP-RESOLVE-PR` only runs `git fetch --all --prune` and git diff; it does not query configured host CLIs (`gh`, `glab`, `az`) for PR metadata, linked ticket acceptance criteria, merge conflicts, live CI check runs, or existing review threads.
- [test-issue-policy.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-issue-policy.sh): asserts exact anchors on `ai-policy-code-review.md` (`### Blocking Review Gate`, `- **Minor**: fix before approval.`, `diff scope`, `reviewed-file scope`, `ticket scope`, etc.) that must be preserved verbatim.
- [validate-protocol.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/support-files/validate-protocol.sh): asserts `# PROCEDURE RUN-PEER-REVIEW: When the user says "peer review"` in `run-peer-review.md`.
- [test-docs-audit.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-docs-audit.sh) and [test-readme-shape.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-readme-shape.sh): check live counts in `docs/simple-ai-workflow-slides.md` (`39 tests` after adding `tests/test-peer-review-policy.sh`), `README.md` announcement banner (`docs/announcements/v7.16.0.md`), and `ADR-INDEX` sync in `design-docs/protocol-decisions.md`.

## Depth

Light plan (`Context` plus `Acceptance Criteria`) per `ai-policy-issue-management.md` for an `M` (`P2`) ticket.

## Context

Under Autopilot mode (user unavailable during grilling), the following pragmatic design choices govern this plan:

- **Provider CLIs with git fallback**: `STEP-RESOLVE-PR` queries available configured provider CLIs (`gh`, `glab`, `az`, or a CLI in **User AI Settings Directory**) read-only for PR description, linked ticket AC, merge conflict status, live CI checks, and existing review threads; when no authenticated CLI is present or for a local branch review, it proceeds with `git` + static pipeline inspection and records live items under `## Not Checked`.
- **Pipeline impact scope and severity**: evaluate CI/CD configs (`.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Dockerfile`, build/test runner files) and modified scripts, paths, permissions (`chmod +x`), environment variables, or test selectors invoked by them; classify a broken core build/release gate as `Critical` and a broken CI config/selector/non-core job as `Major`.
- **Caller and consumer blast radius**: extend `## Scope Discipline` to require searching untouched repository files (callers, imports, schemas, configs, docs, tests) for direct references whenever a symbol, contract, path, or config key changes, noting external consumers under `## Not Checked`.
- **Testing dimension**: add dimension `8. **Testing**` covering missing tests for new or fixed behavior, weakened/skipped assertions, non-deterministic/unmocked external boundaries, and unrun suites.
- **Security and compliance waiver tracking**: never silently waive a `Security` or `## Required Compliance` violation on small/POC/test or production projects. Flag the violation clearly; if the user explicitly decides to accept or defer the risk, record it in a new `## Accepted Risks / Waivers` section (`None.` when empty) in `# Peer Review Report` with project context (POC/test vs production), waived rule/control, rationale, date, and follow-up/expiry, plus a durable record in `ai/knowledge/` (or the ticket/plan `## Risks and Rollback`).

## Decisions (ADR)

Add one dated decision entry to `design-docs/protocol-decisions.md` (and mirror it in `ADR-INDEX`):

- **2026-12-08: Peer review checks pipeline impact, caller blast radius, testing, and explicit waivers**
  - Extends `ai-policy-code-review.md` (`## Scope Discipline`, `## Review Dimensions`, `### Blocking Review Gate`, and `# Peer Review Report`) and `ai/procedures/run-peer-review.md` (`STEP-RESOLVE-PR`, `STEP-SCAN-SCOPE`, `STEP-WRITE-REVIEW-REPORT`) without modifying `AGENTS.md` or triggers.
  - Preserves all existing `### Blocking Review Gate` anchors tested by `tests/test-issue-policy.sh` and obeys `ai-policy-meta.md` authoring rules across all touched sections.
  - Ships as `v7.16.0` (MINOR) because it adds normative peer-review checks and changes `# Peer Review Report` structure.

## Deltas

- `ai/policies/ai-policy-code-review.md`:
  - Update `## Scope Discipline: Do Not Narrow to the Diff`: add direct-reference caller/consumer/config/test blast-radius search (item 3) and CI/CD pipeline impact check across workflow/container/runner definitions and referenced scripts/paths/permissions (item 4), keeping existing live-state, telemetry, and `Not Checked` rules.
  - Update `## Review Dimensions`: expand `1. **Security**` to explicitly cover `## Required Compliance` checks and prohibit silent POC/small-project exemptions; add `8. **Testing**` (missing tests, weakened/skipped assertions, determinism/mocking, unrun suites).
  - Update `### Blocking Review Gate`: keep all existing anchors verbatim, and add explicit waiver handling (a security or compliance finding stays blocking until resolved or explicitly waived by the user with an entry recorded under `## Accepted Risks / Waivers` and a durable `ai/knowledge/` or ticket/plan risk record).
  - Update `## Report Format`: add `## Accepted Risks / Waivers` (`None.` when empty) between `## Suggestions` and `## Not Checked`, specifying the required fields (`project context`, `waived rule/control`, `rationale`, `date`, `follow-up/expiry`).
  - Keep all touched sections compliant with `ai-policy-meta.md` (`### Normative Language`, `### Rule Structure`).
- `ai/procedures/run-peer-review.md`:
  - Update `STEP-RESOLVE-PR`: query available configured provider CLIs (`gh`, `glab`, `az`, or **User AI Settings Directory** CLI) read-only for PR description/linked ticket AC, merge conflict status, live CI check runs, and existing review threads; fall back cleanly to `git` + `## Not Checked` when no authenticated CLI is available.
  - Update `STEP-SCAN-SCOPE`: include caller/consumer blast-radius search, CI/pipeline impact check (and `Critical`/`Major` classification on breaks), `Testing` dimension verification, and `Security`/`## Required Compliance` check.
  - Update `STEP-WRITE-REVIEW-REPORT`: require recording any user-approved POC/production waiver in `## Accepted Risks / Waivers` (`None.` otherwise) and persisting durable waivers to `ai/knowledge/` (or ticket/plan risks).
- `tests/test-peer-review-policy.sh` (`100755`): new fixture verifying policy/procedure authoring validation, presence of pipeline-impact, caller blast-radius, `Testing` dimension, provider CLI metadata/checks/threads instructions, `## Accepted Risks / Waivers` report template, preserved blocking-gate anchors, and a `PATH`-isolated mock `gh` PR metadata/CI/threads read-only probe plus missing-CLI fallback.
- `design-docs/protocol-decisions.md`: append `2026-12-08` ADR and `ADR-INDEX` line.
- `docs/workflow-guide.md`: update `## 12. Peer Review Mode` (`How it works` and `Report structure`) with pipeline impact, caller blast radius, `Testing` dimension, provider CLI PR checks, and `Accepted Risks / Waivers`.
- `docs/simple-ai-workflow-slides.md` and `docs/slides/simple-ai-workflow-slides.html`: update `38 tests` -> `39 tests` and rebuild HTML (`support-files/build-slides-html.sh`).
- `docs/announcements/v7.16.0.md` and `README.md`: add `v7.16.0` release announcement (in first-person voice, outbound-scrubbed), update `README.md` top banner and `### Quality` summary (`<= 250` lines), and update the bottom trigger-count version label from `v7.15.0` to `v7.16.0`.
- `tests/test-docs-audit.sh` and `tests/test-readme-shape.sh`: update `v7.15.0` banner assertion to `v7.16.0` and assert `docs/announcements/v7.16.0.md` exists and records its release URL.
- `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`: update the `ai-policy-code-review.md` summary line (pipeline impact, caller blast radius, `Testing`, and waiver tracking) and add `tests/test-peer-review-policy.sh` in `### Plan-quality surface`.

## Acceptance Criteria

1. **AC-1 (Pipeline impact check)**: `ai-policy-code-review.md` and `run-peer-review.md` require checking CI/CD configs (`.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Dockerfile`, test runners) and referenced scripts/paths/permissions/env vars plus live CI check runs via provider CLIs when available.
   - *Behavioral assertion*: `tests/test-peer-review-policy.sh` fails if `.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Dockerfile`, or live CI check-run guidance is missing from the policy or procedure.
2. **AC-2 (Cross-file caller and consumer blast radius)**: `ai-policy-code-review.md` (`Scope Discipline`) and `run-peer-review.md` require searching untouched files for callers, imports, schemas, configs, docs, and tests referencing changed symbols/paths/contracts.
   - *Behavioral assertion*: `tests/test-peer-review-policy.sh` fails if caller/consumer blast-radius search across untouched files is absent.
3. **AC-3 (Testing dimension and PR metadata checks)**: `ai-policy-code-review.md` defines `8. **Testing**`, and `run-peer-review.md` inspects PR descriptions against linked ticket acceptance criteria, merge conflicts, and existing review threads via `gh`/`glab`/`az` with read-only fallback.
   - *Behavioral assertion*: `tests/test-peer-review-policy.sh` exercises a `PATH`-isolated mock `gh` CLI returning PR metadata, check rollup, and review threads and confirms missing-CLI fallback does not error.
4. **AC-4 (Security/compliance check and explicit waiver tracking)**: `ai-policy-code-review.md` and `run-peer-review.md` prohibit silent POC/small-project exemptions and require recording user-approved waivers in `## Accepted Risks / Waivers` (`None.` when empty) with context, waived rule, rationale, date, and follow-up/expiry plus a durable record.
   - *Behavioral assertion*: `tests/test-peer-review-policy.sh` verifies `## Accepted Risks / Waivers` is present in the `# Peer Review Report` template, requires the five fields, and validates a sample report without tables.
5. **AC-5 (Protocol, lint, slides, and test suite integrity)**: existing blocking-gate anchors (`test-issue-policy.sh`), policy authoring rules, docs/README audits, slide overflow (`audit-slides.sh`), markdownlint, and full suite (`tests/run-all.sh`) pass.
   - *Behavioral assertion*: `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, `support-files/audit-slides.sh`, and `bash tests/run-all.sh` all exit `0`.

## Verification

- `bash support-files/validate-protocol.sh` (expect `8/8` pass)
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-code-review.md ai/procedures/run-peer-review.md` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect `0` conflicts)
- `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md` (expect `modules=46|policies=27|procedures=19|triggers=64|conflicts=0|errors=0`)
- `npx markdownlint-cli2` (expect `0` errors)
- `bash support-files/audit-slides.sh` (expect `0` overflow)
- `bash tests/test-peer-review-policy.sh` (expect exit `0`)
- `bash tests/run-all.sh` (expect `PASSED: 39 test scripts`)

## Peer Review Log

- Round 1 (`2026-12-08_14-51_review-09.md`): **CHANGES REQUESTED** (1 Minor: update `README.md` bottom `v7.15.0` label to `v7.16.0` and update `ai-policy-code-review.md` summary in skeleton map). Fixed in plan.
- Round 2 (`2026-12-08_14-52_review-10.md`): **APPROVED**.

## Risks and Rollback

- **Risk**: Modifying `ai-policy-code-review.md` could break exact string assertions in `tests/test-issue-policy.sh` or violate `ai-policy-meta.md` bullet rules on touched sections.
  - **Mitigation**: preserve every existing blocking-gate anchor verbatim and run `validate-policy-authoring.sh` + `tests/test-issue-policy.sh` before review.
- **Risk**: Adding `## Accepted Risks / Waivers` to `# Peer Review Report` changes the template for future reviews.
  - **Mitigation**: require `None.` when empty (matching `Critical`, `Major`, `Minor`, `Not Checked`), keeping historical reports untouched.
- **Rollback**: all changes sit on `feature/peer-review-pipeline-blast-radius-and-testing-gaps` prior to squash merge; revert the single squash commit on `master` if post-merge rollback is needed.

## Close Sequence

- **Repo**: `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Baseline chore commit (on `master` before opening feature branch)**: `ai/daily-checkpoints/2026-12-08.md`, `ai/state/progress.md`, `ai/issues/open/reduce-repair-state-and-knowledge-time-and-token-cost.md`, `ai/issues/open/peer-review-pipeline-blast-radius-and-testing-gaps.md`, `ai/plans/peer-review-pipeline-blast-radius-and-testing-gaps.md`
- **Feature branch**: `feature/peer-review-pipeline-blast-radius-and-testing-gaps`
- **Merge mode**: `direct` (squash merge to `master`, delete feature branch, push `master`)
- **Ticket**: move `ai/issues/open/peer-review-pipeline-blast-radius-and-testing-gaps.md` -> `in-progress/` -> `closed/` with `## Implementation Plan` attached and plan file deleted on the branch before squash merge
- **Release**: `v7.16.0` (MINOR) annotated tag on `master` after squash merge, push tag, publish GitHub Release `v7.16.0` after outbound scrub check
- **Checkpoint**: run `PROCEDURE WRITE-CHECKPOINT` on the feature branch before the branch commit (also updating `ai/state/next-steps.md` to link `ai/issues/open/reduce-repair-state-and-knowledge-time-and-token-cost.md`)
- **Evidence**: `validate-protocol.sh` `8/8`, `validate-policy-authoring.sh` exit `0`, `markdownlint-cli2` `0` issues, `audit-slides.sh` `0` overflow, `tests/run-all.sh` `39/39`
