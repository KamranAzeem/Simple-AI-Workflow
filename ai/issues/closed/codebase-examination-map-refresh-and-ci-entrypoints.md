Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Add skeleton-map staleness refresh, CI/build entrypoints, and knowledge-limit alignment to codebase examination

Description:

## Problem

`ai-policy-codebase-examination.md` and `ai/procedures/examine-codebase.md` always build a skeleton map from scratch without checking staleness or offering incremental refresh, omit build/test/CI entrypoints from Phase 1 mapping, couple read-only examination tightly to refactoring, and conflict with `ai-policy-knowledge.md` on the 15 KB file limit, Knowledge File Header, and changelog ledgers.

## Scope

- **Staleness detection and incremental refresh**: check whether an existing `codebase-skeleton-map-*.md` in `ai/knowledge/` is stale relative to recent `git log` / live directories and support an incremental map refresh without full rebuilds; evaluate adding a sibling trigger such as `codebase refresh` or `refresh codebase map` on `ai/procedures/examine-codebase.md` (ensuring zero trigger containment against `examine this codebase` and `codebase examination`).
- **Build, test, and CI/CD entrypoints**: include package manifests, test commands/runners, and CI/CD workflow definitions (`.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Makefile`, `Dockerfile`) in Phase 1 mapping.
- **Read-only vs refactor decoupling and knowledge-standard alignment**: cleanly separate read-only codebase mapping/refresh from refactor execution, keep Level 1 signature maps or refactor logs within `ai-policy-knowledge.md` limits (topic splits under 15 KB, canonical Knowledge File Header, or `ai/artifacts/` for transient refactor changelogs).
- Update `ai-policy-codebase-examination.md`, `ai/procedures/examine-codebase.md`, `docs/codebase-examination-guide.md`, `design-docs/protocol-decisions.md`, and tests during implementation.

## Acceptance criteria

- `ai-policy-codebase-examination.md` and `ai/procedures/examine-codebase.md` support map staleness checks, incremental refresh, Phase 1 CI/build/test entrypoints, decoupled read-only mode, and `ai-policy-knowledge.md`-compliant storage.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan attached below. Implemented on `feature/codebase-examination-map-refresh-and-ci-entrypoints`; `review-20` (`APPROVED`). Ready for squash merge and `v7.18.0` release.

## Implementation Plan

# Plan: Codebase examination fixed map, refresh trigger, CI entrypoints, and knowledge alignment

## Goal

Update [ai-policy-codebase-examination.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-codebase-examination.md), [examine-codebase.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/examine-codebase.md), and the project's own map without changing `AGENTS.md` to: (1) add `codebase refresh` and `refresh codebase map` triggers on `examine-codebase.md` to update the repository's map in place from recent changes (`git log`, live top-level directories, CI/build files) while `examine this codebase` / `codebase examination` runs a fresh examination (or offers refresh when a map exists) and overwrites that same file with zero delta files stored; (2) standardize on one fixed-shape file per examined repository or project (`ai/knowledge/codebase-skeleton-map-<repo>.md`, falling back to `codebase-map-<repo>.md` when needed for the 6-segment filename rule: `> **Knowledge file.**` header, `Last examined: YYYY-MM-DD`, `### Directory Map`, `### Build, Test, and CI Entrypoints`, `### Dependencies`, `## Why`, `## Verify`, `## Caveats`, `<= 15,000` bytes); (3) decouple read-only mapping/refresh from Phases 2-4 refactoring and place optional large Level 1 dumps or transient `refactor-changelog-*.md` logs in `ai/artifacts/`; and (4) update docs, slides, and tests.

## Evidence

