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
Plan attached below.

---
2026-12-08
Implemented `PROCEDURE TRIAGE-ISSUES` (`ai/procedures/triage-issues.md`, triggers `triage issues` and `triage open issues`), updated `ai-policy-triage.md` `## References`, added `# PROCEDURE TRIAGE-ISSUES:` anchor in `support-files/validate-protocol.sh`, added `tests/test-triage-issues.sh` (`100755`), updated `tests/test-team-knowledge.sh` (`modules=46`, `policies=27`, `procedures=19`, `triggers=64`), `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, `design-docs/protocol-decisions.md` (ADR + `ADR-INDEX`), `docs/workflow-guide.md`, `docs/protocol-validation-system.md`, `docs/simple-ai-workflow-slides.md` + rebuilt HTML (`77` slides, `0` overflow), `docs/announcements/v7.15.0.md`, and `README.md` (`AGENTS.md` untouched). Verified with `validate-protocol.sh` (`8/8`), `validate-policy-authoring.sh` (`0` conflicts/errors), `tests/run-all.sh` (`38/38`), `audit-slides.sh` (`0` overflow), `shellcheck` (`0`), and `markdownlint-cli2` (`0`). Implementation peer review (`2026-12-08_11-39_review-05.md`) is `APPROVED`.

## Implementation Plan

### Plan: Open-issue triage procedure

#### Goal

Add `ai/procedures/triage-issues.md` (`PROCEDURE TRIAGE-ISSUES`) with triggers `triage issues` and `triage open issues`, reusing `ai-policy-triage.md` to triage both local `ai/issues/open/` tickets and upstream provider issues (`gh`, `glab`, `az`) read-only, verify against targeted codebase context, order by security, dependencies, priority, value, and size, and write a bulleted report to `ai/artifacts/YYYY-MM-DD_HH-MM_issue-triage.md` without modifying `AGENTS.md`.

#### Evidence

- Ticket: `ai/issues/open/issue-triage-procedure.md` (33 lines; `Feature`, `Human-to-decide (AI estimate: P2)`, `Human-to-decide (AI estimate: M)`).
- Existing shared triage policy shipped in `v7.14.0`: `ai/policies/ai-policy-triage.md` (109 lines; `Mode: trigger`, trigger `triage standards`, defines `S`/`M`/`L`/`XL`, `90`-day issue staleness, `30`-item cap, 4-tier ranking, cited security evidence, read-only provider CLI use, and fixed bulleted report template omitting `## Drafts (Not Ready)` for issue triage).
- Live index counts from `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md`: `modules=45|policies=27|procedures=18|triggers=62|conflicts=0|errors=0`.
- Protocol validation and test pins:
  - `support-files/validate-protocol.sh`: checks `require_in` anchors for every procedure in `ai/procedures/*.md` (`POLICY_FLOOR=27` stays unchanged).
  - `tests/test-team-knowledge.sh`: pins `modules=45`, `policies=27`, `procedures=18`, `triggers=62`.
  - `tests/test-protocol-references.sh`: enforces globally unique `STEP-*` names across `AGENTS.md` and all `ai/procedures/*.md` files.
  - `tests/test-docs-audit.sh` and `tests/test-readme-shape.sh`: pin `v7.14.0` release banner in `README.md`, `ADR-INDEX` sync in `design-docs/protocol-decisions.md`, derived counts in `docs/simple-ai-workflow-slides.md` and `README.md`, and HTML slide deck rebuild sync.
- Clean working tree verified on `master` (`git status --short` empty before planning).

#### Depth

Size `M` (`ai-policy-issue-management.md` `### Plan`): Context, Decisions (ADR), Deltas, Acceptance Criteria with behavioral assertions, Verification, Risks and Rollback, and Close Sequence.

#### Context

