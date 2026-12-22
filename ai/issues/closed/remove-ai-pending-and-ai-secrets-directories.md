Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Remove ai/pending and ai/secrets from the workflow directory structure and enforce strict ignore-only handling if ai/secrets exists

Description:

Goal: remove `ai/pending/` and `ai/secrets/` from the workflow's mandatory `ai/` directory structure so neither directory is checked or created during bootstrap or `load context`, while keeping a strict safeguard if a user already has or creates `ai/secrets/`.

Requested behavior:

- Remove `ai/pending/` and `ai/secrets/` from directory creation, structural audits, configuration anchors, and exclusions across `AGENTS.md`, `ai/procedures/load-context.md`, `support-files/validate-protocol.sh`, `ai/policies/ai-policy-common.md`, `docs/`, `docs/slides/diagrams/`, `README.md`, `.gitignore`, `.markdownlint-cli2.jsonc`, and `tests/`.
- Embed an explicit rule in `ai/policies/ai-policy-common.md`: if `ai/secrets/` exists, reading, scanning, indexing, listing, writing, or performing any file or directory operation inside `ai/secrets/` is strictly prohibited.
- Update `load context` (`STEP-PROOF-OF-LOAD` / discovery):
  - If `ai/secrets/` does not exist, say nothing about it (never announce that `ai/secrets/` is missing or absent).
  - If `ai/secrets/` exists, report in the proof of load that `ai/secrets/` was found and will be completely ignored because the AI is prohibited from looking into it.
- Evaluate `support-files/backup-ai.sh` and `support-files/backup-ai.ps1` (`--exclude-secrets`) and related tests/docs to align with the new structure.

Acceptance criteria (to refine during grilling/planning):

- `ai/pending/` and `ai/secrets/` are removed from mandatory directory lists, `mkdir -p` lists, structural checks, and docs/slides/diagrams.
- `ai-policy-common.md` forbids any read, scan, index, write, or other file/directory operation inside `ai/secrets/` when it exists.
- `load-context.md` silently skips `ai/secrets/` when absent and notes ignore-only handling in proof of load when present.
- `validate-protocol.sh`, `validate-policy-authoring.sh`, `audit-slides.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass, with ADR entry in `design-docs/protocol-decisions.md`.

Related: `AGENTS.md`, `ai/policies/ai-policy-common.md`, `ai/procedures/load-context.md`, `support-files/validate-protocol.sh`, `support-files/backup-ai.sh`, `support-files/backup-ai.ps1`, `docs/simple-ai-workflow-slides.md`, `docs/slides/diagrams/src/project-brain.d2`.

## Implementation Plan

# Plan: Remove ai/pending and ai/secrets from mandatory workflow layout (#remove-ai-pending-and-ai-secrets-directories)

Max review rounds: 3

## Goal

Remove `ai/pending/` and `ai/secrets/` from the workflow's mandatory `ai/` directory structure (configuration anchors, structural audits, and `mkdir -p` lists) while keeping `ai/secrets/` explicitly pruned from every boot traversal and enforcing strict ignore-only handling when `ai/secrets/` already exists on disk.

## Evidence

- Ticket: `ai/issues/open/remove-ai-pending-and-ai-secrets-directories.md` (`Improvement/Refactor`, open).
- Map freshness check: `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` (`Last examined: 2026-12-14`) is `changed`; used as an index only.
- Live files read/searched:
  - `AGENTS.md`: lines 55 (`**Project Pending Directory**: \`ai/pending/\``) and 58 (`**Project Secrets Directory**: \`ai/secrets/\``). Removing those two lines drops `AGENTS.md` from 157 to 155 lines.
  - `ai/procedures/load-context.md`: lines 55, 62 (`mkdir -p`), 70, 74 (exclusions), and `STEP-PROOF-OF-LOAD`.
  - `ai/policies/ai-policy-common.md`: line 157 (`Exempt ai/notes/ and ai/pending/ from fixed content shapes for freeform notes and parked items.`). Must keep zero `ai-policy-*.md` filenames, one sentence per bullet, no banned words.
  - `support-files/validate-protocol.sh`: lines 147 (`"Project Pending Directory"`) and 151 (`"Project Secrets Directory"`).
  - `tests/test-common-prose-shape.sh`: line 73 asserts `'ai/pending/'` anchor.
  - `ai/knowledge/scope-vocabulary-and-storage-roots.md`: line 41 lists `ai/notes/` and `ai/pending/`.
  - `docs/workflow-guide.md`: line 568 mentions `ai/notes/` and `ai/pending/`.
  - `.gitignore` and `.markdownlint-cli2.jsonc`: list `ai/secrets/` only (no `ai/pending/` entry); kept per user decision.
  - `support-files/backup-ai.{sh,ps1}`: `--exclude-secrets` / `-ExcludeSecrets` kept per user decision.
  - `docs/slides/diagrams/src/project-brain.d2`: lines 54 and 59 mention `pending/` and `ai/secrets/`; deferred to slide-deck update ticket per user decision.