- [codebase-examination-map-refresh-and-ci-entrypoints.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/issues/open/codebase-examination-map-refresh-and-ci-entrypoints.md): defines scope and acceptance criteria (`P2`, `M`).
- [ai-policy-codebase-examination.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-codebase-examination.md): `Mode: procedure` (`Load in: examine-codebase`); currently writes `codebase-skeleton-map-<project-or-area>.md`, omits CI/build/test entrypoints and staleness checks, misses the `> **Knowledge file.**` header and 15 KB alignment, couples Phase 1 mapping to Phases 2-4 refactoring, and puts `refactor-changelog-*.md` inside `ai/knowledge/`.
- [examine-codebase.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/examine-codebase.md): declares `examine this codebase` and `codebase examination`; lacks `codebase refresh` and `refresh codebase map` (verified zero collision across all 46 modules / 64 triggers).
- [ai-policy-knowledge.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-knowledge.md): requires `> **Knowledge file.**` header, `<= 6` hyphen-separated filename segments, `<= 15,000` bytes review boundary, and no commit hashes or session changelogs inside `ai/knowledge/`.
- [ai-policy-triage.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-triage.md), [triage-prs.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/triage-prs.md), and [triage-issues.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/triage-issues.md): already check `codebase-skeleton-map-*.md` in `ai/knowledge/`.
- [codebase-skeleton-map-simple-ai-workflow.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md) and [test-docs-audit.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-docs-audit.sh): `test-docs-audit.sh` checks `MAP="$ROOT/ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md"`, which stays at its exact path (`6` segments) and is updated in place to the new fixed shape.
- [test-team-knowledge.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-team-knowledge.sh), [simple-ai-workflow-slides.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/docs/simple-ai-workflow-slides.md), and [README.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/README.md): pin trigger count (`64` -> `66`), test count (`39` -> `40`), and release banner (`v7.18.0`).

## Depth

Light plan (`Context` plus `Acceptance Criteria`) per `ai-policy-issue-management.md` for an `M` (`P2`) ticket.

## Context

Grilling Rounds 1 and 2 locked six design decisions with the user:

1. **Refresh triggers on `examine-codebase.md`**: add `codebase refresh` and `refresh codebase map` to `ai/procedures/examine-codebase.md` (`Mode: procedure` stays unchanged on `ai-policy-codebase-examination.md`; `19` procedures, `66` triggers).
2. **Fresh examination vs incremental refresh (no delta files)**: `"examine this codebase"` / `"codebase examination"` runs a fresh read-only examination and overwrites the repo's map cleanly (or checks `Last examined: YYYY-MM-DD` against `git log`, live top-level dirs, and CI files and offers refresh if a map already exists). `"codebase refresh"` / `"refresh codebase map"` skips untouched modules and updates that same map in place from changes since `Last examined: YYYY-MM-DD` (falling back to full Phase 1 Map if absent; in a multi-repo architect workspace, accepts `<repo>` or refreshes the target repo's map). Calendar age alone never triggers staleness; zero separate delta files are stored.
3. **One fixed-shape file per repo (`ai/knowledge/codebase-skeleton-map-<repo>.md`)**: always include `<repo>` in the filename (`codebase-skeleton-map-<repo>.md`, or `codebase-map-<repo>.md` if needed to stay `<= 6` hyphen-separated segments per `ai-policy-knowledge.md`) so single-repo and multi-repo architect workspaces use one deterministic rule without clobbering sibling repos. Each map uses the fixed shape (`> **Knowledge file.**` header, `# Codebase Skeleton Map: <repo>`, `## Context` with `Last examined: YYYY-MM-DD`, `## Rule or Fix` with `### Directory Map`, `### Build, Test, and CI Entrypoints`, `### Dependencies`, plus `## Why`, `## Verify`, and `## Caveats`), staying `<= 15,000` bytes and free of commit hashes or session changelogs.
4. **Build, test, and CI/CD entrypoints**: require `### Build, Test, and CI Entrypoints` in Level 0 covering package manifests, build/lint/test commands, and CI/CD configs (`.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Makefile`, `Dockerfile`, or `None.` if absent).
5. **Read-only decoupling and artifacts boundary**: read-only mapping/refresh/Q&A stops cleanly after Phase 1 without modifying code; Phases 2 to 4 (refactoring) run only on an explicit refactor directive, and any oversized Level 1 signature dumps (>15 KB) or transient `refactor-changelog-*.md` files go in `ai/artifacts/`, never `ai/knowledge/`.
6. **Docs, slides, test suite, and release**: add `tests/test-codebase-examination.sh` (`40 tests`), update `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` in place to the fixed shape, update `README.md`, `docs/codebase-examination-guide.md`, `docs/workflow-guide.md`, `docs/ai-customization-guide.md`, and `docs/simple-ai-workflow-slides.md` + rebuild HTML (`40 tests`, `66 triggers`), and release `v7.18.0` (`MINOR`).

