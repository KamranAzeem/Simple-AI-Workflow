Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: P2
Size: M
Label:
URL:
Blocked by:
Summary: Support nested multi-repo codebase-maps directory and knowledge exemptions

Description:

## Problem

In multi-repo or architect workspaces with nested repositories across multiple directory levels (for example `docs/.git`, `infrastructure/docs/.git`, and `infrastructure/container-images/postgres/.git`), the flat `ai/knowledge/codebase-skeleton-map-<repo>.md` naming rule causes three failures:

1. **Leaf-name collisions**: sibling nested repositories with the same leaf folder name (`docs` vs `infrastructure/docs`) overwrite each other.
2. **Six-segment filename cap**: flattening deep directory paths into the filename exceeds the six-segment limit in `ai-policy-knowledge.md`.
3. **Knowledge-repair collisions**: dozens of per-repo maps directly in `ai/knowledge/` trip the 50-file lesson-store threshold, and `repair knowledge files` merges files under 3,000 bytes into neighbors.

## Scope

- **Nested `codebase-maps/` layout (`ai-policy-codebase-examination.md`, `examine-codebase.md`)**: keep `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`) for single-repo projects; for multi-repo or architect workspaces with nested `.git` repositories, keep one workspace overview (`ai/knowledge/codebase-skeleton-map-<workspace>.md`) and store per-repo maps at `ai/knowledge/codebase-maps/<relative-repo-path>.md`, supporting `"codebase refresh <repo-or-path>"`.
- **Knowledge store exemptions (`ai-policy-knowledge.md`, `repair-knowledge-files.md`, `write-checkpoint.md`)**: exclude `ai/knowledge/codebase-maps/` from the 50-file lesson-store review threshold count, exempt `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` from the `<3,000`-byte merge rule, and permit mirrored nested paths under `codebase-maps/` without tripping the six-segment rule.
- **Triage and issue-management lookups (`ai-policy-triage.md`, `triage-prs.md`, `triage-issues.md`, `ai-policy-issue-management.md`)**: check both `codebase-skeleton-map-*.md` and `codebase-maps/**/*.md`.
- **Tests, ADR, docs, slides, and `v7.18.1` release**: update `tests/test-codebase-examination.sh`, `tests/test-knowledge-repair-fixture.sh`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, `design-docs/protocol-decisions.md`, `docs/codebase-examination-guide.md`, `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md` + HTML, `docs/announcements/v7.18.1.md`, and `README.md`.

## Acceptance criteria

