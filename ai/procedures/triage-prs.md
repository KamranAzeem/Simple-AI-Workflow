# PROCEDURE TRIAGE-PRS: Triage open pull requests by dependency, security, and value

## Triggers

- triage prs
- triage pull requests
- triage mrs
- triage merge requests

1. **STEP-LOAD-TRIAGE-POLICY**: Load `ai-policy-triage.md` from the **Workflow AI Policies Directory** in full. Keep all remote queries and local repository checks strictly read-only.
2. **STEP-RESOLVE-PR-PROVIDER**: Inspect the local git `origin` remote and detect an available configured upstream provider CLI on the host (`gh` for GitHub, `glab` for GitLab, `az` for Azure DevOps, or another configured CLI listed in **User AI Settings Directory**). Run a read-only auth/status check (such as `gh auth status`, `glab auth status`, or `az account show`). If no matching provider CLI is installed or authenticated, report the missing or unauthenticated CLI clearly and stop without inventing PR state.
3. **STEP-FETCH-PR-INVENTORY**: Execute Pass 1 read-only against the upstream provider (`gh pr list`, `glab mr list`, `az repos pr list`, or equivalent read-only JSON/field query) capped at `30` open pull requests sorted by security indicator, priority label, and recent activity, while recording the total open count. Capture PR number, title, author, updated timestamp, labels, draft flag, base branch, head branch, CI check rollup, mergeability/conflict status, linked issue/advisory IDs, and changed file paths.
4. **STEP-VERIFY-PR-CODEBASE-AND-DEPS**: Execute Pass 2 targeted verification without running full `PROCEDURE EXAMINE-CODEBASE`:
    - Check any existing `codebase-skeleton-map-*.md` or `codebase-maps/` entry in **Project AI Knowledge Directory** for module boundaries.
    - Check recent trunk commits and touched files to detect work already landed on trunk (`Obsolete`), duplicate/newer PRs covering the same change (`Superseded`), or broken builds/CI/requirements (`Invalid`).
    - Detect PR dependencies explicitly from PR descriptions/comments (`Depends on`, `Blocked by`) and structurally from stacked branches (`baseBranch == otherPR.headBranch` or shared non-trunk commits) and overlapping touched files/symbols.
    - Inspect bounded diffs only for security candidates, stacked or overlapping PRs, and top priority candidates, verifying concrete security evidence (CVE, advisory, security alert, or verified auth/injection/secret/privilege fix).
    - Flag pull requests inactive for `30` or more calendar days as `Stale` with their last activity date.
5. **STEP-RANK-AND-WRITE-PR-REPORT**: Order the inspected PRs using the four-tier rubric in `ai-policy-triage.md` (verified security fixes highest, blocking prerequisites placed ahead of their dependents, then priority, then value and `Size` `S`/`M`/`L`/`XL`). Separate non-ready Draft PRs into `## Drafts (Not Ready)` unless a draft blocks a ready PR or fixes a verified security vulnerability. Write the fixed bulleted report (no tables) to **Project Artifacts Directory** as `ai/artifacts/YYYY-MM-DD_HH-MM_pr-triage.md` using the normative template in `ai-policy-triage.md`.
6. **STEP-PRESENT-PR-RECOMMENDATION**: Present the ordered summary and artifact path in chat, and recommend running `pr review #<N>` on the highest-ranked unblocked PR. Never mutate any PR, branch, label, or comment.
