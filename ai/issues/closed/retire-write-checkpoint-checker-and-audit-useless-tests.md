Reported: 2026-12-22
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Retire `tests/test-write-checkpoint-artifacts.sh` and audit other low-value tests and scripts for retirement

Description:

Problem: `tests/test-write-checkpoint-artifacts.sh` (a dev-only pilot from `2026-12-10`) adds ceremony and maintenance overhead for trivial state-file and `next-steps.md` edits. `support-files/validate-protocol.sh` already checks canonical state-file headers and the daily-checkpoint H1 heading. Other tests or scripts under `tests/` and `support-files/` may similarly provide low value relative to their maintenance cost.

Goal: retire `tests/test-write-checkpoint-artifacts.sh` and its spec/rule/references, then audit the remaining scripts under `tests/` and `support-files/` with the user to identify and retire any other low-value or redundant checks.

Known references to `test-write-checkpoint-artifacts.sh`:

- `tests/test-write-checkpoint-artifacts.sh`
- `design-docs/specs/write-checkpoint-artifacts.md`
- `ai-customization.md` (`Rule: WRITE-CHECKPOINT artifacts are checked mechanically`)
- `docs/protocol-validation-system.md`
- `design-docs/protocol-decisions.md` (move its ADR to `design-docs/protocol-decisions-archive.md`)

Acceptance criteria:

- `tests/test-write-checkpoint-artifacts.sh`, `design-docs/specs/write-checkpoint-artifacts.md`, and the rule in `ai-customization.md` are removed; `docs/protocol-validation-system.md` is updated; the retired ADR is moved to `design-docs/protocol-decisions-archive.md` with `ADR-INDEX` in sync.
- An inventory of remaining scripts under `tests/` and `support-files/` is reviewed with the user, and every approved retirement is completed.
- `support-files/validate-protocol.sh`, `tests/test-docs-links.sh`, and `tests/run-all.sh` pass.

Evidence: owner decision on `2026-12-22` after running `tests/test-write-checkpoint-artifacts.sh` on a simple `next-steps.md` cleanup.

---
2026-12-22
Plan attached below.

## Implementation Plan

# Plan: Retire low-value tests, `test-write-checkpoint-artifacts.sh`, and `index-protocol.sh`

Max review rounds: 3

## Goal

Retire `tests/test-write-checkpoint-artifacts.sh` (1,409 lines), `support-files/index-protocol.sh` (157 lines) with its contract, `16` pure markdown-grep per-policy fixture tests (~2,700 lines), and `3` unused fixture directories (`tests/outbound-content-scrub/`, `tests/handoff/`, `tests/team-alpha/`). Keep the `18` focused behavioral, boundary, shape, link, and validator test scripts plus `sync-agents-md.{sh,ps1}`, `backup-ai.{sh,ps1}`, `path-probe.{sh,ps1}`, `validate-protocol.sh`, `validate-policy-authoring.sh`, and the slide-deck maintainer tools.

## Evidence

- `tests/` inventory: `36` `test-*.sh` scripts plus `run-all.sh` and `verify-powershell-scripts.ps1`.
- Largest script in the repo: `tests/test-write-checkpoint-artifacts.sh` (1,409 lines).
- `support-files/index-protocol.sh` (157 lines): wrapper over `validate-policy-authoring.sh --index`; boot no longer uses it (`index-source=builtin`).
- `support-files/path-probe.{sh,ps1}`: called by `ai/procedures/load-context.md`, `ai/procedures/restore-ai.md`, and `support-files/sync-agents-md.sh`; kept as internal helper.
- Reference scan over the `18` kept tests confirmed zero references to `tests/outbound-content-scrub/`, `tests/handoff/`, `tests/team-alpha/`, `index-protocol.sh`, or `test-write-checkpoint-artifacts.sh`.
- `tests/run-all.sh` has one special case for `test-knowledge-repair-fixture.sh --all` to remove.
- Live references to `index-protocol` / `test-write-checkpoint-artifacts` found in: `ai-customization.md`, `ai/procedures/load-context.md`, `support-files/README.md`, `support-files/validate-policy-authoring.sh`, `docs/custom-policy-howto.md`, `docs/protocol-validation-system.md`, `docs/workflow-guide.md`, and `design-docs/protocol-decisions.md`.
- Note: `tests/test-support-files-helper-classification.sh` checks `support-files/README.md` listing of every `support-files/*.sh` script; deleting `index-protocol.sh` and removing its README entry stays consistent with that test.
- Codebase map: `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` (`Last examined: 2026-12-14`) is changed since later releases, read-only warning only; no map rebuild in this ticket.
- Closing impact read: no unrelated callers of any retired test or `index-protocol.sh` found outside historical closed tickets, review reports, and daily checkpoints (which are left untouched).

## Depth

`M` ticket (Context plus Acceptance Criteria; no HLD/LLD required).

## Context

Maintainer test scripts had grown to `36` files, including a `1,409`-line checkpoint-artifact pilot checker and `16` per-policy fixtures that mostly grep markdown files for headings, triggers, and phrases already checked by `validate-protocol.sh`, `validate-policy-authoring.sh --triggers`, and peer review. `index-protocol.sh` was also superseded when boot switched to `index-source=builtin`.