- **Plugin discovery without touching `AGENTS.md`**: Adding `ai/procedures/triage-issues.md` registers `triage issues` and `triage open issues` via `STEP-PROTOCOL-INDEX` with zero edits to `AGENTS.md`.
- **Unified local plus upstream issue scope**:
  - Default mode inspects both `ai/issues/open/*.md` (tagged `[local]`) and configured upstream issues (tagged `[upstream]`) in one ranked queue, while honoring optional `local` or `upstream` qualifiers to narrow the scope.
  - `ai/issues/in-progress/*.md` is read only as dependency context and never ranked as open backlog.
  - When local issues exist and `local` is not forced, if an upstream git remote exists without an authenticated host CLI: when the user asked specifically for `upstream`, stop with an actionable CLI/auth error; when running default combined triage, triage local issues cleanly and record the unauthenticated/unavailable upstream tracker under `## Not Checked` so local triage still delivers value.
- **Six unique steps in `ai/procedures/triage-issues.md`**:
  1. `STEP-LOAD-ISSUE-TRIAGE-POLICY`: Load `ai-policy-triage.md` from **Workflow AI Policies Directory** in full.
  2. `STEP-RESOLVE-ISSUE-TRACKER-SCOPE`: Parse optional `local` or `upstream` qualifier (default: both local `ai/issues/open/` and configured upstream tracker); inspect git remote and configured provider CLIs (`gh`, `glab`, `az`, or host CLI in **User AI Settings Directory**) and run read-only auth check when upstream scope applies.
  3. `STEP-FETCH-ISSUE-INVENTORY`: Run Pass 1 read-only inventory capped at `30` open items sorted by security indicator, priority, and recent activity (recording total open count): read `ai/issues/open/*.md` (`[local]`), read `ai/issues/in-progress/*.md` strictly as dependency context, and query upstream issues via configured CLI (`gh issue list`, `glab issue list`, `az boards query`, etc., `[upstream]`).
  4. `STEP-VERIFY-ISSUE-CODEBASE-AND-DEPS`: Run Pass 2 targeted verification without full `PROCEDURE EXAMINE-CODEBASE`: check existing `codebase-skeleton-map-*.md` in **Project AI Knowledge Directory**, recent trunk commits, and referenced files/components to spot already-resolved issues (`Obsolete`), overlapping/duplicate issues (`Superseded`), unworkable or missing-criteria issues (`Invalid`), dependencies across local/`in-progress`/upstream items (`Depends on`, `Blocked by`, shared target components), verified security evidence, and `90`-day inactivity (`Stale`).
  5. `STEP-RANK-AND-WRITE-ISSUE-REPORT`: Order issues using the 4-tier rubric in `ai-policy-triage.md` (blocking prerequisites ahead of dependents) and write `ai/artifacts/YYYY-MM-DD_HH-MM_issue-triage.md` using the fixed bulleted template without `## Drafts (Not Ready)` and without markdown tables.
  6. `STEP-PRESENT-ISSUE-RECOMMENDATION`: Present the ordered summary and artifact path in chat, and recommend running `plan the issue <path or #N>` on the top unblocked issue.

#### Decisions (ADR)

- **ADR-L1 (Combined `[local]` and `[upstream]` default with graceful fallback)**: Combine `ai/issues/open/` and upstream issues by default, reading `ai/issues/in-progress/` solely as dependency context; fail hard when `upstream` is explicitly requested without an authenticated CLI, and record `## Not Checked` when running combined mode without an authenticated remote CLI while local tickets exist.
- **ADR-L2 (Omit `## Drafts (Not Ready)` in issue triage reports)**: Per `ai-policy-triage.md` (`## Report Format`), issue triage reports omit `## Drafts (Not Ready)` and use the remaining four fixed bulleted sections plus metadata header.
- **ADR-L3 (Protocol ADR and MINOR release `v7.15.0`)**: Per `ai-policy-meta.md`, append `## 2026-12-08: Issue triage combines local and upstream open tickets read-only` and its `ADR-INDEX` bullet to `design-docs/protocol-decisions.md`, and ship as MINOR `v7.15.0` (`18 -> 19` procedures, `62 -> 64` triggers).

#### Deltas

