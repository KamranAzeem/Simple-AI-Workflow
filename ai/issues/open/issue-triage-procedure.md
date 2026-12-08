Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Feature
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Add a read-only open-issue triage procedure for local and upstream tracker issues

Description:

## Problem

Repositories accumulate open issues in `ai/issues/open/` and in upstream git or issue providers (`gh`, `glab`, `az`, etc.) without a read-only triage workflow to detect dependencies, prioritize security and high-value work, flag stale, obsolete, superseded, or invalid issues, and suggest which issue to plan next.

## Scope

- Add `ai/procedures/triage-issues.md` (`PROCEDURE TRIAGE-ISSUES`) with clear triggers (`triage issues`, `triage open issues`) discovered via dynamic `STEP-PROTOCOL-INDEX` plugin loading without editing `AGENTS.md`.
- Reuse `ai-policy-triage.md` (introduced by `ai/issues/open/pr-triage-procedure-and-policy.md`) for shared ranking rules (security-first override with concrete evidence, dependency ordering, priority, value, and size), classification labels (`Ready`, `Blocked`, `Stale`, `Superseded`, `Obsolete`, `Invalid`), and fixed bulleted report shape.
- Support both local issues (`ai/issues/open/`) and upstream provider issues queried read-only via available configured CLI tools (`gh`, `glab`, `az`, etc.), with clear scope handling when both exist.
- Perform targeted codebase verification (existing `codebase-skeleton-map-*.md` if present, recent trunk history, and files or components referenced by open issues) to spot already-resolved or invalid issues without running a full `PROCEDURE EXAMINE-CODEBASE` on every run.
- Write a fixed-shape bulleted report (no tables) to `ai/artifacts/` (for example `ai/artifacts/YYYY-MM-DD_HH-MM_issue-triage.md`) and suggest the top unblocked issue to work on next (for example via `plan the issue`).
- Keep local files and external trackers strictly read-only during triage.
- Update `support-files/validate-protocol.sh`, `tests/`, `design-docs/protocol-decisions.md` (ADR and `ADR-INDEX`), and user-facing docs during implementation.

## Acceptance criteria

- Triggering `triage issues` or `triage open issues` loads `ai-policy-triage.md` and executes `PROCEDURE TRIAGE-ISSUES` without editing `AGENTS.md`.
- Local `ai/issues/open/` tickets and upstream provider issues (via configured CLIs such as `gh`, `glab`, `az`, etc.) are supported read-only.
- Codebase verification uses targeted referenced files, recent trunk history, and any existing skeleton map without running a full codebase examination by default.
- A fixed-shape bulleted report (no tables) is written to `ai/artifacts/` with dependency-ordered issues, nested dependency bullets, marked stale/obsolete/superseded/invalid entries with reasons, and a top next-issue recommendation.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh` (including `--triggers`), `markdownlint-cli2`, `shellcheck`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan drafted at `ai/plans/issue-triage-procedure.md` (with grilled design decisions folded in).
