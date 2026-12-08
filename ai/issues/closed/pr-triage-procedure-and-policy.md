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
Plan attached below.

---
2026-12-08
Implemented `ai/policies/ai-policy-triage.md` (`Mode: trigger`, `triage standards`) and `PROCEDURE TRIAGE-PRS` (`ai/procedures/triage-prs.md`, triggers `triage prs`, `triage pull requests`, `triage mrs`, `triage merge requests`), updated `support-files/validate-protocol.sh` (`POLICY_FLOOR=27`, `# PROCEDURE TRIAGE-PRS:` anchor), added `tests/test-triage-prs.sh`, updated `tests/test-team-knowledge.sh` (`modules=45`, `policies=27`, `procedures=18`, `triggers=62`), `tests/test-user-settings-repair-fixture.sh`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, `design-docs/protocol-decisions.md`, docs, slides (`77` slides, `0` overflow), `docs/announcements/v7.14.0.md`, `README.md`, and `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`. Verified with `validate-protocol.sh` (`8/8`), `validate-policy-authoring.sh` (`0` conflicts/errors), `tests/run-all.sh` (`37/37`), `audit-slides.sh` (`0` overflow), `shellcheck` (`0`), and `markdownlint-cli2` (`0`), with `AGENTS.md` untouched. Implementation peer review (`2026-12-08_11-28_review-03.md`) is `APPROVED`.

## Implementation Plan

### Plan: PR triage policy and procedure

#### Goal

Add a read-only, plugin-discovered PR triage policy (`ai-policy-triage.md`) and procedure (`ai/procedures/triage-prs.md`) that query configured upstream provider CLIs (`gh`, `glab`, `az`), verify PRs against targeted codebase context, order PRs by security, dependencies, priority, value, and size, flag stale/superseded/obsolete/invalid PRs, separate Drafts, and write a fixed bulleted report to `ai/artifacts/` without modifying `AGENTS.md`.

#### Evidence

- Ticket: `ai/issues/open/pr-triage-procedure-and-policy.md` (52 lines; `Feature`, `Human-to-decide (AI estimate: P2)`, `Human-to-decide (AI estimate: L)`).
- Policy authoring and loading rules: `ai/policies/ai-policy-meta.md` (212 lines) and `design-docs/specs/policy-loading-contract.md` (66 lines). `Mode: procedure` permits only one `Load in:` target, so a shared policy used by both PR triage and later issue triage (`issue-triage-procedure.md`) must declare `Mode: trigger` with its own trigger (`triage standards`).
- Current module index from `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md`: `modules=43|policies=26|procedures=17|triggers=57|conflicts=0|errors=0`.
- Protocol validation and test pins:
  - `support-files/validate-protocol.sh` (361 lines): pins `POLICY_FLOOR=26` and `require_in` anchors for every file in `ai/procedures/*.md`.
  - `tests/test-team-knowledge.sh` (194 lines): pins `modules=43`, `policies=26`, `procedures=17`, `triggers=57`, `POLICY_FLOOR=26`.
  - `tests/test-user-settings-repair-fixture.sh`: pins `POLICY_FLOOR=26`.
  - `tests/test-protocol-references.sh` (150 lines): enforces unique `PROCEDURE`/`STEP`/`TIER`/`ITEM` names across `AGENTS.md` and `ai/procedures/*.md`, and forbids `ai/policies/ai-policy-*.md` paths inside live protocol files.
  - `tests/test-readme-shape.sh` (82 lines) and `tests/test-docs-audit.sh` (356 lines): check derived counts (`policies`, `procedures`, `triggers`, `tests`, `docs`) in `README.md` and `docs/simple-ai-workflow-slides.md`, HTML deck sync via `support-files/build-slides-html.sh`, `ADR-INDEX` sync in `design-docs/protocol-decisions.md`, and current release banner link in `README.md`.