- Grilling completed (1 round, 4 settled decisions):
  - Keep `--exclude-secrets` / `-ExcludeSecrets` in `backup-ai.{sh,ps1}`.
  - Defer `project-brain.d2` / slide edits to `update-the-slide-deck-with-the-features-delivered-from-v7-12-to-v7-31-1.md`.
  - Keep `ai/secrets/` ignored in `.gitignore` and `.markdownlint-cli2.jsonc` as a safety net (neither lists `ai/pending/`).
  - Release version: `v7.34.0` (MINOR — `AGENTS.md` changes, so downstream projects pull and run `sync-agents-md`).
- `ai-customization.md` rules checked: Protocol Developer Mode applies (ADR entry required); peer review round cap (3 rounds) applies; PowerShell/Windows VM rule does NOT apply (no `.ps1` script changed); checkpoint checker rule applies at checkpoint time.

## Depth

`M` (protocol layout change across `AGENTS.md`, `ai-policy-common.md`, `load-context.md`, `validate-protocol.sh`, one knowledge file, one doc paragraph, one test fixture, and one ADR).

## Context

`ai/pending/` and `ai/secrets/` are currently mandatory directories created and audited on every project. Removing them simplifies the mandatory layout while keeping a strict safeguard: if a user already has or creates `ai/secrets/`, the AI must never read, scan, index, list, write, or perform any operation inside it, and `load context` reports it as ignored only when it exists.

## Decisions (ADR)

- **ADR-1 (Remove both anchors and mandatory creation)**: Remove `Project Pending Directory` and `Project Secrets Directory` from `AGENTS.md`, `support-files/validate-protocol.sh`, and `ai/procedures/load-context.md` (lines 55, 62, 70, 74).
- **ADR-2 (Strict ignore-only rule for `ai/secrets/`, backup exception)**: In `ai/policies/ai-policy-common.md`, drop `ai/pending/` from the freeform exemption line (keeping `ai/notes/`), and add one imperative bullet instructing the AI to leave `ai/secrets/` untouched when it exists and report it ignored in the load-context proof, except when executing `PROCEDURE CREATE-BACKUP`. `ai/procedures/create-backup.md` backs up `ai/` as is with no exclusions (per explicit user decision; `backup-ai.{sh,ps1}` helper flags also stay untouched).
- **ADR-3 (`load-context.md` silent when absent, ignore-only note when present, explicit pruning)**: In `STEP-DISCOVERY`, `STEP-KNOWLEDGE-INDEXING` (`design-docs/` scan), and `STEP-PROOF-OF-LOAD`, keep `ai/secrets/` explicitly pruned from every boot traversal, and check only whether `ai/secrets/` exists without listing or entering it. Say nothing when absent; report `ai/secrets/` found and completely ignored when present.
- **ADR-4 (Keep safety-net ignores and backup flag)**: Leave `.gitignore`, `.markdownlint-cli2.jsonc`, `backup-ai.sh`, and `backup-ai.ps1` unchanged.
- **ADR-5 (Defer slide diagram edit)**: Leave `docs/slides/diagrams/src/project-brain.d2` for `update-the-slide-deck-with-the-features-delivered-from-v7-12-to-v7-31-1.md`.

## Deltas

- `AGENTS.md`: remove `**Project Pending Directory**: \`ai/pending/\`` (line 55) and `**Project Secrets Directory**: \`ai/secrets/\`` (line 58).
- `ai/procedures/load-context.md`: remove **Project Pending Directory** and **Project Secrets Directory** from `STEP-STRUCTURAL-AUDIT` (line 55), `mkdir -p` list (line 62), and `STEP-DISCOVERY` pending exclusion (line 74); keep `ai/secrets/` explicitly pruned from every boot traversal including `STEP-DISCOVERY` and the `design-docs/` scan; add silent-if-absent / ignore-only-if-present check for `ai/secrets/` in `STEP-DISCOVERY` and `STEP-PROOF-OF-LOAD` (never entering or listing it).
- `ai/procedures/create-backup.md`: keep the native backup commands archiving `ai/` as is with no exclusions, noting the authorized exception to the `ai/secrets/` ignore-only rule (updated after user reversal).
- `ai/policies/ai-policy-common.md`: change line 157 to exempt `ai/notes/` only; add one concise imperative bullet instructing the AI to leave `ai/secrets/` untouched when it exists and report it ignored in the load-context proof, except when executing `PROCEDURE CREATE-BACKUP`.
- `support-files/validate-protocol.sh`: remove `"Project Pending Directory"` and `"Project Secrets Directory"` from `CONFIG_KEYS`.
- `tests/test-common-prose-shape.sh`: replace `'ai/pending/'` anchor with `'ai/secrets/'`.
- `tests/test-load-context-boot.sh`: add a targeted check verifying `validate-protocol.sh` accepts `AGENTS.md` without the two removed keys and rejects a fixture `AGENTS.md` missing a remaining key (`Project Notes Directory`).
- `ai/knowledge/scope-vocabulary-and-storage-roots.md`: update line 41 to list `ai/notes/` only (removing `ai/pending/`).
- `docs/workflow-guide.md`: update line 568 to list `ai/notes/` only (removing `ai/pending/`).
- `docs/announcements/v7.34.0.md` and `README.md`: create the `v7.34.0` release announcement (noting `AGENTS.md` changed so downstream projects run `sync-agents-md`) and update the `README.md` banner before merge.
- `design-docs/protocol-decisions.md`: add a terse ADR entry and matching `ADR-INDEX` line (staying under 51,200 bytes).