## Decisions (ADR)

Add one dated decision entry to `design-docs/protocol-decisions.md` (and mirror it in `ADR-INDEX`):

- **2026-12-08: Codebase examination uses fixed-shape per-repo maps, codebase refresh triggers, and CI entrypoints**
  - Adds `codebase refresh` and `refresh codebase map` triggers to `ai/procedures/examine-codebase.md` (`66` triggers total) while keeping `ai-policy-codebase-examination.md` `Mode: procedure` (`Load in: examine-codebase`).
  - Standardizes on one fixed-shape file per examined repo (`ai/knowledge/codebase-skeleton-map-<repo>.md`, or `codebase-map-<repo>.md` for `<= 6` segments: `> **Knowledge file.**` header, `Last examined: YYYY-MM-DD`, `### Directory Map`, `### Build, Test, and CI Entrypoints`, `### Dependencies`, `## Why`, `## Verify`, `## Caveats`, `<= 15,000` bytes) with zero separate delta files, handling single-repo and multi-repo architect workspaces with one uniform naming rule.
  - Decouples read-only mapping/refresh (stops after Phase 1) from Phases 2 to 4 refactoring, moves oversized Level 1 dumps and transient `refactor-changelog-*.md` logs to `ai/artifacts/`, adds `tests/test-codebase-examination.sh` (`40` tests), updates docs/slides, and ships as `v7.18.0` (`MINOR`).

## Deltas

- `ai/procedures/examine-codebase.md`:
  - Add `- codebase refresh` and `- refresh codebase map` to `## Triggers`.
  - Add `STEP-RESOLVE-EXAMINATION-MODE` (globally unique `**STEP-...**` name verified by `tests/test-protocol-references.sh`): distinguish full/fresh examination vs incremental refresh of `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`) using `Last examined: YYYY-MM-DD` plus `git log`, live top-level dirs, and CI/build files (not age alone), and stop cleanly after Phase 1 when in read-only mode.
- `ai/policies/ai-policy-codebase-examination.md`:
  - Update `## Scope`, `### The Three Loading Tiers`, `### Phase 1: Map`, `### Phase 2: Plan`, `### Phase 3: Perform`, `### Phase 4: Reconcile`, `## Anti-Patterns`, and `## References` following `ai-policy-meta.md` (`### Rule Structure`, `### Normative Language`).
  - Specify the uniform per-repo naming (`ai/knowledge/codebase-skeleton-map-<repo>.md`, or `codebase-map-<repo>.md` for `<= 6` segments), canonical `> **Knowledge file.**` header, fixed sections (`## Context` with `Last examined: YYYY-MM-DD`, `## Rule or Fix` with `### Directory Map`, `### Build, Test, and CI Entrypoints`, `### Dependencies`, plus `## Why`, `## Verify`, `## Caveats`), `<= 15,000` byte ceiling, and no commit hashes or delta files.
  - Decouple read-only examination/refresh from refactoring; route optional large Level 1 signature maps and transient `refactor-changelog-*.md` files to `ai/artifacts/` instead of `ai/knowledge/`.