- `ai-policy-codebase-examination.md`, `examine-codebase.md`, `ai-policy-knowledge.md`, `repair-knowledge-files.md`, `write-checkpoint.md`, triage modules, and `ai-policy-issue-management.md` implement collision-free `ai/knowledge/codebase-maps/<relative-repo-path>.md` storage and knowledge-repair exemptions without modifying `AGENTS.md`.
- `tests/test-codebase-examination.sh`, `tests/test-knowledge-repair-fixture.sh --all`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `support-files/audit-slides.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan attached below. Implemented on `feature/codebase-maps-nested-multirepo-support`; `review-22` (`APPROVED`). Ready for squash merge and `v7.18.1` release.

## Implementation Plan

# Plan: Nested multi-repo codebase-maps layout and knowledge exemptions

## Goal

Extend [ai-policy-codebase-examination.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-codebase-examination.md), [examine-codebase.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/examine-codebase.md), [ai-policy-knowledge.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-knowledge.md), [repair-knowledge-files.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/repair-knowledge-files.md), [write-checkpoint.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/write-checkpoint.md), and triage/issue-management lookups without modifying `AGENTS.md` so multi-repo and architect workspaces store collision-free per-repo maps under `ai/knowledge/codebase-maps/<relative-repo-path>.md` (exempt from the 50-file threshold, `<3,000`-byte merge, and six-segment filename cap) while single-repo roots keep `ai/knowledge/codebase-skeleton-map-<repo>.md`.

## Evidence

- [codebase-maps-nested-multirepo-support.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/issues/open/codebase-maps-nested-multirepo-support.md): documents the three nested multi-repo edge cases (`P2`, `M`, `v7.18.1` `PATCH`).
- [ai-policy-codebase-examination.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-codebase-examination.md): currently mandates flat `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`), which collides on nested leaf names (`docs` vs `infrastructure/docs`) and exceeds six filename segments on flattened multi-level paths.
- [ai-policy-knowledge.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-knowledge.md) and [repair-knowledge-files.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/repair-knowledge-files.md): enforce the 50-file store threshold, `<3,000`-byte merge rule, and six-segment naming rule across `ai/knowledge/`, currently exempting `issue-template.md` and `tickets/` (`*/tickets/*` in [test-knowledge-repair-fixture.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-knowledge-repair-fixture.sh)), not `codebase-maps/`.
- [load-context.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/load-context.md): `STEP-KNOWLEDGE-INDEXING` already scans `ai/knowledge/` including subdirectories (`16 KB` bound), so `ai/knowledge/codebase-maps/` is indexed at boot with zero `AGENTS.md` changes.
- [triage-prs.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/triage-prs.md), [triage-issues.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/triage-issues.md), [ai-policy-triage.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-triage.md), and [ai-policy-issue-management.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-issue-management.md): reference `codebase-skeleton-map-*.md` or `codebase skeleton map` and need to include `codebase-maps/**/*.md`.
- [test-docs-audit.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-docs-audit.sh) and [test-readme-shape.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-readme-shape.sh): pin `README.md` announcement banner (`v7.18.1`) and `ADR-INDEX` sync in [protocol-decisions.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/design-docs/protocol-decisions.md).

## Depth

Light plan (`Context` plus `Acceptance Criteria`) per `ai-policy-issue-management.md` for an `M` (`P2`) ticket.

## Context

The design was proposed and approved by the user for `v7.18.1` (`PATCH`):

- **Single-repo root**: continues to use `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`), keeping [codebase-skeleton-map-simple-ai-workflow.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md) unchanged in place.
- **Nested multi-repo / architect workspace**: stores one top-level workspace overview at `ai/knowledge/codebase-skeleton-map-<workspace>.md` plus per-repo maps mirroring each repository's relative path under `ai/knowledge/codebase-maps/<relative-repo-path>.md` (for example `codebase-maps/docs.md`, `codebase-maps/infrastructure/docs.md`, `codebase-maps/infrastructure/container-images/postgres.md`).
- **Refresh targeting**: `"codebase refresh <repo-or-path>"` updates the matching `codebase-maps/<relative-repo-path>.md` or `codebase-skeleton-map-<repo>.md` in place using the same fixed shape and `<= 15,000`-byte ceiling.
- **Knowledge exemptions**: `ai/knowledge/codebase-maps/` is excluded from the 50-file lesson-store threshold count (both in `write-checkpoint.md` housekeeping and `repair-knowledge-files.md`), `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` are exempt from `<3,000`-byte merging, and nested directories under `codebase-maps/` carry the path hierarchy so leaf filenames stay concise without violating the six-segment rule.

## Decisions (ADR)

Add one dated decision entry to `design-docs/protocol-decisions.md` (and mirror it in `ADR-INDEX`):

- **2026-12-08: Nested multi-repo codebase maps live under ai/knowledge/codebase-maps/ with knowledge exemptions**
  - Extends `ai-policy-codebase-examination.md` and `ai/procedures/examine-codebase.md` so multi-repo and architect workspaces with nested `.git` directories store one workspace overview (`ai/knowledge/codebase-skeleton-map-<workspace>.md`) and collision-free per-repo maps at `ai/knowledge/codebase-maps/<relative-repo-path>.md`, while single-repo roots keep `ai/knowledge/codebase-skeleton-map-<repo>.md` (`AGENTS.md` untouched).
  - Updates `ai-policy-knowledge.md`, `ai/procedures/repair-knowledge-files.md`, and `ai/procedures/write-checkpoint.md` to exclude `codebase-maps/` from the 50-file lesson count and six-segment path flattening, and to exempt `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` from the `<3,000`-byte merge rule.
  - Updates `ai-policy-triage.md`, `triage-prs.md`, `triage-issues.md`, and `ai-policy-issue-management.md` to read both `codebase-skeleton-map-*.md` and `codebase-maps/**/*.md`, updates docs/slides/tests, and ships as `v7.18.1` (`PATCH`).

## Deltas

- `ai/policies/ai-policy-codebase-examination.md`:
  - Update `### Phase 1: Map` and `### Phase 4: Reconcile` to specify: single-repo roots use `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`), while nested multi-repo/architect workspaces use `ai/knowledge/codebase-skeleton-map-<workspace>.md` for the workspace overview and `ai/knowledge/codebase-maps/<relative-repo-path>.md` for each nested repository.
  - Keep all bullets compliant with `ai-policy-meta.md` (`### Rule Structure`, `### Normative Language`).
