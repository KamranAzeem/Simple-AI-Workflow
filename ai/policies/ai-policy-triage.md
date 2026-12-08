# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Triage

Govern read-only pull request and open-issue triage, dependency ordering, ranking, and report output.

## Triggers

- triage standards

## Loading

- Mode: trigger

## Scope

- Apply this policy to read-only pull request triage and open-issue triage.
- Own the definitions, thresholds, ranking order, bounded inspection rules, and report format for triage.
- Defer line-by-line code review to `ai-policy-code-review.md` and ticket mutations to `ai-policy-issue-management.md`.

## Definitions and Thresholds

- Define `Size` by four discrete tiers matching `ai/knowledge/issue-template.md`.
  - `S`: at most 3 files and 50 changed lines, or at most 2 hours of issue scope.
  - `M`: at most 10 files and 250 changed lines, or at most 4 hours of issue scope.
  - `L`: cross-module scope or at most 1,000 changed lines, or at most 8 hours of issue scope.
  - `XL`: more than 1,000 changed lines or multi-subsystem scope, or more than 8 hours of issue scope.
- Define `Stale` as 30 or more calendar days with no commits, review comments, or author updates for a pull request.
- Define `Stale` as 90 or more calendar days with no updates for an open issue.
- Define `Superseded` as replaced by a newer open or merged pull request or issue covering the same change, citing the replacement identifier.
- Define `Obsolete` as targeting code, behavior, or a defect that no longer exists on trunk, citing the trunk commit or file evidence.
- Define `Invalid` as breaking the build, CI checks, or core requirements, targeting an invalid base branch, or missing workable acceptance criteria, citing the failing check or code evidence.
- Define `Blocked` as depending on an unmerged pull request, an unresolved open issue, or a failing prerequisite check.
- Define `Ready` as unblocked, non-draft, and valid for `pr review` or `plan the issue`.

## Ranking and Security Evidence

- Rank a verified security vulnerability fix in the highest tier even when no security label is present.
- Require cited evidence for every security classification: a CVE, GHSA, security advisory, Dependabot or CodeQL alert, or a verified authentication, authorization, injection, XSS, secret-exposure, or privilege fix in metadata or diff.
- Never classify an item as a security fix from a vague keyword guess.
- Order items across four tiers from highest to lowest.
  - Tier 1: verified security vulnerability fix.
  - Tier 2: blocking prerequisite ordered ahead of its dependent item, even when the dependent item is a security fix.
  - Tier 3: explicit priority (`P1` through `P4` or upstream priority label).
  - Tier 4: higher delivered value and smaller `Size` (`S` through `XL`) with clean mergeability and passing checks.
- Explain each item's rank in plain English using concrete evidence.
- Never emit numeric priority scores.
- Group draft or work-in-progress pull requests in a separate non-ready section unless one blocks a ready pull request or fixes a verified security vulnerability.
- Flag a blocking or security-relevant draft pull request in both the priority queue and the drafts section.

## Bounded Inspection and Provider Safety

- Cap default triage inspection at 30 open items sorted by security indicator, priority label, and recent activity.
- Report the total open count alongside the inspected count whenever the open backlog exceeds 30 items.
- Run Pass 1 over metadata, labels, draft status, CI checks, mergeability, and changed file paths before reading any diff.
- Run Pass 2 bounded diff and targeted codebase checks only on security candidates, stacked or overlapping items, and top priority candidates.
- Check any existing `codebase-skeleton-map-*.md` or `codebase-maps/` entry in **Project AI Knowledge Directory**, recent trunk commits, and touched or referenced files instead of running `PROCEDURE EXAMINE-CODEBASE` by default.
- Query upstream git and issue providers strictly read-only using available configured host CLIs (`gh`, `glab`, `az`, and any configured provider CLI in **User AI Settings Directory**).
- Stop with an actionable error when no authenticated provider CLI is available for an upstream triage request.
- Never close, label, comment on, merge, or edit any pull request or issue during triage.

## Report Format

- Write each triage report to `ai/artifacts/YYYY-MM-DD_HH-MM_pr-triage.md` or `ai/artifacts/YYYY-MM-DD_HH-MM_issue-triage.md` using bullets only.
- Never use markdown tables in a triage report.
- Treat the fenced block below as a normative literal artifact for the report structure.
- Write `None.` under any section that has no matching items, and omit `## Drafts (Not Ready)` only in issue triage reports.

```markdown
# PR Triage Report (or Issue Triage Report)

- **Date**: YYYY-MM-DD HH:MM
- **Scope**: <repository or local plus upstream scope>
- **Provider**: <CLI used or local>
- **Counts**: <total open>, <inspected> inspected (cap 30)

## Recommended Next

- <top unblocked action and exact trigger phrase, for example `pr review #N` or `plan the issue <path>`>

## Priority Queue

- <item id and title> (`Ready` or `Blocked`, `S`/`M`/`L`/`XL`): <brief plain-English reason with cited evidence>.
  - Depends on: <prerequisite item id and reason>

## Drafts (Not Ready)

- <draft PR id and title> (`Draft`, `S`/`M`/`L`/`XL`): <status and any blocker or security note>.

## Flagged Items (Stale, Superseded, Obsolete, Invalid)

- <item id and title> (`Stale`/`Superseded`/`Obsolete`/`Invalid`, `S`/`M`/`L`/`XL`): <concrete reason and cited evidence>.

## Not Checked

- <items skipped beyond the 30-item cap, inaccessible diffs, or missing CI telemetry, or `None.`>
```

## References

- `ai-policy-common.md` (`## Investigation Contract`, `## Tool Selection`, `## Universal Operational Guardrails`).
- `ai-policy-code-review.md` and `ai-policy-issue-management.md`.
- `PROCEDURE TRIAGE-PRS` and `PROCEDURE TRIAGE-ISSUES`.

<!-- AI-ASSISTANT: READ-ONLY END -->