- `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`:
  - Update in place to the new fixed shape (`Last examined: 2026-12-08`, `### Directory Map`, `### Build, Test, and CI Entrypoints` listing `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `tests/run-all.sh`, `markdownlint-cli2`, `shellcheck`, `audit-slides.sh`, `### Dependencies`, `## Why`, `## Verify`, `## Caveats`) while preserving all assertions required by `tests/test-docs-audit.sh` (`the uniform Critical, Major, and Minor gate`, `The plan template, assertion floor, depth, and clean-tree gate are live.`, `tests/test-peer-review-policy.sh`, `tests/test-codebase-examination.sh`, no dates other than `Last examined: YYYY-MM-DD`, no commit hashes).
- `tests/test-codebase-examination.sh` (`100755`):
  - Verify `ai-policy-codebase-examination.md` and `ai/procedures/examine-codebase.md` pass `validate-policy-authoring.sh` and `--triggers` (`0` conflicts), assert triggers (`codebase refresh`, `refresh codebase map`), per-repo naming (`codebase-skeleton-map-<repo>.md` / `codebase-map-<repo>.md`), `Last examined`, `### Build, Test, and CI Entrypoints`, `> **Knowledge file.**`, read-only decoupling, `ai/artifacts/` routing for changelogs, no markdown tables, and validate `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` shape and `<= 15,000` bytes.
- `tests/test-team-knowledge.sh`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`:
  - `tests/test-team-knowledge.sh`: update `triggers=64` -> `triggers=66`.
  - `tests/test-docs-audit.sh`: keep `MAP="$ROOT/ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md"`, check `v7.17.0` dropped and `v7.18.0` present.
  - `tests/test-readme-shape.sh`: update `v7.17.0` -> `v7.18.0`.
- `design-docs/protocol-decisions.md`: append `2026-12-08` ADR and `ADR-INDEX` line.
- `docs/codebase-examination-guide.md`, `docs/workflow-guide.md`, `docs/ai-customization-guide.md`, `docs/simple-ai-workflow-slides.md` + `docs/slides/simple-ai-workflow-slides.html`, `docs/announcements/v7.18.0.md`, and `README.md`:
  - Update guide (including fixed-shape per-repo naming for architect workspaces and `"codebase refresh"`), workflow guide, customization guide, slides (`40 tests`, `66 triggers`, `"examine this codebase"` / `"codebase refresh"`), rebuild HTML (`audit-slides.sh` `0` overflow), write `v7.18.0` announcement (first-person voice, outbound-scrubbed), and update `README.md` (`### Quality`, banner `v7.18.0`, bottom `66 triggers in v7.18.0`).

## Acceptance Criteria

1. **AC-1 (Refresh triggers and staleness flow)**: `ai/procedures/examine-codebase.md` declares `codebase refresh` and `refresh codebase map` with `0` trigger conflicts, checks `Last examined` against real repository changes (`git log`, live directories, CI/build files — not age alone), refreshes the target repo's map in place with zero delta files, and supports fresh overwrite on `examine this codebase` / `codebase examination`.
   - *Behavioral assertion*: `tests/test-codebase-examination.sh` fails if the two triggers are missing, if `--triggers` reports a conflict, or if staleness/refresh rules are absent.
2. **AC-2 (Fixed-shape per-repo map and CI entrypoints)**: `ai-policy-codebase-examination.md` and `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` enforce `codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md` for `<= 6` segments), the canonical `> **Knowledge file.**` header, `Last examined`, `### Directory Map`, `### Build, Test, and CI Entrypoints`, `### Dependencies`, `<= 15,000` bytes, and no commit hashes.
   - *Behavioral assertion*: `tests/test-codebase-examination.sh` verifies all fixed headings, `> **Knowledge file.**`, CI/build anchors, and byte size `<= 15,000` on `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`.
3. **AC-3 (Read-only decoupling and `ai/artifacts/` routing)**: `ai-policy-codebase-examination.md` stops read-only examination/refresh after Phase 1 without modifying code, runs Phases 2 to 4 only on an explicit refactor directive, and places oversized Level 1 dumps and `refactor-changelog-*.md` in `ai/artifacts/`.
   - *Behavioral assertion*: `tests/test-codebase-examination.sh` fails if read-only stop behavior or `ai/artifacts/` routing for changelogs is absent.