- `.gitignore` (59 lines): `ai/state/`, `ai/daily-checkpoints/`, `ai/issues/`, and `ai/plans/` are tracked; `ai/artifacts/` and `ai/code-review-reports/` are gitignored.
- Existing step names inspected across all 17 procedures (`133` step markers): none of `STEP-LOAD-TRIAGE-POLICY`, `STEP-RESOLVE-PR-PROVIDER`, `STEP-FETCH-PR-INVENTORY`, `STEP-VERIFY-PR-CODEBASE-AND-DEPS`, `STEP-RANK-AND-WRITE-PR-REPORT`, or `STEP-PRESENT-PR-RECOMMENDATION` exist.

#### Depth

Full HLD + LLD inside this plan (ticket AI estimate `L`; adds one new workflow policy, one new procedure, validator/test updates, docs, slides, ADR, and `v7.14.0` release).

#### Context

##### High-Level Design (HLD)

- **Plugin discovery without touching `AGENTS.md`**: `STEP-PROTOCOL-INDEX` in `ai/procedures/load-context.md` globs `ai/policies/**/*.md` and `ai/procedures/*.md` dynamically at boot. Adding `ai/policies/ai-policy-triage.md` and `ai/procedures/triage-prs.md` registers triggers automatically with zero edits to `AGENTS.md`.
- **Shared policy + separate procedure split**:
  - `ai-policy-triage.md` (`Mode: trigger`, trigger `triage standards`) owns the shared triage contract: 4-tier ranking rubric, cited security-evidence requirement, `S`/`M`/`L`/`XL` size thresholds, `Stale` thresholds (`30` days PR / `90` days issue), classification tags (`Ready`, `Blocked`, `Stale`, `Superseded`, `Obsolete`, `Invalid`), fixed bulleted report template (`ai/artifacts/`), read-only safety rule, and scale cap (`30` items, two-pass bounded inspection).
  - `ai/procedures/triage-prs.md` (`PROCEDURE TRIAGE-PRS`) owns the PR-specific execution sequence: loading `ai-policy-triage.md`, detecting configured upstream CLIs (`gh`, `glab`, `az`), fetching bounded PR metadata/CI/paths (Pass 1), running targeted codebase verification and dependency/validity checks (Pass 2), writing `ai/artifacts/YYYY-MM-DD_HH-MM_pr-triage.md`, and recommending the first unblocked PR for `pr review`.
- **Target sibling follow-up**: `ai/issues/open/issue-triage-procedure.md` (`v7.15.0`) will add `ai/procedures/triage-issues.md` loading the same `ai-policy-triage.md`.

##### Low-Level Design (LLD)