- Create `ai/procedures/triage-issues.md` (`PROCEDURE TRIAGE-ISSUES`, triggers `triage issues` and `triage open issues`, 6 unique `STEP-*` steps).
- Update `ai/policies/ai-policy-triage.md` (`## References`: `- PROCEDURE TRIAGE-PRS and PROCEDURE TRIAGE-ISSUES.`).
- Update `support-files/validate-protocol.sh`: add `require_in` anchor for `# PROCEDURE TRIAGE-ISSUES:` in `ai/procedures/triage-issues.md`.
- Create `tests/test-triage-issues.sh` (`git update-index --chmod=+x`): validate shape and `--triggers`, verify all 6 steps and `[local]`/`[upstream]`/`in-progress/`/`90`-day/`30`-item rules, test a combined local+mock `gh` dependency/obsolete fixture, test missing-CLI upstream failure vs local fallback, and verify the bulleted report shape without `## Drafts (Not Ready)` or tables.
- Update `tests/test-team-knowledge.sh`: update counts (`modules=46`, `policies=27`, `procedures=19`, `triggers=64`).
- Update `tests/test-docs-audit.sh`: add `ANNOUNCE7150` (`docs/announcements/v7.15.0.md` + release URL) and switch `README.md` banner assertion from `v7.14.0` (`absent`) to `v7.15.0` (`present`).
- Update `tests/test-readme-shape.sh`: update current announcement assertion from `v7.14.0.md` to `v7.15.0.md`.
- Update `design-docs/protocol-decisions.md`: add `## 2026-12-08: Issue triage combines local and upstream open tickets read-only` and mirror in `ADR-INDEX`.
- Update `docs/workflow-guide.md`: document `"triage issues"` alongside PR triage (Section 16) and add `"triage issues"` to `## 25. Common Instructions`.
- Update `docs/protocol-validation-system.md`: update `19` procedures and document `tests/test-triage-issues.sh`.
- Update `docs/simple-ai-workflow-slides.md` and rebuild `docs/slides/simple-ai-workflow-slides.html`: update `19 procedures`, `64 triggers`, `38 tests`, and add `"triage issues"` in Part 3 / Appendix.
- Create `docs/announcements/v7.15.0.md` and update `README.md` (banner pointing to `docs/announcements/v7.15.0.md`, `"triage issues"`, and counts `27 policies`, `19 procedures`, `64 triggers` in `v7.15.0`).
- Keep `AGENTS.md` untouched.

#### Acceptance Criteria

- **AC-1 (Procedure shape, trigger uniqueness, and zero `AGENTS.md` edits)**:
  - Behavioral assertion: `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-triage.md ai/procedures/triage-issues.md` exits 0; `--triggers` exits 0 with 0 conflicts; `--index` reports `summary|modules=46|policies=27|procedures=19|triggers=64|conflicts=0|errors=0`; `git diff -- AGENTS.md` is empty.
- **AC-2 (Local, upstream CLI, and `in-progress/` handling)**:
  - Behavioral assertion: `tests/test-triage-issues.sh` exercises a combined local `ai/issues/open/` + `in-progress/` + PATH-isolated mock `gh` issue fixture (`[local]` and `[upstream]` tags), verifies `upstream` fails cleanly when no CLI is authenticated, and verifies combined mode continues on local tickets when upstream is unavailable.
- **AC-3 (Targeted codebase check, unique steps, and bulleted `ai/artifacts/` report)**:
  - Behavioral assertion: `bash tests/test-protocol-references.sh` exits 0 with all 6 new `STEP-*` names unique; `tests/test-triage-issues.sh` asserts targeted verification without full `PROCEDURE EXAMINE-CODEBASE`, `90`-day staleness and `30`-item cap, and bulleted `ai/artifacts/YYYY-MM-DD_HH-MM_issue-triage.md` output omitting `## Drafts (Not Ready)` and containing zero markdown tables.
- **AC-4 (Validator, full suite, slides, and linters pass)**:
  - Behavioral assertion: `bash support-files/validate-protocol.sh`, `bash tests/run-all.sh` (38/38), `bash support-files/audit-slides.sh` (0 overflow), `shellcheck -S warning`, and `markdownlint-cli2` all exit 0.