- `ai/procedures/examine-codebase.md`:
  - Update `STEP-RESOLVE-EXAMINATION-MODE` to resolve either `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`) or `ai/knowledge/codebase-maps/<relative-repo-path>.md` when `"codebase refresh <repo-or-path>"` or `"examine this codebase <repo-or-path>"` targets a nested repository.
- `ai/policies/ai-policy-knowledge.md`:
  - `## Knowledge File Standards` & `### Knowledge Repair Conservation Contract`: exclude `codebase-maps/` from the 50-file lesson-store threshold count, exempt `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` from the `<3,000`-byte merge rule, and permit mirrored relative repository directories under `codebase-maps/` while keeping concise lowercase kebab leaf names (`<= 6` segments on the leaf filename).
- `ai/procedures/repair-knowledge-files.md` & `ai/procedures/write-checkpoint.md`:
  - `repair-knowledge-files.md` (`STEP-AUDIT-KNOWLEDGE`, `STEP-WRITE-KNOWLEDGE-CANDIDATE`, `STEP-VERIFY-KNOWLEDGE-CANDIDATE`): skip `codebase-maps/` in the 50-file count and skip merging `<3,000`-byte `codebase-maps/` and `codebase-skeleton-map-*.md` files.
  - `write-checkpoint.md` (`STEP-HOUSEKEEPING-AND-STALE-SCAN`): clarify that the per-store 50-file count excludes `tickets/`, `issue-template.md`, and `codebase-maps/`.
- `ai/policies/ai-policy-triage.md`, `ai/procedures/triage-prs.md`, `ai/procedures/triage-issues.md`, `ai/policies/ai-policy-issue-management.md`:
  - Check both `codebase-skeleton-map-*.md` and `codebase-maps/**/*.md` during targeted codebase verification.
- `tests/test-codebase-examination.sh` & `tests/test-knowledge-repair-fixture.sh`:
  - `tests/test-codebase-examination.sh`: assert `ai/knowledge/codebase-maps/<relative-repo-path>.md`, workspace overview, and nested collision-free fixture check (`docs.md`, `infrastructure/docs.md`, `infrastructure/container-images/postgres.md`).
  - `tests/test-knowledge-repair-fixture.sh`: exclude `*/codebase-maps/*` and `codebase-skeleton-map-*.md` from `knowledge_count()` and small-file merge simulation, and add assertions verifying a `<3,000`-byte `codebase-maps/` file survives repair unmerged and excluded from the 50-file trigger.
