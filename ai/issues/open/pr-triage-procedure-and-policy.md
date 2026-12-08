Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Feature
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: L)
Label:
URL:
Summary: Add a read-only PR triage policy and procedure with dependency, security, and value ranking

Description:

## Problem

Repositories with multiple open pull requests lack a structured, read-only triage workflow to detect PR dependencies, rank security fixes and high-value changes first, flag stale, obsolete, superseded, or invalid PRs, and recommend which PR to peer-review first.

## Scope

- Add a shared triage policy (`ai/policies/ai-policy-triage.md`, `Mode: trigger`) defining:
  - Ranking criteria: security vulnerability fixes highest (even when unlabeled, backed by concrete evidence in metadata, advisories, or diffs), dependency topology constraints (blocking prerequisites ordered before dependents), then priority, value, and size.
  - Classification labels: `Ready`, `Blocked`, `Stale`, `Superseded`, `Obsolete`, `Invalid`.
  - Fixed bulleted report format (no tables): ordered list of PRs with brief rationale, nested dependency bullets below dependent PRs, clearly marked stale/obsolete/superseded/invalid PRs with reasons, and a recommended first PR for `pr review`.
  - Report output directory: `ai/artifacts/` (for example `ai/artifacts/YYYY-MM-DD_HH-MM_pr-triage.md`).
  - Strictly read-only remote inspection with explicit human approval required before any external mutation.
- Add `ai/procedures/triage-prs.md` (`PROCEDURE TRIAGE-PRS`) with clear triggers (`triage prs`, `triage pull requests`) discovered via dynamic `STEP-PROTOCOL-INDEX` plugin loading without editing `AGENTS.md`.
- Query upstream git providers read-only using available configured CLI tools (`gh`, `glab`, `az`, etc.); report clearly and stop when no authenticated CLI tool is available.
- Perform targeted codebase verification (existing `codebase-skeleton-map-*.md` if present, recent trunk history, and two-pass bounded inspection of PR metadata, CI status, and touched files/diffs) instead of a full `PROCEDURE EXAMINE-CODEBASE` on every run.
- Update `support-files/validate-protocol.sh`, `tests/`, `design-docs/protocol-decisions.md` (ADR and `ADR-INDEX`), and user-facing docs during implementation.

## Acceptance criteria

- Triggering `triage prs` or `triage pull requests` loads `ai-policy-triage.md` and executes `PROCEDURE TRIAGE-PRS` without editing `AGENTS.md`.
- Upstream PRs are fetched read-only via available configured provider CLIs (`gh`, `glab`, `az`, etc.), with a clear error when unavailable or unauthenticated.
- Codebase verification uses touched files, recent trunk history, and any existing skeleton map without running a full codebase examination by default.
- A fixed-shape bulleted report (no tables) is written to `ai/artifacts/` with dependency-ordered PRs, nested dependency bullets, marked stale/obsolete/superseded/invalid entries with reasons, and a top `pr review` recommendation.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh` (including `--triggers`), `markdownlint-cli2`, `shellcheck`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan drafted at `ai/plans/pr-triage-procedure-and-policy.md` (with grilled design decisions folded in).