#### Verification

- `git update-index --chmod=+x tests/test-triage-issues.sh`
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-triage.md ai/procedures/triage-issues.md`
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`
- `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md`
- `bash support-files/validate-protocol.sh`
- `bash tests/run-all.sh`
- `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh`
- `shellcheck -S warning support-files/validate-protocol.sh tests/test-triage-issues.sh tests/test-team-knowledge.sh tests/test-docs-audit.sh tests/test-readme-shape.sh`
- `~/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2 ai/policies/ai-policy-triage.md ai/procedures/triage-issues.md design-docs/protocol-decisions.md docs/workflow-guide.md docs/protocol-validation-system.md docs/simple-ai-workflow-slides.md docs/announcements/v7.15.0.md README.md`
- `gh release view v7.15.0` (after release publish)

#### Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-08_11-34_review-04.md`): `APPROVED` (0 Critical/Major/Minor findings).

#### Risks and Rollback

- **Risk**: Upstream providers use varying CLI shapes (`gh issue list`, `glab issue list`, `az boards query`). **Mitigation**: `triage-issues.md` checks configured host CLIs from `PATH` / **User AI Settings Directory**, runs read-only queries only, and degrades cleanly to `## Not Checked` or an actionable error if unauthenticated.
- **Risk**: Local and upstream trackers can hold duplicate copies of the same issue. **Mitigation**: `STEP-VERIFY-ISSUE-CODEBASE-AND-DEPS` checks `URL:` fields and summaries across both sources to avoid double-ranking or mark duplicates `Superseded`.
- **Rollback**: Work runs on `feature/issue-triage-procedure` before squash-merging to `master`; discard or revert on the branch before merge, or revert the single squash commit on `master` after human approval.

#### Close Sequence

- **Repository**: `KamranAzeem/Simple-AI-Workflow` (`/home/kamran/Projects/Personal/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Merge mode**: `direct`
- **Baseline chore commit on `master`** (executed at `PROCEDURE IMPLEMENT-PLAN` `STEP-PREFLIGHT` before opening the feature branch): stage and commit `ai/issues/open/issue-triage-procedure.md` and `ai/plans/issue-triage-procedure.md`, then verify a clean tree and matching baseline path list.
- **Feature branch**: `feature/issue-triage-procedure` (move `ai/issues/open/issue-triage-procedure.md` to `ai/issues/in-progress/issue-triage-procedure.md` on branch start).
- **Ticket close & checkpoint on branch**: run implementation peer review (`PROCEDURE RUN-PEER-REVIEW`) until `APPROVED`, attach this plan under `## Implementation Plan` in the ticket, replace the active plan link with `Plan attached below.`, delete `ai/plans/issue-triage-procedure.md`, move the ticket to `ai/issues/closed/issue-triage-procedure.md`, confirm or update `ai/knowledge/`, run `PROCEDURE WRITE-CHECKPOINT` on the branch, and commit on `feature/issue-triage-procedure`.
- **Terminal gate & ship**: confirm `feature/issue-triage-procedure` is >= 1 commit ahead of `master` and working tree is clean; run `STEP-SCRUB-OUTBOUND` on release notes; squash-merge `feature/issue-triage-procedure` to `master`; delete `feature/issue-triage-procedure`; push `master` to `origin`; create and push annotated tag `v7.15.0`; publish GitHub Release `v7.15.0` using `docs/announcements/v7.15.0.md`; verify via `gh release view v7.15.0` and post-merge `validate-protocol.sh` + `tests/run-all.sh`.
- **Evidence recorded at close**: `validate-protocol.sh` (8/8), `validate-policy-authoring.sh` (`modules=46`, `policies=27`, `procedures=19`, `triggers=64`, `conflicts=0`, `errors=0`), `tests/run-all.sh` (38/38), `audit-slides.sh` (0 overflow), `markdownlint-cli2` (0), `shellcheck -S warning` (0), implementation `review-NN` `APPROVED`, and `gh release view v7.15.0`.
