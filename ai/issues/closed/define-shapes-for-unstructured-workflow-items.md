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
2026-12-08: Grilling Round 1 settled the four remaining items (coordination board template in `ai-policy-handoff.md` with common pointer and bootstrap usage; `tickets/*.md` dedicated status-shadow shape exempt from standard knowledge headers; lightweight flat-bullet `manifest.md` one-run receipt compatible with future scoped repair with zero delta files; `ai/notes/` and `ai/pending/` freeform exemptions plus `release-practices.md` announcement skeleton; `v7.18.2` PATCH release). Security/compliance waivers (`v7.16.0`) and codebase maps plus refactor changelogs (`v7.18.0`, `v7.18.1`) already shipped on `master` and are dropped from scope. Plan attached below.

## Implementation Plan

```markdown
# Plan: Define Explicit Shapes for Remaining Unstructured Workflow Items

## Goal

Formalize normative shapes and documented freeform exemptions for the four remaining unstructured workflow items (`ai/shared/coordination.md`, `ai/knowledge/tickets/*.md`, `ai/artifacts/knowledge-repair-<date>/manifest.md`, `ai/notes/` plus `ai/pending/`, and `docs/announcements/vX.Y.Z.md`) while keeping `AGENTS.md` untouched and dropping the two items already shipped in `v7.16.0` and `v7.18.x`.

## Evidence

- `ai/issues/open/define-shapes-for-unstructured-workflow-items.md`: defines the original scope; security/compliance waivers (`## Accepted Risks / Waivers` in `ai/policies/ai-policy-code-review.md`, shipped `v7.16.0`) and codebase maps plus refactor changelogs (`v7.18.0`, `v7.18.1`) are already closed on `master`.
- `ai/policies/ai-policy-handoff.md` and `ai/shared/coordination.md`: `coordination.md` defines `# Agent Coordination Board`, `## Ownership Model`, `## Active Tasks`, and `## Protocol` (`Claim`, `Clear`, `Atomic Update`), while `ai/procedures/bootstrap-project.md` (`STEP-CREATE-MISSING-FILES`) creates it without referencing a canonical template.
- `ai/policies/ai-policy-common.md`, `tests/test-common-prose-shape.sh`, and `tests/test-common-boundary.sh`: forbid naming `ai-policy-*.md` in the common policy, require single-sentence rules without banned normative words, and allow pointing to `"the handoff contract"`.
- `ai/policies/ai-policy-knowledge.md` and `tests/test-knowledge-repair-fixture.sh`: `### Ticket File Scope` constrains `tickets/*.md` content and exempts `tickets/` from the 50-file threshold, while the fixture writes `Tracker-State: Done` and `# Ticket T-1` without the `> **Knowledge file.**` header; `### Knowledge Repair Conservation Contract` specifies manifest row fields in prose without a literal template block.
- `ai/knowledge/release-practices.md` and `docs/announcements/v7.18.1.md`: describe release announcement rules in prose matching the live `# vX.Y.Z` layout without a literal skeleton block.
- `ai/issues/open/reduce-repair-state-and-knowledge-time-and-token-cost.md`: open `P2` ticket evaluating scoped repair (skipping compliant files in place with zero delta files); a lightweight one-run manifest template with an optional `Skipped compliant` summary stays compatible.

## Depth

`M` ticket: Context plus Acceptance Criteria, Plan Decisions (ADR), Deltas, Behavioral Verification, and Close Sequence.

## Context

Grilling Round 1 (`2026-12-08`) settled four design choices:

1. **Coordination board (`ai/shared/coordination.md`)**: Keep the normative `## Coordination Board Template` literal artifact in `ai/policies/ai-policy-handoff.md` (with hyphenated entry format and no em dashes), add a one-line pointer to `"the handoff contract"` in `ai/policies/ai-policy-common.md` (`## Agent-to-Agent (A2A) Coordination`), and update `ai/procedures/bootstrap-project.md` (`STEP-CREATE-MISSING-FILES`) to initialize missing boards from that template.
2. **Knowledge ticket shadows (`ai/knowledge/tickets/*.md`)**: Add `### Ticket Shadow Shape` in `ai/policies/ai-policy-knowledge.md` with a literal `# Ticket <ID>: <Summary>` block (`Tracker-State`, `URL`, `## Context`, `## Decisions and Outcomes`, `## Blockers`, `## References`, `## Closing Conditions`) and explicitly exempt `tickets/` files from the `> **Knowledge file.**` header and `## Rule or Fix`, `## Why`, and `## Verify` sections.
3. **Knowledge repair manifest (`ai/artifacts/knowledge-repair-<date>/manifest.md`)**: Add `### Knowledge Repair Manifest Template` in `ai/policies/ai-policy-knowledge.md` with a flat-bullet literal block (`Store`, `Counts`, `Backups`, optional `Skipped compliant`, and `## Items` rows preserving `old ID`, `old location`, `new location`, `disposition`, and `one-line reason`) and align `tests/test-knowledge-repair-fixture.sh` output with that shape.
4. **Freeform exemptions, release announcements, and release (`v7.18.2`)**: Document `ai/notes/` and `ai/pending/` as freeform working areas exempt from fixed content shapes in `ai/policies/ai-policy-common.md` and `ai/knowledge/scope-vocabulary-and-storage-roots.md`, add a literal `# vX.Y.Z` skeleton block to `ai/knowledge/release-practices.md`, update `docs/workflow-guide.md`, `README.md`, and `tests/test-docs-audit.sh` / `tests/test-readme-shape.sh`, and ship as `v7.18.2` (`PATCH`, no trigger, procedure count, or `AGENTS.md` change).

## Decisions (ADR)

- **Decision**: Place `## Coordination Board Template` in `ai-policy-handoff.md` rather than `ai-policy-common.md` or `bootstrap-project.md` alone; add only a single-sentence pointer in `ai-policy-common.md`.
  - **Context**: `ai-policy-common.md` is always loaded at boot and cannot name `ai-policy-*.md` files, while both `bootstrap-project.md` and handoff receivers need one authoritative coordination-board format.
  - **Consequence**: Boot token cost grows by one line, and `ai-policy-handoff.md` owns both templates used for multi-agent coordination.
- **Decision**: Give `ai/knowledge/tickets/*.md` a dedicated literal status-shadow shape and exempt `tickets/` from the standard knowledge header and lesson sections; give `manifest.md` a flat-bullet template with an optional `Skipped compliant` summary line.
  - **Context**: Customer ticket shadows already use `Tracker-State:` in `tests/test-knowledge-repair-fixture.sh` and carry customer status rather than reusable lessons, while the open `P2` repair-cost ticket may skip compliant files.
  - **Consequence**: Ticket shadows no longer fail or trigger false repair warnings for missing lesson headers, and the manifest template stays compatible with future incremental repair.
- **Decision**: Document `ai/notes/` and `ai/pending/` as freeform in `ai-policy-common.md` and `ai/knowledge/scope-vocabulary-and-storage-roots.md`, add the announcement skeleton to `ai/knowledge/release-practices.md`, and ship as `v7.18.2` (`PATCH`).
  - **Context**: Both directories are intentionally scratch/parked storage excluded from boot scans, release announcements already share one structure across `docs/announcements/`, and no new triggers or procedures are added.
  - **Consequence**: Protocol counts stay `27` policies, `19` procedures, and `66` triggers, while `AGENTS.md` stays untouched.

## Deltas

- `ai/policies/ai-policy-handoff.md`: Update `## Scope` and `## Load Behavior` to cover `## Coordination Board Template` when creating or updating `ai/shared/coordination.md`, and add `## Coordination Board Template` with a designated normative literal `# Agent Coordination Board` block (using `## Ownership Model`, `## Active Tasks`, `## Protocol`, and hyphenated `- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - ...` / `DONE:` entries without em dashes or tables).
- `ai/policies/ai-policy-common.md`: Update `## Agent-to-Agent (A2A) Coordination` item 3 (`**Task Claiming**`) to reference the template and entry format in the handoff contract; add one single-sentence bullet under `## Universal Operational Guardrails` (`Verbose File Naming`) exempting `ai/notes/` and `ai/pending/` from fixed content shapes for freeform notes and parked items. Preserve all `tests/test-common-prose-shape.sh` and `tests/test-common-boundary.sh` rules.
- `ai/procedures/bootstrap-project.md`: Update `STEP-CREATE-MISSING-FILES` to load `ai-policy-handoff.md` and initialize the **Project Coordination File** from `## Coordination Board Template` when missing.
- `ai/policies/ai-policy-knowledge.md`:
  - In `## Knowledge File Standards`, explicitly exempt `tickets/` files from the `> **Knowledge file.**` header and `## Rule or Fix`, `## Why`, and `## Verify` sections.
  - Add `### Ticket Shadow Shape` right after `### Ticket File Scope` designating the literal `# Ticket <ID>: <Summary>` block (`Tracker-State: Open | In-Progress | Done`, `URL:`, `## Context`, `## Decisions and Outcomes`, `## Blockers`, `## References`, `## Closing Conditions`).
  - Add `### Knowledge Repair Manifest Template` under `### Knowledge Repair Conservation Contract` designating the literal `# Knowledge Repair Manifest YYYY-MM-DD` flat-bullet block (`Store`, `Counts`, `Backups`, optional `Skipped compliant`, and `## Items`).
- `ai/knowledge/scope-vocabulary-and-storage-roots.md`: Under `### The storage boundary`, add a bullet documenting that `ai/notes/` and `ai/pending/` are intentionally freeform local areas excluded from boot scans and fixed content shapes.
- `ai/knowledge/release-practices.md`: Under `### Versioning and announcement`, add a `### Announcement template` fenced skeleton matching `docs/announcements/v7.18.1.md` (`# vX.Y.Z`, opening summary, `Why this matters:`, bullet points, `Release:`, `Upgrade:`).
- `docs/workflow-guide.md`: Update `## 3. Task Handoffs` / `### Agent Collaboration`, `## 23. Knowledge File Standards and Repair` (noting `tickets/*.md` shadow format and `manifest.md` shape), and `## 1` / `## 13` (noting `ai/notes/` and `ai/pending/` stay freeform).
- `docs/announcements/v7.18.2.md` & `README.md`: Draft the `v7.18.2` announcement, banner text, and GitHub release body in a temp file first per `ai/knowledge/release-practices.md` (running `STEP-SCRUB-OUTBOUND` before publishing), then write `docs/announcements/v7.18.2.md` and update the `README.md` announcement banner and version reference (`v7.18.2`).
- `design-docs/protocol-decisions.md`: Append a dated `2026-12-08` ADR entry and its mirrored `ADR-INDEX` line recording the formalized shapes for coordination boards, ticket shadows, repair manifests, freeform directories, and release announcements (`v7.18.2`, `PATCH`).
- `tests/test-knowledge-repair-fixture.sh`: Update simulated `tickets/` (`t-1.md`, `t-2.md`) and `manifest.md` outputs to match the new literal shapes while preserving existing assertions (`removed as incident evidence`, `split by topic`, `retired`), and assert `ai-policy-knowledge.md` defines `### Ticket Shadow Shape`, `### Knowledge Repair Manifest Template`, and the `tickets/` header/section exemption.
- `tests/test-create-handoff.sh`: Add assertions verifying `## Coordination Board Template` in `ai-policy-handoff.md` (required headings, hyphenated entry format, no em dashes, no tables) and `STEP-CREATE-MISSING-FILES` loading `ai-policy-handoff.md` in `ai/procedures/bootstrap-project.md`.
- `tests/test-common-prose-shape.sh`: Add an anchor check verifying `ai/notes/` and `ai/pending/` freeform exemptions in `ai-policy-common.md`.
- `tests/test-docs-audit.sh` and `tests/test-readme-shape.sh`: Verify `docs/announcements/v7.18.2.md`, the `README.md` banner flip (`v7.18.1` -> `v7.18.2`), `ai/notes/` and `ai/pending/` freeform exemptions in `scope-vocabulary-and-storage-roots.md`, and `### Announcement template` in `ai/knowledge/release-practices.md`.

## Acceptance Criteria

1. **Coordination board shape (`ai/shared/coordination.md`)**: `ai-policy-handoff.md` defines `## Coordination Board Template` as a normative literal artifact with `# Agent Coordination Board`, `## Ownership Model`, `## Active Tasks`, and `## Protocol` (claim/clear hyphenated format, no em dashes, no tables), `ai-policy-common.md` points to the handoff contract without naming any `ai-policy-*.md` file, and `bootstrap-project.md` references `ai-policy-handoff.md` when creating a missing board.
   - *Behavioral assertion*: `tests/test-create-handoff.sh` checks `ai-policy-handoff.md` and `ai/procedures/bootstrap-project.md` for the template headings, hyphenated entry markers, absence of em dashes/tables in the template block, and `tests/test-common-prose-shape.sh` plus `tests/test-common-boundary.sh` pass.
2. **Knowledge ticket shadow shape (`ai/knowledge/tickets/*.md`)**: `ai-policy-knowledge.md` exempts `tickets/` from the `> **Knowledge file.**` header and `## Rule or Fix`/`## Why`/`## Verify` sections and defines `### Ticket Shadow Shape` as a literal artifact compatible with `Tracker-State:`.
   - *Behavioral assertion*: `tests/test-knowledge-repair-fixture.sh --all` passes with a `tickets/` file following `### Ticket Shadow Shape` (verified without `> **Knowledge file.**` header) and fails if the policy drops `### Ticket Shadow Shape` or the `tickets/` exemption.
3. **Knowledge repair manifest shape (`ai/artifacts/knowledge-repair-<date>/manifest.md`)**: `ai-policy-knowledge.md` defines `### Knowledge Repair Manifest Template` as a flat-bullet literal block containing `Store`, `Counts`, `Backups`, optional `Skipped compliant`, and `## Items` lines (`old ID`, `old location`, `new location`, `disposition`, `reason`).
   - *Behavioral assertion*: `tests/test-knowledge-repair-fixture.sh --all` generates a `manifest.md` matching `### Knowledge Repair Manifest Template` and asserts the template headings and fields in `ai-policy-knowledge.md`.
4. **Freeform directory exemptions (`ai/notes/`, `ai/pending/`) and release announcement skeleton (`docs/announcements/vX.Y.Z.md`)**: `ai-policy-common.md` and `ai/knowledge/scope-vocabulary-and-storage-roots.md` state `ai/notes/` and `ai/pending/` are exempt from fixed content shapes, and `ai/knowledge/release-practices.md` includes a literal `# vX.Y.Z` announcement skeleton matching `docs/announcements/v7.18.2.md`.
   - *Behavioral assertion*: `tests/test-docs-audit.sh` and `tests/test-readme-shape.sh` verify `docs/announcements/v7.18.2.md` (matching the skeleton), `README.md` banner update, `ai/notes/` plus `ai/pending/` exemptions, and `release-practices.md` skeleton presence.
5. **Validators, authoring rules, ADR index, and suite**: All protocol validators, linters, and tests pass without modifying `AGENTS.md`, `27` policies, `19` procedures, or `66` triggers.
   - *Behavioral assertion*: `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`, `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`, `markdownlint-cli2` on changed files, `shellcheck -S warning` on changed scripts, and `bash tests/run-all.sh` all exit `0`.

## Verification

- `bash support-files/validate-protocol.sh` (expect 8/8 pass)
- `bash support-files/validate-policy-authoring.sh AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect 0 violations)
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect 0 conflicts)
- `bash tests/test-common-prose-shape.sh && bash tests/test-common-boundary.sh && bash tests/test-create-handoff.sh && bash tests/test-knowledge-repair-fixture.sh --all`
- `bash tests/run-all.sh` (expect all 40 test scripts pass)
- `shellcheck -S warning tests/test-create-handoff.sh tests/test-knowledge-repair-fixture.sh tests/test-docs-audit.sh tests/test-readme-shape.sh`
- `~/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2` on all modified and new markdown files (expect 0 issues)

## Peer Review Log

- **Round 1 (`2026-12-08_18-50_review-23.md`)**: `CHANGES REQUESTED` (0 Critical, 0 Major, 3 Minor: remove conditional `BOOTSTRAP-PROJECT` reference bullet from `ai-policy-knowledge.md` delta, pin exact test files instead of `"e.g."`, and explicitly note temp-file release-draft + `STEP-SCRUB-OUTBOUND` flow in `## Deltas` and `## Close Sequence`). Fixed all three Minor items.
- **Round 2 (`2026-12-08_18-52_review-24.md`)**: `APPROVED` (0 Critical, 0 Major, 0 Minor). All `### Plan Template` sections, behavioral assertions, ADR entry requirement, and `## Close Sequence` bindings verified.
- **Round 3 (`2026-12-08_18-55_review-25.md`)**: `APPROVED` (0 Critical, 0 Major, 0 Minor). Clarified `manifest.md` is a single-run audit receipt with zero delta files after user's no-deltas note.

## Risks and Rollback

- **Risk**: Updating `ai-policy-common.md` could accidentally trip `tests/test-common-prose-shape.sh` (banned words or multi-sentence bullets) or `tests/test-common-boundary.sh` (naming `ai-policy-*.md`).
  - **Mitigation**: Reference `"the handoff contract"` in `ai-policy-common.md`, keep every new/edited rule strictly one sentence without banned words, and run both `test-common-prose-shape.sh` and `test-common-boundary.sh` immediately.
- **Risk**: `tests/test-knowledge-repair-fixture.sh` previously wrote a custom `- file: action` manifest; changing it must preserve existing assertions (`removed as incident evidence`, `split by topic`, `retired`) while adopting the formal template.
  - **Mitigation**: Keep those exact disposition keywords inside the formal `## Items` lines in `tests/test-knowledge-repair-fixture.sh`.
- **Rollback**: All changes stay on branch `feature/define-shapes-for-unstructured-workflow-items` until squash-merged; resetting or deleting the branch restores `master` cleanly.

## Close Sequence

- **Repo**: `KamranAzeem/Simple-AI-Workflow` (`/home/kamran/Projects/Personal/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Branch**: `feature/define-shapes-for-unstructured-workflow-items` (opened only at `PROCEDURE IMPLEMENT-PLAN`)
- **Merge mode**: `direct` (from `## Merge Policy` in `ai-customization.md`; squash-merge to `master`, delete feature branch, push `origin master`)
- **Baseline chore commit on `master` (at `implement the plan` start)**: stage and commit current working-tree checkpoint files (`ai/state/progress.md`, `ai/state/context.md`, `ai/daily-checkpoints/2026-12-08.md`) plus planning records (`ai/issues/open/define-shapes-for-unstructured-workflow-items.md`, `ai/plans/define-shapes-for-unstructured-workflow-items.md`) after clean-tree/path-list check.
- **Ticket**: `ai/issues/open/define-shapes-for-unstructured-workflow-items.md` (move to `ai/issues/in-progress/` on branch; attach plan under `## Implementation Plan`, replace active plan link with `Plan attached below.`, move to `ai/issues/closed/` and delete `ai/plans/define-shapes-for-unstructured-workflow-items.md` before branch commit).
- **Release**: `v7.18.2` (`PATCH`), drafting the announcement, banner, and GitHub release body in a temp file and running `STEP-SCRUB-OUTBOUND` first, then tagging (`git tag -a v7.18.2 -m "..."`) and pushing after squash-merge to `master`, and publishing via `gh release create v7.18.2`.
- **Verification evidence**: `validate-protocol.sh` 8/8, `validate-policy-authoring.sh` 0 errors, `tests/run-all.sh` 40/40 passed, `test-knowledge-repair-fixture.sh --all` passed, `markdownlint-cli2` 0 issues, `shellcheck -S warning` 0 warnings.
```