- **`ai/policies/ai-policy-triage.md`** (conforms to `ai-policy-meta.md` `### Policy Structure`, `### Normative Language`, `### Rule Structure`, `### Literal Artifacts`, `### Trigger Declarations`, `### Loading Declarations`):
  - Guard line `# 🚫 DO NOT MODIFY THIS FILE`, `<!-- AI-ASSISTANT: READ-ONLY START -->`, `# AI Policy: Triage`, one-line purpose sentence.
  - `## Triggers`: `- triage standards`.
  - `## Loading`: `- Mode: trigger`.
  - `## Scope`: applies to read-only PR triage and open-issue triage, owns ranking, thresholds, classification labels, scale bounds, and the fixed bulleted report format; defers full diff/code review to `ai-policy-code-review.md` and full issue lifecycle to `ai-policy-issue-management.md`.
  - `## Definitions and Thresholds`:
    - `Size`: `S` (<= 3 files and <= 50 changed lines, or <= 2h issue scope), `M` (<= 10 files and <= 250 changed lines, or <= 4h issue scope), `L` (cross-module or <= 1,000 changed lines, or <= 8h issue scope), `XL` (> 1,000 changed lines or multi-subsystem, or > 8h issue scope).
    - `Stale`: `30` or more calendar days without commits, review comments, or author updates for PRs; `90` or more calendar days without updates for issues.
    - `Superseded`: replaced by a newer open or merged PR or issue covering the same change or goal, naming the replacement ID.
    - `Obsolete`: target code, requirement, or defect no longer exists on trunk, naming the trunk evidence.
    - `Invalid`: breaks core build, CI, or requirements fundamentally, targets an invalid base/scope, or fails basic validity, naming the concrete failure evidence.
    - `Blocked`: depends on an unmerged PR, unresolved issue, or failing prerequisite check.
    - `Ready`: unblocked, non-draft, and valid for `pr review` or `plan the issue`.
  - `## Ranking and Security Evidence`:
    - Security vulnerability fixes rank highest even without a security label, only when backed by cited evidence (CVE, advisory, Dependabot/CodeQL alert, or verified auth/authorization/injection/XSS/secret/privilege fix in metadata or diff).
    - Order candidates across four tiers: (1) verified security fix, (2) blocking prerequisite ordered ahead of its dependent (even when the dependent is a security fix), (3) priority (`P1` through `P4` or provider priority label), (4) higher delivered value and smaller `Size` (`S` through `XL`) without merge conflicts.
    - Explain each position in plain English; never invent numeric scores.
    - Group Draft PRs separately under `## Drafts (Not Ready)` unless a draft blocks a ready PR or fixes a verified security vulnerability, in which case flag it in both places.
  - `## Bounded Inspection and Provider Safety`:
    - Cap default evaluation at `30` open items sorted by security/priority/recent activity, and report total open count when capped.
    - Pass 1 inspects metadata, labels, draft state, CI checks, mergeability, and changed file paths; Pass 2 inspects bounded diffs and targeted codebase files (existing `codebase-skeleton-map-*.md`, recent trunk commits, and touched/overlapping modules) without running `PROCEDURE EXAMINE-CODEBASE` by default.
    - Keep all host CLI calls and local reads strictly read-only; obtain explicit human approval before any external write.
  - `## Report Format`:
    - Designated normative literal artifact written to `ai/artifacts/YYYY-MM-DD_HH-MM_pr-triage.md` (or `issue-triage.md`), using bullets only (no markdown tables):
      - Metadata header bullets (`**Date**`, `**Scope**`, `**Provider**`, `**Counts**`).
      - `## Recommended Next`: top unblocked item and exact next trigger phrase (`pr review #<N>` or `plan the issue ...`).
      - `## Priority Queue`: ordered items with status tag, `Size`, and brief plain-English reason, with dependency bullets nested directly below any dependent item.
      - `## Drafts (Not Ready)`: included for PR triage; omit or write `None.` when empty in PR triage.
      - `## Flagged Items (Stale, Superseded, Obsolete, Invalid)`: each marked with category and concrete reason.
      - `## Not Checked`: skipped items beyond the 30-item cap, inaccessible diffs, or missing CI signals (`None.` when complete).
  - `## References` and `<!-- AI-ASSISTANT: READ-ONLY END -->`.
- **`ai/procedures/triage-prs.md`**:
  - `# PROCEDURE TRIAGE-PRS: Triage open pull requests by dependency, security, and value`
  - `## Triggers`: `- triage prs`, `- triage pull requests`, `- triage mrs`, `- triage merge requests`.
  - Steps:
    1. `STEP-LOAD-TRIAGE-POLICY`: Load `ai-policy-triage.md` from **Workflow AI Policies Directory** in full.
    2. `STEP-RESOLVE-PR-PROVIDER`: Inspect git remote and detect available configured upstream provider CLI (`gh`, `glab`, `az`, etc.) from `PATH` or **User AI Settings Directory**; verify read-only auth status and stop with an actionable message if unavailable or unauthenticated.
    3. `STEP-FETCH-PR-INVENTORY`: Run Pass 1 read-only query (`gh pr list`, `glab mr list`, `az repos pr list`, etc.) for open PRs up to the `30`-item cap, recording total count, number, title, author, updated date, labels, draft flag, base/head branches, CI check status, mergeability, and changed file paths.
    4. `STEP-VERIFY-PR-CODEBASE-AND-DEPS`: Run Pass 2 targeted verification: check existing `codebase-skeleton-map-*.md` in **Project AI Knowledge Directory** if present, check recent trunk history for superseded/already-fixed work, inspect bounded diffs for security candidates, stacked branches (`base != trunk` or shared commits), file overlaps, and obvious invalid/CI-breaking changes; build the dependency graph and mark `Stale` (`30+` days inactive), `Superseded`, `Obsolete`, or `Invalid` with cited evidence.
    5. `STEP-RANK-AND-WRITE-PR-REPORT`: Sort PRs using the 4-tier rubric in `ai-policy-triage.md` (with prerequisites ahead of dependents), separate non-ready Drafts unless blocking/security, and write `ai/artifacts/YYYY-MM-DD_HH-MM_pr-triage.md` using the fixed bulleted template (no tables).
    6. `STEP-PRESENT-PR-RECOMMENDATION`: Present the concise ordered summary in chat, report the artifact path, and suggest running `pr review #<N>` on the top unblocked PR.