4. **AC-4 (Docs, slides, validators, and test suite integrity)**: `README.md`, child docs (`docs/codebase-examination-guide.md`, `docs/workflow-guide.md`, `docs/ai-customization-guide.md`), slides (`81` slides, `0` overflow, `40 tests`, `66 triggers`), `validate-protocol.sh` (`8/8`), `validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` (`40/40`) pass.
   - *Behavioral assertion*: `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh --triggers ...`, `bash support-files/audit-slides.sh`, `markdownlint-cli2`, and `bash tests/run-all.sh` all exit `0`.

## Verification

- `bash tests/test-codebase-examination.sh` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-codebase-examination.md ai/procedures/examine-codebase.md` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect `0` conflicts)
- `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md` (expect `modules=46|policies=27|procedures=19|triggers=66|conflicts=0|errors=0`)
- `bash support-files/validate-protocol.sh` (expect `8/8`)
- `bash support-files/audit-slides.sh` (expect `audited 81 slides; overflow 0`)
- `npx markdownlint-cli2` on changed markdown files (expect `0` issues)
- `shellcheck tests/test-codebase-examination.sh` (expect `0` warnings/errors)
- `bash tests/run-all.sh` (expect `PASSED: 40 test scripts`)

## Peer Review Log

- Round 1 (`2026-12-08_17-47_review-18.md`): **APPROVED**. Updated after user selected Option 2 (`codebase-skeleton-map-<repo>.md` for single-repo and multi-repo architect workspaces).
- Round 2 (`2026-12-08_17-53_review-19.md`): **APPROVED**.

## Risks and Rollback

- **Risk**: Updating `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` to the new fixed shape could break `tests/test-docs-audit.sh` or `tests/test-knowledge-repair-fixture.sh` (`<= 6` segments and `> **Knowledge file.**` checks).
  - **Mitigation**: keep `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` (`6` segments) at its path, preserve all `test-docs-audit.sh` content assertions, and run `tests/run-all.sh`.
- **Risk**: `tests/test-team-knowledge.sh` and `tests/test-docs-audit.sh` hardcode `triggers=64` and `39 tests` / `64 triggers` in slides and README.
  - **Mitigation**: update all count surfaces (`66 triggers`, `40 tests`) in lockstep and rebuild `docs/slides/simple-ai-workflow-slides.html`.
- **Rollback**: all changes live on `feature/codebase-examination-map-refresh-and-ci-entrypoints` before squash merge; revert the single squash commit on `master` if post-merge rollback is needed.

## Close Sequence

- **Repo**: `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Baseline chore commit (on `master` before opening feature branch)**: `ai/state/progress.md`, `ai/state/context.md`, `ai/daily-checkpoints/2026-12-08.md`, `ai/issues/open/codebase-examination-map-refresh-and-ci-entrypoints.md`, `ai/plans/codebase-examination-map-refresh-and-ci-entrypoints.md`
- **Feature branch**: `feature/codebase-examination-map-refresh-and-ci-entrypoints`
- **Merge mode**: `direct` (squash merge to `master`, delete feature branch, push `master`)
- **Ticket**: move `ai/issues/open/codebase-examination-map-refresh-and-ci-entrypoints.md` -> `in-progress/` -> `closed/` with `## Implementation Plan` attached and plan file deleted on the branch before squash merge
- **Release**: `v7.18.0` (`MINOR`) annotated tag on `master` after squash merge, push tag, publish GitHub Release `v7.18.0` after outbound scrub check
- **Checkpoint**: run `PROCEDURE WRITE-CHECKPOINT` on the feature branch before the branch commit
- **Evidence**: `test-codebase-examination.sh` exit `0`, `validate-policy-authoring.sh` exit `0`, `validate-protocol.sh` `8/8`, `audit-slides.sh` `0` overflow, `markdownlint-cli2` `0` issues, `tests/run-all.sh` `40/40`
