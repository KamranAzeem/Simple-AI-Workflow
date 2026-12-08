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
Plan drafted at `ai/plans/peer-review-pipeline-blast-radius-and-testing-gaps.md`.