#### Decisions (ADR)

- **ADR-L1 (Shared trigger policy for triage)**: Use one `ai-policy-triage.md` with `Mode: trigger` (`triage standards`) loaded explicitly by both `triage-prs.md` and future `triage-issues.md`, rather than duplicating ranking/report rules across two policies (`Mode: procedure` only permits one `Load in:` target per `design-docs/specs/policy-loading-contract.md`).
- **ADR-L2 (Targeted codebase verification over full examination)**: Use existing `codebase-skeleton-map-*.md`, recent trunk commits, and touched-file diffs in a two-pass 30-item cap instead of running `PROCEDURE EXAMINE-CODEBASE` on every triage run, keeping token cost bounded.
- **ADR-L3 (Artifacts folder for triage reports)**: Write timestamped bulleted triage reports (`YYYY-MM-DD_HH-MM_pr-triage.md`) to `ai/artifacts/` so boot scans stay clear and `ai/code-review-reports/` remains dedicated to `PROCEDURE RUN-PEER-REVIEW`.
- **ADR-L4 (Protocol ADR entry in `design-docs/protocol-decisions.md`)**: Per `ai-policy-meta.md` (`## Required Pre-action Checks`), append `## 2026-12-08: PR triage uses a shared trigger policy and read-only provider CLIs` and its matching `ADR-INDEX` bullet to `design-docs/protocol-decisions.md`.
- **ADR-L5 (Release `v7.14.0`)**: Ship as MINOR `v7.14.0` because this adds one new workflow policy (`26 -> 27`) and one new procedure (`17 -> 18`).

#### Deltas

- Create `ai/policies/ai-policy-triage.md` (shared triage rules, thresholds, 4-tier ranking, fixed bulleted report template).
- Create `ai/procedures/triage-prs.md` (`PROCEDURE TRIAGE-PRS`, 4 triggers, 6 unique `STEP-*` steps).
- Update `support-files/validate-protocol.sh`: add `require_in` anchor for `# PROCEDURE TRIAGE-PRS:` in `ai/procedures/triage-prs.md`, and bump `POLICY_FLOOR=26` to `POLICY_FLOOR=27`.
- Create `tests/test-triage-prs.sh` (set `+x` via `git update-index --chmod=+x`): policy/procedure authoring validation, `--triggers` conflict check, anchor/threshold/report-template checks, PATH-isolated mock `gh` dependency-and-security ranking fixture, and missing-CLI failure mode.
- Update `tests/test-team-knowledge.sh`: update counts (`modules=45`, `policies=27`, `procedures=18`, `triggers=62`, `POLICY_FLOOR=27`).
- Update `tests/test-user-settings-repair-fixture.sh`: update `POLICY_FLOOR=26` to `POLICY_FLOOR=27`.
- Update `tests/test-docs-audit.sh`: add `ANNOUNCE7140` (`docs/announcements/v7.14.0.md` and release URL check) and switch the `README.md` banner assertion from `v7.13.0` (`absent`) to `v7.14.0` (`present`).
- Update `tests/test-readme-shape.sh`: update the current announcement check from `docs/announcements/v7.13.0.md` to `docs/announcements/v7.14.0.md`.
- Update `design-docs/protocol-decisions.md`: add dated ADR `## 2026-12-08: PR triage uses a shared trigger policy and read-only provider CLIs` and mirror it in `ADR-INDEX`.
- Update `docs/workflow-guide.md`: add PR triage explanation (linking from Section 12 / Git workflow) and add `"triage prs"` to `## 25. Common Instructions`.
- Update `docs/protocol-validation-system.md`: update counts (`27` policies, `18` procedures) and document `tests/test-triage-prs.sh`.
- Update `docs/simple-ai-workflow-slides.md` and rebuild `docs/slides/simple-ai-workflow-slides.html` via `support-files/build-slides-html.sh`: update `27 policies`, `18 procedures`, `62 triggers`, `37 tests`, and add `triage-prs` / `triage` policy to the Appendix.
- Update `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`: update `26 policies` / `25 modular policies` to `27 policies` / `27 modular policies`.
- Create `docs/announcements/v7.14.0.md` and update `README.md` (banner pointing to `docs/announcements/v7.14.0.md` and counts `27 policies`, `18 procedures`, `62 triggers` in `v7.14.0`).
- Keep `AGENTS.md` untouched (verified via `git diff -- AGENTS.md`).

