Reported: 2026-12-22
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Allow closing unstarted local tickets without opening a feature branch

Description:

Problem: `ai/procedures/manage-issues.md` (`STEP-POST-TICKET`) and `ai/policies/ai-policy-issue-management.md` (`### Work-Item Invariants`) assume every local ticket close accompanies a merged change on a feature branch. Abandoning an unstarted ticket as `Won't fix`, `Duplicate`, or `Obsolete` has no code change, so opening a branch just to move one markdown file to `ai/issues/closed/` is unnecessary ceremony. In ordinary projects where `ai/` is gitignored, moving the file is not even a git operation.

Goal: clarify both files so that closing an unstarted local ticket (with no implementation change) moves the file to `ai/issues/closed/` with a dated disposition note without opening a branch. When `ai/` is tracked in git, leave the move uncommitted on the current branch for the next feature branch to carry (unless the user explicitly approves committing directly on trunk). Keep the existing branch-close rule for tickets closed with a merged change.

Files to update:

- `ai/procedures/manage-issues.md` (`STEP-POST-TICKET`)
- `ai/policies/ai-policy-issue-management.md` (`### Work-Item Invariants` and `### Ticket Content`)
- `tests/test-issue-policy.sh` (only if a structural check covers the close wording)

Acceptance criteria:

- `STEP-POST-TICKET` in `ai/procedures/manage-issues.md` distinguishes closing a ticket with a merged change (branch commit) from closing an unstarted local ticket (`Won't fix`, `Duplicate`, `Obsolete`, moved without a branch).
- `ai/policies/ai-policy-issue-management.md` states the same rule without contradicting the tracked-`ai/` rule or `master`/`main` branch-gating.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, and `tests/test-issue-policy.sh` pass.

Evidence: closing `ai/issues/closed/add-read-only-boot-and-state-size-report.md` as `Won't fix` on 2026-12-22 surfaced the gap when a branch was opened solely for the ticket move.

---
2026-12-22
Plan attached below.

## Implementation Plan

# Plan: Allow closing unstarted local tickets without a branch

Max review rounds: 3

## Goal

Update `ai/procedures/manage-issues.md` and `ai/policies/ai-policy-issue-management.md` so that issue management (`create`, `reopen`, or closing any local ticket with no implementation change) never opens a feature branch. Keep branch-commit closing for tickets closed with a merged implementation change.

## Evidence

- `ai/procedures/manage-issues.md` line 19 (`STEP-POST-TICKET`): currently states *"A close moves a local ticket to `closed/` in the branch commit, or closes the external issue when the merge lands. A reopen moves a local ticket to `open/` on a new branch, or reopens the external issue in its tracker."*
- `ai/policies/ai-policy-issue-management.md` (`### Work-Item Invariants`): currently states *"Close the ticket with the merged change: move a local ticket to `closed/` in the branch commit, and close an external ticket when the merge lands."*
- `ai/policies/ai-policy-issue-management.md` (`### Ticket Content`): states *"File an idea with `IssueType: Idea`; grill it, then continue the normal steps or close it with a dated `Won't fix` note."* without clarifying that no branch is needed.
- `tests/test-issue-policy.sh`: verifies the exact six `STEP-*` names in `manage-issues.md` (`STEP-PLAN`, `STEP-POST-TICKET`, `STEP-REVIEW-PLAN`, `STEP-SCRUB-OUTBOUND`, `STEP-STOP`, `STEP-TICKET`), runs `validate-policy-authoring.sh`, and verifies no markdown tables in either file.
- Codebase map: no map (`S` ticket per `### Evidence Reads`).
- `design-docs/protocol-decisions.md`: 48,049 bytes (`<= 51,200`-byte soft target); one terse ADR entry keeps it under 50 KB.
- Closing impact read: grep over `ai/policies/` and `ai/procedures/` for `in the branch commit`, `on a new branch`, `closed/ in the branch` found only `manage-issues.md` and `ai-policy-issue-management.md`.

## Depth

`S` ticket (Context plus Acceptance Criteria; no HLD/LLD required).

## Context

In this repo, `ai/` is tracked in git; in ordinary user projects, `ai/` is gitignored. Today `manage-issues.md` and `ai-policy-issue-management.md` require a branch for local ticket `close` and `reopen` even when no implementation exists (for example closing `add-read-only-boot-and-state-size-report.md` as `Won't fix` on 2026-12-22).

## Decisions (ADR)

- **Qualifying closes**: any local ticket closed with no implementation change (`Won't fix`, `Duplicate`, `Obsolete`, or any other non-implemented close) moves directly to `ai/issues/closed/` with a dated disposition note and no branch.
- **Reopen parity**: drop the *"on a new branch"* requirement from `reopen` in `STEP-POST-TICKET`; issue management (`create`, `reopen`, non-implemented `close`) never opens a branch.
- **Tracked `ai/` handling**: when `ai/` is tracked in git, leave local ticket moves uncommitted on the current branch for the next feature branch to carry unless the user explicitly approves committing directly on trunk.
- **Merged-change closes unchanged**: tickets closed with an implementation merge still close in the branch commit under `PROCEDURE IMPLEMENT-PLAN`.
- **No release tag**: merge directly to `master` with no version tag or announcement.

