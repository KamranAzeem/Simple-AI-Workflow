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
Plan drafted at `ai/plans/codebase-examination-map-refresh-and-ci-entrypoints.md` (per-repo `ai/knowledge/codebase-skeleton-map-<repo>.md`, `codebase refresh` trigger, CI entrypoints, read-only decoupling).