#### Acceptance Criteria

- **AC-1 (Plugin policy, procedure, and zero `AGENTS.md` edits)**:
  - Behavioral assertion: `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-triage.md ai/procedures/triage-prs.md` exits 0; `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` exits 0; `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md` prints `summary|modules=45|policies=27|procedures=18|triggers=62|conflicts=0|errors=0`; `git diff -- AGENTS.md` is empty.
- **AC-2 (Read-only upstream provider CLI support and failure path)**:
  - Behavioral assertion: `tests/test-triage-prs.sh` verifies `triage-prs.md` specifies read-only queries across configured host CLIs (`gh`, `glab`, `az`), passes a PATH-isolated mock `gh` fixture returning open PRs, and fails/stops cleanly in a fixture where no authenticated CLI is available.
- **AC-3 (Targeted codebase check, 30-item cap, and unique protocol identifiers)**:
  - Behavioral assertion: `tests/test-triage-prs.sh` asserts the `30`-item cap, two-pass inspection (Pass 1 metadata/paths/CI, Pass 2 targeted touched files/trunk history/existing skeleton map), and `bash tests/test-protocol-references.sh` exits 0 with unique `STEP-*` names and zero hardcoded `ai/policies/` paths.
- **AC-4 (Dependency/security/value ranking, thresholds, and fixed bulleted report in `ai/artifacts/`)**:
  - Behavioral assertion: `tests/test-triage-prs.sh` asserts the 4-tier rubric, `30`-day PR staleness and `S`/`M`/`L`/`XL` thresholds, `## Drafts (Not Ready)` separation, and fixed bulleted `ai/artifacts/YYYY-MM-DD_HH-MM_pr-triage.md` template with zero markdown tables, plus a deterministic mock fixture verifying a prerequisite PR sorts ahead of a dependent security PR and stale/superseded/invalid PRs appear under `## Flagged Items`.
- **AC-5 (Suite, validator, slides, and linters pass)**:
  - Behavioral assertion: `bash support-files/validate-protocol.sh`, `bash tests/run-all.sh` (37/37), `bash support-files/audit-slides.sh` (0 overflow), `markdownlint-cli2`, and `shellcheck -S warning` all exit 0.

#### Verification

- `git update-index --chmod=+x tests/test-triage-prs.sh` (verify mode `100755` via `git ls-files --stage tests/test-triage-prs.sh`)
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-triage.md ai/procedures/triage-prs.md`
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`
- `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md`
- `bash support-files/validate-protocol.sh`
- `bash tests/run-all.sh`
- `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh`
- `shellcheck -S warning support-files/validate-protocol.sh tests/test-triage-prs.sh tests/test-team-knowledge.sh tests/test-user-settings-repair-fixture.sh tests/test-docs-audit.sh tests/test-readme-shape.sh`
- `~/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2 ai/policies/ai-policy-triage.md ai/procedures/triage-prs.md design-docs/protocol-decisions.md docs/workflow-guide.md docs/protocol-validation-system.md docs/simple-ai-workflow-slides.md docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md docs/announcements/v7.14.0.md README.md`
- `gh release view v7.14.0` (after release publish)

#### Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-08_11-18_review-01.md`): `CHANGES REQUESTED` (2 Major: missing `tests/test-docs-audit.sh` and `tests/test-readme-shape.sh` announcement-banner updates in `## Deltas`; 1 Minor: missing `git update-index --chmod=+x` and updated test scripts in `shellcheck`). All fixed.
- Round 2 (`ai/code-review-reports/2026-12-08_11-20_review-02.md`): `APPROVED` (0 open Critical/Major/Minor findings).

#### Risks and Rollback

- **Risk**: Large repositories with 30+ open PRs could still overflow context if diffs are read eagerly. **Mitigation**: Pass 1 reads metadata, CI status, and changed file paths only; Pass 2 reads bounded diffs only for security candidates, stacked/overlapping branches, and top candidates.
- **Risk**: Security labeling without evidence risks false urgency. **Mitigation**: `ai-policy-triage.md` requires concrete cited evidence (CVE, advisory, security alert, or verified fix in diff/metadata) for any security override.
- **Risk**: Count pins in `tests/test-team-knowledge.sh`, `tests/test-user-settings-repair-fixture.sh`, `README.md`, and `docs/simple-ai-workflow-slides.md` break if any single file lags. **Mitigation**: all count updates are enumerated explicitly in `## Deltas` and verified by `tests/run-all.sh`.
- **Rollback**: Implementation runs on `feature/pr-triage-procedure-and-policy` before squash-merging to `master`; before merge, discard or revert the branch without touching `master`. Post-merge, revert the single squash commit on `master` after human approval.

#### Close Sequence

- **Repository**: `KamranAzeem/Simple-AI-Workflow` (`/home/kamran/Projects/Personal/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Merge mode**: `direct` (from `ai-customization.md` `## Merge Policy`)
- **Baseline chore commit on `master`** (executed at `PROCEDURE IMPLEMENT-PLAN` `STEP-PREFLIGHT` before opening the feature branch; implementation request + this Close Sequence authorize it): stage and commit `ai/state/context.md`, `ai/state/progress.md`, `ai/state/next-steps.md`, `ai/daily-checkpoints/2026-12-07.md`, `ai/daily-checkpoints/2026-12-08.md`, `ai/issues/open/pr-triage-procedure-and-policy.md`, `ai/issues/open/issue-triage-procedure.md`, and `ai/plans/pr-triage-procedure-and-policy.md`, then verify a clean tree and matching baseline path list.
- **Feature branch**: `feature/pr-triage-procedure-and-policy` (move `ai/issues/open/pr-triage-procedure-and-policy.md` to `ai/issues/in-progress/pr-triage-procedure-and-policy.md` on branch start).
- **Ticket close & checkpoint on branch**: run implementation peer review (`PROCEDURE RUN-PEER-REVIEW`) until `APPROVED`, attach this plan under `## Implementation Plan` in the ticket, replace the active plan link with `Plan attached below.`, delete `ai/plans/pr-triage-procedure-and-policy.md`, move the ticket to `ai/issues/closed/pr-triage-procedure-and-policy.md`, confirm or update `ai/knowledge/`, run `PROCEDURE WRITE-CHECKPOINT` on the branch, and commit on `feature/pr-triage-procedure-and-policy`.
- **Terminal gate & ship**: confirm `feature/pr-triage-procedure-and-policy` is >= 1 commit ahead of `master` and working tree is clean; run `STEP-SCRUB-OUTBOUND` on release notes; squash-merge `feature/pr-triage-procedure-and-policy` to `master`; delete `feature/pr-triage-procedure-and-policy`; push `master` to `origin`; create and push annotated tag `v7.14.0`; publish GitHub Release `v7.14.0` using `docs/announcements/v7.14.0.md`; verify via `gh release view v7.14.0` and post-merge `validate-protocol.sh` + `tests/run-all.sh`.
- **Evidence recorded at close**: `validate-protocol.sh` (8/8), `validate-policy-authoring.sh` (`--triggers` and `--index`: `modules=45`, `policies=27`, `procedures=18`, `triggers=62`, `conflicts=0`, `errors=0`), `tests/run-all.sh` (37/37), `audit-slides.sh` (0 overflow), `markdownlint-cli2` (0), `shellcheck -S warning` (0), implementation `review-NN` `APPROVED`, and `gh release view v7.14.0`.
