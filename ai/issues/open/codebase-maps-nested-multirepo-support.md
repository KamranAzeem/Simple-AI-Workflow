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
Plan drafted at `ai/plans/codebase-maps-nested-multirepo-support.md`.
