# PROCEDURE TRIAGE-ISSUES: Triage open local and upstream issues by dependency, security, and value

## Triggers

- triage issues
- triage open issues

1. **STEP-LOAD-ISSUE-TRIAGE-POLICY**: Load `ai-policy-triage.md` from the **Workflow AI Policies Directory** in full. Keep all local files and external trackers strictly read-only.
2. **STEP-RESOLVE-ISSUE-TRACKER-SCOPE**: Parse an optional `local` or `upstream` qualifier; default to both local `ai/issues/open/` and the upstream tracker when both exist. When upstream scope is active, inspect the git remote and detect an available configured host CLI (`gh` for GitHub, `glab` for GitLab, `az` for Azure DevOps, or another configured CLI in **User AI Settings Directory**) and run a read-only auth check (`gh auth status`, `glab auth status`, or `az account show`). If the user asked for `upstream` explicitly and no authenticated CLI is available, report the missing or unauthenticated CLI and stop. If running combined default mode without an authenticated upstream CLI while local tickets exist, triage local tickets and record the unavailable upstream tracker under `## Not Checked`.
3. **STEP-FETCH-ISSUE-INVENTORY**: Execute Pass 1 read-only capped at `30` open items sorted by security indicator, priority, and recent activity while recording total open counts:
    - Read open local tickets in `ai/issues/open/` (`*.md`, tagged `[local]`) and read `ai/issues/in-progress/` (`*.md`) solely as dependency context without ranking `in-progress/` items in the open backlog.
    - When upstream scope is active and authenticated, query open upstream issues read-only (`gh issue list`, `glab issue list`, `az boards query`, or equivalent read-only field query, tagged `[upstream]`).
    - Capture ticket ID or slug, title, issue type, severity or priority labels, size estimate, `URL` field (to spot local-upstream duplicates), updated or reported date, and dependency notes.
4. **STEP-VERIFY-ISSUE-CODEBASE-AND-DEPS**: Execute Pass 2 targeted verification without running full `PROCEDURE EXAMINE-CODEBASE`:
    - Check any existing `codebase-skeleton-map-*.md` or `codebase-maps/` entry in **Project AI Knowledge Directory**, recent trunk commits, and referenced files or modules to detect issues already resolved on trunk (`Obsolete`), overlapping or duplicate tickets (`Superseded`), or unworkable tickets lacking testable criteria (`Invalid`).
    - Map dependency edges (`Depends on`, `Blocked by`, shared target files/components, and `in-progress/` prerequisites) across `[local]` and `[upstream]` items.
    - Verify concrete security evidence (CVE, advisory, security alert, or verified auth/injection/secret/privilege risk in referenced components) before applying the security priority tier.
    - Flag open issues inactive for `90` or more calendar days as `Stale` with their last activity or reported date.
5. **STEP-RANK-AND-WRITE-ISSUE-REPORT**: Order the open issues using the four-tier rubric in `ai-policy-triage.md` (verified security fixes highest, blocking prerequisites placed ahead of their dependents, then priority, then value and `Size` `S`/`M`/`L`/`XL`). Write the fixed bulleted report (no tables, omitting `## Drafts (Not Ready)`) to **Project Artifacts Directory** as `ai/artifacts/YYYY-MM-DD_HH-MM_issue-triage.md` using the normative template in `ai-policy-triage.md`.
6. **STEP-PRESENT-ISSUE-RECOMMENDATION**: Present the ordered summary and artifact path in chat, and recommend running `plan the issue <path or #N>` on the highest-ranked unblocked issue. Never mutate any local ticket or external tracker item.