## Deltas

- `ai/procedures/manage-issues.md` (`STEP-POST-TICKET`):
  - Distinguish closing a local ticket with a merged implementation change (branch commit) from closing any local ticket with no implementation change (dated disposition note, move to `closed/`, no branch).
  - Remove *"on a new branch"* from local `reopen` (move directly to `open/` without a branch).
  - Note that when `ai/` is tracked in git, leave non-implementation moves uncommitted on the current branch for the next feature branch to carry unless the user explicitly approves committing directly on trunk.
  - Keep all six exact `STEP-*` names unchanged.
- `ai/policies/ai-policy-issue-management.md` (`### Ticket Content` and `### Work-Item Invariants`):
  - In `### Ticket Content`, clarify on the idea-close bullet that closing an unstarted idea as `Won't fix` follows `### Work-Item Invariants` and requires no branch.
  - In `### Work-Item Invariants`, update the close rule so non-implemented local closes and reopens do not open a branch, and leave moves uncommitted for the next feature branch to carry when `ai/` is tracked (unless the user explicitly approves a direct trunk commit).
  - Keep the rule that tickets closed with an implementation change close in the branch commit.
- `design-docs/protocol-decisions.md`:
  - Add one terse ADR entry (`Decision`, `Context`, `Consequences` prose only, no file list or count table) and matching `ADR-INDEX` line recording that issue management (`create`, `reopen`, and non-implemented local `close`) never opens a branch.
- `tests/test-issue-policy.sh`:
  - Add targeted structural assertions checking that `STEP-POST-TICKET` in `manage-issues.md` and `### Work-Item Invariants` in `ai-policy-issue-management.md` cover closing without a branch when there is no implementation change, and that `manage-issues.md` no longer requires a new branch for `reopen`.

## Acceptance Criteria

- `STEP-POST-TICKET` in `ai/procedures/manage-issues.md` distinguishes merged-change closes (branch commit) from local closes with no implementation change (move to `closed/` with no branch), and no longer says `on a new branch` for `reopen`. Proved by structural assertions in `tests/test-issue-policy.sh`.
- `### Work-Item Invariants` in `ai/policies/ai-policy-issue-management.md` states the same rule and tracked-`ai/` handling without contradicting `master`/`main` branch-gating. Proved by structural assertions in `tests/test-issue-policy.sh` and implementation review.
- `design-docs/protocol-decisions.md` includes the new ADR heading and matching `ADR-INDEX` entry. Proved by `bash tests/test-docs-links.sh`.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh` on both edited protocol files, and `bash tests/test-issue-policy.sh` pass. Proved by running them directly.
- Full test suite `bash tests/run-all.sh` passes before merge. Proved by running it on the branch.

## Verification

- `bash support-files/validate-protocol.sh`
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-issue-management.md ai/procedures/manage-issues.md`
- `bash tests/test-issue-policy.sh`
- `bash tests/test-docs-links.sh`
- `bash tests/run-all.sh`

## Peer Review Log

- Round 1 of 3: `CHANGES REQUESTED` (2 Major: omitted `### Ticket Content` delta, omitted checkpoint-before-commit and plan deletion in `## Close Sequence`; 3 Minor: gitignored artifact listed as dirty, line 20 vs 19 citation, ADR prose shape unspecified). All 5 fixed before Round 2.
- Round 2 of 3: `APPROVED` (all 5 findings resolved; no new findings).

## Risks and Rollback

- Low risk: clarifies wording in two protocol files and adds structural test assertions.
- No `AGENTS.md`, trigger, or end-user script changes; downstream projects receive the update on pull.
- Rollback: revert the squash commit on `master`.

## Close Sequence

- **Repo**: `KamranAzeem/Simple-AI-Workflow`
- **Base ref**: `master`
- **Branch**: `feature/allow-closing-unstarted-local-tickets-without-a-branch`
- **Merge mode**: `direct` (squash-merge to `master`, delete branch, push)
- **Ticket**: `ai/issues/open/allow-closing-unstarted-local-tickets-without-a-branch.md` (moved to `ai/issues/closed/` in the branch commit with plan attached under `## Implementation Plan`, then delete `ai/plans/allow-closing-unstarted-local-tickets-without-a-branch.md`)
- **Checkpoint**: run `PROCEDURE WRITE-CHECKPOINT` on the branch before committing (including `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`)
- **Carried dirty `ai/` paths**: `ai/issues/closed/add-read-only-boot-and-state-size-report.md` (and deletion of `ai/issues/open/add-read-only-boot-and-state-size-report.md`)
- **Release**: none (no tag, no announcement)
- **Evidence**: `validate-protocol.sh`, `validate-policy-authoring.sh`, `test-issue-policy.sh`, `test-docs-links.sh`, `tests/run-all.sh`, and `APPROVED` implementation peer review