## Decisions (ADR)

- **Retire `tests/test-write-checkpoint-artifacts.sh`**: delete script, `design-docs/specs/write-checkpoint-artifacts.md`, and `### Rule: WRITE-CHECKPOINT artifacts are checked mechanically` in `ai-customization.md`. Archive its `2026-12-10` ADR.
- **Retire `support-files/index-protocol.sh`**: delete script, `support-files/index-protocol-contract.md`, and `tests/test-protocol-index.sh`, and drop live references.
- **Keep `support-files/path-probe.{sh,ps1}`**: internal helper invoked by `load-context.md`, `restore-ai.md`, and `sync-agents-md.sh`.
- **Retire `16` pure markdown-grep / per-policy tests**: `test-azure-exercises.sh`, `test-codebase-examination.sh`, `test-create-handoff.sh`, `test-customization-presets.sh`, `test-documentation-policy.sh`, `test-housekeeping-policy.sh`, `test-issue-policy.sh`, `test-knowledge-repair-fixture.sh`, `test-outbound-content-scrub.sh`, `test-peer-review-policy.sh`, `test-restore-ai.sh`, `test-skills-index.sh`, `test-team-knowledge.sh`, `test-triage-issues.sh`, `test-triage-prs.sh`, `test-user-settings-repair-fixture.sh`.
- **Delete `3` unused fixture directories**: `tests/outbound-content-scrub/`, `tests/handoff/`, `tests/team-alpha/`.
- **Keep `18` focused scripts**: `test-sync-agents-md.sh`, `test-sync-init.sh`, `test-backup-ai.sh`, `test-path-probe.sh`, `test-scope-migration.sh`, `test-config-resolution.sh`, `test-docs-links.sh`, `test-docs-audit.sh`, `test-agents-md-shape.sh`, `test-common-boundary.sh`, `test-common-prose-shape.sh`, `test-load-context-boot.sh`, `test-policy-load-paths.sh`, `test-policy-shape.sh`, `test-protocol-references.sh`, `test-state-file-budget.sh`, `test-support-files-helper-classification.sh`, `test-trigger-rules.sh` (plus `run-all.sh` and `verify-powershell-scripts.ps1`).
- **No release tag**: maintainer/dev cleanup only.

## Deltas

- **Delete `18` test scripts**: `test-write-checkpoint-artifacts.sh`, `test-protocol-index.sh`, plus the `16` per-policy scripts listed in Decisions.
- **Delete `3` unused fixture dirs**: `tests/outbound-content-scrub/`, `tests/handoff/`, `tests/team-alpha/`.
- **Delete `3` retired tooling/spec files**: `support-files/index-protocol.sh`, `support-files/index-protocol-contract.md`, `design-docs/specs/write-checkpoint-artifacts.md`.
- **Edit `tests/run-all.sh`**: remove the `test-knowledge-repair-fixture.sh --all` branch so the runner simply executes each `tests/test-*.sh`.
- **Edit `ai-customization.md`**: remove `### Rule: WRITE-CHECKPOINT artifacts are checked mechanically`.
- **Edit `ai/procedures/load-context.md`**: remove the single bullet naming `support-files/index-protocol.sh`.
- **Edit `support-files/validate-policy-authoring.sh`**: remove `or use index-protocol.sh` from the fallback stderr line.
- **Edit `support-files/README.md`**: remove `index-protocol.sh` from the Maintainer tools bullet list and remove `## Optional protocol index tool`.
- **Edit `docs/custom-policy-howto.md`, `docs/workflow-guide.md`, and `docs/protocol-validation-system.md`**: remove live mentions of `support-files/index-protocol.sh`, `tests/test-write-checkpoint-artifacts.sh`, `tests/test-protocol-index.sh` (line 64), and the `14` retired per-policy test bullets in `docs/protocol-validation-system.md`.
- **Edit `design-docs/protocol-decisions.md` and `design-docs/protocol-decisions-archive.md`**: remove the `2026-12-10` ADR stub (already archived as `(full original)`), move `2026-11-19: The boot builds its own index and the helper is optional` into `protocol-decisions-archive.md`, and add one terse retirement ADR plus matching `ADR-INDEX` line.

## Peer Review Log

- Round 1 of 3: `CHANGES REQUESTED` (1 Major: 15 retired-test bullets in `docs/protocol-validation-system.md`; 2 Minor: `2026-12-10` ADR already archived as `(full original)`, and `## Verification` missing `ls`/`grep`). All 3 fixed before Round 2.
- Round 2 of 3: `APPROVED` (all findings resolved; no new Critical/Major findings).

## Close Sequence

- **Repo**: `KamranAzeem/Simple-AI-Workflow`
- **Base ref**: `master`
- **Branch**: `feature/retire-low-value-tests-and-index-protocol`
- **Merge mode**: `direct` (squash-merge to `master`, delete branch, push)
- **Release**: none (no tag, no announcement)
