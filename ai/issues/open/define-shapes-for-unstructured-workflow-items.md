Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Define explicit shapes and templates for unstructured workflow items and directories

Description:

## Problem

While core protocol items (`AGENTS.md`, `ai-customization.md`, policies, procedures, skills, user settings, state files, daily checkpoints, issues, plans, code review reports, knowledge files, team lessons, handoffs, design docs, triage reports, and slides) already have defined shapes, several supporting workflow files and directories lack a normative template or structure, making AI output less predictable across sessions.

## Scope

Audit and define clear shapes (or document deliberate exemptions) for currently unstructured workflow items:

- **Coordination board (`ai/shared/coordination.md`)**: formalize its entry format and headings in `ai-policy-handoff.md` or `ai-policy-common.md`.
- **Knowledge ticket shadows (`ai/knowledge/tickets/*.md`)**: define a literal ticket-shadow shape compatible with `### Ticket File Scope` and `## Knowledge File Standards` in `ai-policy-knowledge.md`.
- **Knowledge repair manifest (`ai/artifacts/knowledge-repair-<date>/manifest.md`)**: add a literal template block in `ai-policy-knowledge.md`.
- **Exemptions (no fixed shape required)**: `ai/notes/` and `ai/pending/` do not require a fixed shape and stay flexible for freeform notes and parked items.
- **Release announcements (`docs/announcements/vX.Y.Z.md`)**: formalize the structure already used in `ai/knowledge/release-practices.md`.
- **Security/compliance waiver decisions**: coordinate with `ai/issues/open/peer-review-pipeline-blast-radius-and-testing-gaps.md` so POC or production waivers have one predictable format.
- *(Note: `ai/knowledge/codebase-skeleton-map-*.md` and refactor changelogs are tracked in `ai/issues/open/codebase-examination-map-refresh-and-ci-entrypoints.md`.)*

## Acceptance criteria

- Every workflow-managed item listed in Scope has either an explicit normative template/shape in its owning policy/knowledge standard or a documented freeform exemption.
- Existing files and validators remain green (`validate-protocol.sh`, `validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh`).

---
2026-12-08: Grilling Round 1 settled the four remaining items (coordination board template in `ai-policy-handoff.md` with common pointer and bootstrap usage; `tickets/*.md` dedicated status-shadow shape exempt from standard knowledge headers; lightweight flat-bullet `manifest.md` one-run receipt compatible with future scoped repair with zero delta files; `ai/notes/` and `ai/pending/` freeform exemptions plus `release-practices.md` announcement skeleton; `v7.18.2` PATCH release). Security/compliance waivers (`v7.16.0`) and codebase maps plus refactor changelogs (`v7.18.0`, `v7.18.1`) already shipped on `master` and are dropped from scope. Plan drafted at `ai/plans/define-shapes-for-unstructured-workflow-items.md`.