- `design-docs/protocol-decisions.md`: append `2026-12-08` ADR and `ADR-INDEX` line.
- `docs/codebase-examination-guide.md`, `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md` + `docs/slides/simple-ai-workflow-slides.html`, `docs/announcements/v7.18.1.md`, `README.md`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`:
  - Document `ai/knowledge/codebase-maps/<relative-repo-path>.md` for multi-repo architect workspaces in the guide, workflow guide, and slides (`81` slides, `0` overflow), write `v7.18.1` announcement, update `README.md` banner (`v7.18.1`) and bottom label (`v7.18.0` -> `v7.18.1`), and update `test-docs-audit.sh` / `test-readme-shape.sh`.

## Acceptance Criteria

1. **AC-1 (Nested `codebase-maps/` layout and collision-free refresh)**: `ai-policy-codebase-examination.md` and `examine-codebase.md` support `ai/knowledge/codebase-maps/<relative-repo-path>.md` alongside `ai/knowledge/codebase-skeleton-map-<workspace>.md` for nested multi-repo workspaces and refresh a targeted repo in place with zero leaf-name collisions.
   - *Behavioral assertion*: `tests/test-codebase-examination.sh` fails if `codebase-maps/` layout rules are missing or if a simulated nested tree (`docs`, `infrastructure/docs`, `infrastructure/container-images/postgres`) collides.
2. **AC-2 (Knowledge exemptions for `codebase-maps/` and `codebase-skeleton-map-*.md`)**: `ai-policy-knowledge.md`, `repair-knowledge-files.md`, and `write-checkpoint.md` exclude `codebase-maps/` from the 50-file lesson count and exempt `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` from `<3,000`-byte merging.
   - *Behavioral assertion*: `tests/test-knowledge-repair-fixture.sh --all` fails if a `<3,000`-byte `codebase-maps/` entry is merged or counted toward the 50-file store threshold.
3. **AC-3 (Triage and issue-management lookup alignment)**: `ai-policy-triage.md`, `triage-prs.md`, `triage-issues.md`, and `ai-policy-issue-management.md` inspect both `codebase-skeleton-map-*.md` and `codebase-maps/**/*.md`.
   - *Behavioral assertion*: `tests/test-codebase-examination.sh` fails if any of those four modules omits `codebase-maps/`.
4. **AC-4 (Docs, slides, validators, and suite integrity)**: `validate-protocol.sh` (`8/8`), `validate-policy-authoring.sh` (`66` triggers, `0` conflicts), `audit-slides.sh` (`0` overflow), `markdownlint-cli2`, and `tests/run-all.sh` (`40/40`) pass.
   - *Behavioral assertion*: `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh --triggers ...`, `bash support-files/audit-slides.sh`, `markdownlint-cli2`, and `bash tests/run-all.sh` all exit `0`.

## Verification

- `bash tests/test-codebase-examination.sh` (expect exit `0`)
- `bash tests/test-knowledge-repair-fixture.sh --all` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-codebase-examination.md ai/policies/ai-policy-knowledge.md ai/policies/ai-policy-triage.md ai/policies/ai-policy-issue-management.md ai/procedures/examine-codebase.md ai/procedures/repair-knowledge-files.md ai/procedures/write-checkpoint.md ai/procedures/triage-prs.md ai/procedures/triage-issues.md` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect `0` conflicts)
- `bash support-files/validate-protocol.sh` (expect `8/8`)
- `bash support-files/audit-slides.sh` (expect `audited 81 slides; overflow 0`)
- `npx markdownlint-cli2` on changed markdown files (expect `0` issues)
- `bash tests/run-all.sh` (expect `PASSED: 40 test scripts`)

## Peer Review Log

- Round 1 (`2026-12-08_18-26_review-21.md`): **APPROVED**.

## Risks and Rollback

- **Risk**: Modifying `ai-policy-knowledge.md` or `repair-knowledge-files.md` could violate `ai-policy-meta.md` authoring rules or break existing `tests/test-knowledge-repair-fixture.sh` assertions.
  - **Mitigation**: obey single-sentence imperative bullets on touched sections and run `validate-policy-authoring.sh` + `tests/test-knowledge-repair-fixture.sh --all`.
- **Risk**: Triage and docs tests (`test-triage-prs.sh`, `test-triage-issues.sh`, `test-docs-audit.sh`) check existing `codebase-skeleton-map` anchors.
  - **Mitigation**: keep `codebase-skeleton-map-*.md` alongside `codebase-maps/**/*.md` and run `tests/run-all.sh`.
- **Rollback**: all changes live on `feature/codebase-maps-nested-multirepo-support` prior to squash merge; revert the single squash commit on `master` if post-merge rollback is needed.

## Close Sequence

- **Repo**: `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Baseline chore commit (on `master` before opening feature branch)**: `ai/issues/open/codebase-maps-nested-multirepo-support.md`, `ai/plans/codebase-maps-nested-multirepo-support.md`
- **Feature branch**: `feature/codebase-maps-nested-multirepo-support`
- **Merge mode**: `direct` (squash merge to `master`, delete feature branch, push `master`)
- **Ticket**: move `ai/issues/open/codebase-maps-nested-multirepo-support.md` -> `in-progress/` -> `closed/` with `## Implementation Plan` attached and plan file deleted on the branch before squash merge
- **Release**: `v7.18.1` (`PATCH`) annotated tag on `master` after squash merge, push tag, publish GitHub Release `v7.18.1` after outbound scrub check
- **Checkpoint**: run `PROCEDURE WRITE-CHECKPOINT` on the feature branch before the branch commit
- **Evidence**: `test-codebase-examination.sh` exit `0`, `test-knowledge-repair-fixture.sh --all` exit `0`, `validate-policy-authoring.sh` exit `0`, `validate-protocol.sh` `8/8`, `audit-slides.sh` `0` overflow, `markdownlint-cli2` `0` issues, `tests/run-all.sh` `40/40`
