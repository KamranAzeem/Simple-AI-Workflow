Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Add duplicate, codebase-reality, dependency, and provider CLI parity checks to issue management

Description:

## Problem

`ai-policy-issue-management.md` and `ai/procedures/manage-issues.md` do not check for duplicate tickets or already-fixed trunk behavior before filing or planning, lack a structured `Blocked by` / `Blocks` dependency field/check, and leave upstream tracker CLI selection (`gh`, `glab`, `az`, etc.) and local-shadow (`URL:` populated) sync rules underspecified.

## Scope

- **Duplicate and codebase-reality check**: during `STEP-TICKET` and `STEP-PLAN`, scan `ai/issues/open/`, `ai/issues/in-progress/`, and configured upstream trackers for overlapping issues, and run a targeted codebase/trunk check to avoid filing or planning already-resolved work.
- **Dependency tracking**: add optional `Blocked by` / `Blocks` guidance in `ai-policy-issue-management.md` and `ai/knowledge/issue-template.md`, and verify blockers during `STEP-PLAN`.
- **External tracker CLI parity and local/remote drift**: define read/write resolution using configured host CLIs (`gh`, `glab`, `az`, etc.) gated by `STEP-SCRUB-OUTBOUND` and explicit approval, and define how a local ticket with a populated `URL:` stays synchronized when closed or reopened.
- **Minor cleanup**: align `Reporter:` wording in `ai/knowledge/issue-template.md` with `Author Identity and Attribution` in `ai-policy-common.md`.
- Update `ai-policy-issue-management.md`, `ai/procedures/manage-issues.md`, `ai/knowledge/issue-template.md`, `design-docs/protocol-decisions.md`, tests, and docs during implementation.

## Acceptance criteria

- `manage-issues.md` and `ai-policy-issue-management.md` enforce duplicate/trunk-reality checks, dependency checks, configured upstream tracker CLI resolution (`gh`, `glab`, `az`, etc.), and local/external `URL:` sync rules.
- `tests/test-issue-policy.sh`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan drafted at `ai/plans/issue-management-dedup-dependencies-and-tracker-cli.md` (with user decision to keep one-way `Blocked by:` only and drop `Blocks:`).