## Acceptance Criteria

1. `AGENTS.md`, `load-context.md`, and `validate-protocol.sh` no longer list `Project Pending Directory`, `Project Secrets Directory`, or `ai/pending/`/`ai/secrets/` in mandatory directory creation/config lists; `validate-protocol.sh` still rejects a missing remaining key. Proved by `tests/test-agents-md-shape.sh`, `tests/test-load-context-boot.sh`, `validate-protocol.sh`, and implementation peer review.
2. `ai-policy-common.md` instructs leaving `ai/secrets/` untouched when it exists and reporting it ignored in the load-context proof (except `PROCEDURE CREATE-BACKUP`), without naming any `ai-policy-*.md` file, and `create-backup.md` backs up `ai/` as is with the exception noted. Proved by `tests/test-common-boundary.sh`, `tests/test-common-prose-shape.sh`, and implementation peer review.
3. `load-context.md` prunes `ai/secrets/` from every boot traversal (including `design-docs/`), silently skips `ai/secrets/` when absent, and reports ignore-only handling in `STEP-PROOF-OF-LOAD` when present (without entering or listing it). Proved by `validate-policy-authoring.sh` and implementation peer review.
4. `.gitignore`, `.markdownlint-cli2.jsonc`, `backup-ai.{sh,ps1}`, and `project-brain.d2` stay unchanged. Proved by `git diff --stat master...HEAD`.
5. `design-docs/protocol-decisions.md` carries the new ADR heading/body and matching `ADR-INDEX` line and stays under 51,200 bytes. Proved by `tests/test-docs-links.sh`, `wc -c`, and implementation peer review.
6. `docs/announcements/v7.34.0.md` and the `README.md` banner are committed on the branch before merge, and `validate-protocol.sh`, `validate-policy-authoring.sh` on changed protocol files, `markdownlint-cli2` on changed docs, and `tests/run-all.sh` pass. Proved by running them on the feature branch.

## Verification

- `git diff --stat master...HEAD`
- `bash support-files/validate-protocol.sh`
- `bash support-files/validate-policy-authoring.sh AGENTS.md ai/policies/ai-policy-common.md ai/procedures/load-context.md ai/procedures/create-backup.md`
- `bash tests/test-agents-md-shape.sh`
- `bash tests/test-common-boundary.sh`
- `bash tests/test-common-prose-shape.sh`
- `bash tests/test-docs-links.sh`
- `bash tests/run-all.sh`
- `wc -c design-docs/protocol-decisions.md`

## Peer Review Log

- Round 1 of 3: `CHANGES REQUESTED` (1 Critical: `create-backup.md` archived all of `ai/`; 3 Major: prune `ai/secrets/` from every boot traversal including `design-docs/`, add targeted validator test, include `v7.34.0` announcement + README banner on branch). All 4 resolved.
- Round 2 of 3: `CHANGES REQUESTED` (2 Major: clarify in Goal that `ai/secrets/` remains pruned from boot traversals while its anchor is removed; add `ai/procedures/create-backup.md` to the `validate-policy-authoring.sh` command). Both resolved.
- Round 3 of 3: `APPROVED` (no blocking issues).
- Post-review update (2026-12-22): user directed that backup procedures back up `ai/` as is with no exclusions (including `ai/secrets/`). `ai-policy-common.md` authorizes the `PROCEDURE CREATE-BACKUP` exception, and `create-backup.md` states the exception, reason, and authorizing level.

## Risks and Rollback

- **Risk**: `tests/test-load-context-boot.sh` or another fixture may still assert `Project Pending Directory` or `Project Secrets Directory`. Mitigation: `tests/run-all.sh` runs the full suite; fix any assertion tied to the removed dirs.
- **Rollback**: All edits stay on `feature/remove-ai-pending-and-ai-secrets-directories`; abandoning the branch restores `master` untouched.

## Close Sequence

- **Repo**: `KamranAzeem/Simple-AI-Workflow`
- **Base ref**: `master`
- **Branch**: `feature/remove-ai-pending-and-ai-secrets-directories` (created at implementation)
- **Merge mode**: `direct` (squash merge after explicit human approval on `master`)
- **Ticket**: `ai/issues/open/remove-ai-pending-and-ai-secrets-directories.md` (move to `closed/` in branch commit with `## Implementation Plan` attached)
- **Terminal gate**: confirm branch is at least one commit ahead of `master`, tree is clean, checkpoint written and checked with `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`, and all verification checks pass before merge
- **Ship actions (awaiting human approval)**: squash merge to `master`, delete feature branch, push `master`, run post-merge validator, create annotated tag `v7.34.0`, push tag, publish GitHub Release with scrubbed announcement
- **Evidence**: validator 8/8, authoring checks pass, `tests/run-all.sh` pass, plan and implementation peer reviews `APPROVED`, ADR body verified in review, checkpoint checker passes
