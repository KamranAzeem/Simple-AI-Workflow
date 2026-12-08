Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Add duplicate, codebase-reality, dependency, and provider CLI parity checks to issue management

Description:

## Problem

`ai-policy-issue-management.md` and `ai/procedures/manage-issues.md` do not check for duplicate tickets or already-fixed trunk behavior before filing or planning, lack a structured `Blocked by` / `Blocks` dependency field/check, and leave upstream tracker CLI selection (`gh`, `glab`, `az`, etc.) and local-shadow (`URL:` populated) sync rules underspecified.

## Scope

- **Duplicate and codebase-reality check**: during `STEP-TICKET` and `STEP-PLAN`, scan `ai/issues/open/`, `ai/issues/in-progress/`, and configured upstream trackers for overlapping issues, and run a targeted codebase/trunk check to avoid filing or planning already-resolved work.
- **Dependency tracking**: add optional `Blocked by` / `Blocks` guidance in `ai-policy-issue-management.md` and `ai/knowledge/issue-template.md`, and verify blockers during `STEP-PLAN`.
- **External tracker CLI parity and local/remote drift**: define read/write resolution using configured host CLIs (`gh`, `glab`, `az`, etc.) gated by `STEP-SCRUB-OUTBOUND` and explicit approval, and define how a local ticket with a populated `URL:` stays synchronized when closed or reopened.
- **Minor cleanup**: align `Reporter:` wording in `ai/knowledge/issue-template.md` with `Author Identity and Attribution` in `ai-policy-common.md`.
- Update `ai-policy-issue-management.md`, `ai/procedures/manage-issues.md`, `ai/knowledge/issue-template.md`, `design-docs/protocol-decisions.md`, tests, and docs during implementation.

## Acceptance criteria

- `manage-issues.md` and `ai-policy-issue-management.md` enforce duplicate/trunk-reality checks, dependency checks, configured upstream tracker CLI resolution (`gh`, `glab`, `az`, etc.), and local/external `URL:` sync rules.
- `tests/test-issue-policy.sh`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan attached below. Implemented on `feature/issue-management-dedup-dependencies-and-tracker-cli`; `review-17` (`APPROVED`). Ready for squash merge and `v7.17.0` release.

## Implementation Plan

# Plan: Issue management dedup, one-way dependency gating, and tracker CLI parity

## Goal

Update [ai-policy-issue-management.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-issue-management.md), [manage-issues.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/manage-issues.md), and [issue-template.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/knowledge/issue-template.md) without changing `AGENTS.md` or triggers to: (1) check for duplicate tickets and already-resolved trunk work before filing or planning; (2) add a one-way `Blocked by` header field (without `Blocks` to prevent dual-source-of-truth drift) and block `STEP-PLAN` by default on unresolved blockers with explicit user override; (3) formalize external tracker CLI resolution (`gh`, `glab`, `az`) and local-shadow (`URL:`) sync gated by `STEP-SCRUB-OUTBOUND` and explicit approval; and (4) align `Reporter:` in `issue-template.md` with `Author Identity and Attribution`.

## Evidence

- [issue-management-dedup-dependencies-and-tracker-cli.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/issues/open/issue-management-dedup-dependencies-and-tracker-cli.md): defines scope and acceptance criteria (`P2`, `M`).
- [ai-policy-issue-management.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-issue-management.md): `### Ticket Fields`, `### Ticket Content`, `### Plan`, and `### Work-Item Invariants` currently omit `Blocked by`, duplicate/trunk-reality checks, blocked-planning gating, and `URL:` local-shadow synchronization.
- [manage-issues.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/manage-issues.md): `STEP-TICKET`, `STEP-POST-TICKET`, and `STEP-PLAN` do not specify duplicate/trunk scanning, `Blocked by` verification, configured host CLI resolution (`gh`, `glab`, `az`), or `URL:` sync fallback.
- [issue-template.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/knowledge/issue-template.md): lacks `Blocked by:` in the ticket format and field rules, and currently says `Reporter: <name / AI assistant name>`, conflicting with `Author Identity and Attribution` in `ai-policy-common.md`.
- [triage-issues.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/procedures/triage-issues.md): already maps one-way `Blocked by` edges across `[local]` and `[upstream]` items without storing `Blocks:`.
- [test-issue-policy.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-issue-policy.sh): asserts existing anchors on `ai-policy-issue-management.md`, `manage-issues.md`, and `issue-template.md`; can be extended in place without changing the `39` test-script count.
- [test-docs-audit.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-docs-audit.sh) and [test-readme-shape.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-readme-shape.sh): check `README.md` announcement link (`docs/announcements/v7.17.0.md`) and `ADR-INDEX` sync in [protocol-decisions.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/design-docs/protocol-decisions.md).

## Depth

Light plan (`Context` plus `Acceptance Criteria`) per `ai-policy-issue-management.md` for an `M` (`P2`) ticket.

## Context

Grilling Rounds 1 and 2 locked five design decisions with the user:

1. **Duplicate and already-resolved checks (`STEP-TICKET` and `STEP-PLAN`)**: scan `ai/issues/open/`, `ai/issues/in-progress/`, and authenticated upstream trackers (`gh`, `glab`, `az`), and check recent trunk commits, any existing `codebase-skeleton-map-*.md`, and referenced files. When an overlapping ticket or already-resolved behavior is found, surface the matching ticket, PR, or commit and ask whether to update the existing item, close/skip as duplicate or obsolete, or continue with a scoped ticket.
2. **One-way `Blocked by` header field (no `Blocks`)**: add `Blocked by` as a required header field in `### Ticket Fields` and `ai/knowledge/issue-template.md` (empty when none; absent keys on pre-existing tickets treated as empty). Do not store `Blocks:` anywhere, because reverse links are moving state that causes dual-source-of-truth drift; derive what a ticket unblocks at read time by scanning `Blocked by` across open items.
3. **Blocked planning behavior (`STEP-PLAN`)**: check all entries in `Blocked by` against `ai/issues/open/`, `ai/issues/in-progress/`, and authenticated upstream trackers. If any blocker is unresolved, stop and refuse planning by default, list the blockers, and recommend planning an unblocked prerequisite first; proceed only on explicit user override, recording the open blocker risk in `## Risks and Rollback`.
4. **External tracker CLI parity, local-shadow (`URL:`) sync, and `Reporter:` alignment**: use configured host CLIs (`gh`, `glab`, `az`, or a CLI in **User AI Settings Directory**) read-only for lookup, run `STEP-SCRUB-OUTBOUND` and get explicit approval before mutating the upstream tracker when creating, commenting on, closing, or reopening an external ticket or a local ticket with a populated `URL:`, and fall back to moving the local file plus printing the manual URL/comment when no authenticated CLI exists. Update `Reporter:` in `issue-template.md` to `<human user name>` (no AI assistant name).
5. **Severity, size, and release version**: lock `P2` / `M`, releasing `v7.17.0` (`MINOR`) upon implementation.

## Decisions (ADR)

Add one dated decision entry to `design-docs/protocol-decisions.md` (and mirror it in `ADR-INDEX`):

- **2026-12-08: Issue management adds duplicate checks, one-way Blocked by gating, and tracker CLI parity**
  - Adds duplicate and trunk-reality checks to `STEP-TICKET` and `STEP-PLAN`, surfaces matches, and asks whether to update, close/skip, or continue scoped.
  - Adds `Blocked by` as a one-way required header field on new tickets (empty when none; absent keys on legacy tickets treated as empty) and intentionally omits `Blocks` to avoid dual-source-of-truth drift.
  - Blocks `STEP-PLAN` by default when any `Blocked by` item is unresolved, allowing planning only on explicit user override with the risk recorded in `## Risks and Rollback`.
  - Formalizes `gh`, `glab`, and `az` host CLI parity and local-shadow (`URL:`) sync gated by `STEP-SCRUB-OUTBOUND` and explicit approval (with manual URL fallback), aligns `Reporter:` in `issue-template.md` with `Author Identity and Attribution`, and ships as `v7.17.0` (`MINOR`).

## Deltas

- `ai/policies/ai-policy-issue-management.md`:
  - `### Ticket Fields`: add `Blocked by` to the field list; define it as one-way comma-separated prerequisite ticket paths, slugs, or `#N` references (empty when none; omit `Blocks`); treat an absent `Blocked by` key on a pre-existing ticket as empty; state that `Reporter` carries the human user identity per `ai-policy-common.md` (`Author Identity and Attribution`).
  - `### Ticket Content`: require duplicate scanning (`ai/issues/open/`, `ai/issues/in-progress/`, and authenticated upstream trackers) and a targeted trunk/codebase check before creating or planning, surfacing matches and asking before proceeding; state that external tracker operations use configured host CLIs (`gh`, `glab`, `az`, or a CLI in **User AI Settings Directory**) gated by outbound scrub and explicit approval.
  - `### Plan`: require checking `Blocked by` during planning, stopping by default with a blocker list and prerequisite recommendation when any blocker is unresolved, and proceeding only on explicit user override with the blocker risk recorded under `## Risks and Rollback`.
  - `### Work-Item Invariants`: specify that when closing or reopening a local ticket with a populated `URL:`, sync the upstream ticket via the configured host CLI after outbound scrub and explicit approval, or print the manual URL and comment when no authenticated CLI exists.
  - Keep all touched sections compliant with `ai-policy-meta.md` (`### Rule Structure`, `### Normative Language`) and preserve all existing `test-issue-policy.sh` anchors.
- `ai/procedures/manage-issues.md`:
  - `STEP-TICKET`: resolve configured host CLIs (`gh`, `glab`, `az`, or **User AI Settings Directory** CLI) read-only when upstream access exists; scan `ai/issues/open/`, `ai/issues/in-progress/`, upstream issues, recent trunk history, and referenced files for duplicates or already-resolved work before drafting, asking the user when a match is found.
  - `STEP-POST-TICKET`: support host CLI mutations for external issues and local tickets with a populated `URL:` after `STEP-SCRUB-OUTBOUND` and explicit approval, falling back cleanly to local file move plus manual URL/comment output when no authenticated CLI exists.
  - `STEP-PLAN`: verify `Blocked by` targets (`open/`, `in-progress/`, or upstream), stop by default if any blocker is unresolved unless overridden by the user (recording override risk in `## Risks and Rollback`), and re-check trunk/codebase reality before drafting the plan.
- `ai/knowledge/issue-template.md`:
  - Add `Blocked by:` after `URL:` in the sample ticket block and document `Blocked by` under `## Field rules` (one-way prerequisites; empty when none; absent on older tickets treated as empty; no `Blocks:` reverse field).
  - Change `Reporter: <name / AI assistant name>` to `Reporter: <human user name>` and update its field rule to match `Author Identity and Attribution` (`ai-policy-common.md`).
- `tests/test-issue-policy.sh`:
  - Keep all existing assertions and add checks for: `Blocked by` in `ai-policy-issue-management.md` and `ai/knowledge/issue-template.md`, absence of `Blocks:` field in `issue-template.md`, `Reporter: <human user name>`, duplicate/trunk-reality checks, `STEP-PLAN` default blocker stop + override, host CLI (`gh`, `glab`, `az`) + `URL:` sync and manual fallback, `validate-policy-authoring.sh` passing on both modules, and a `PATH`-isolated mock `gh` issue lookup/close dry-check.
- `design-docs/protocol-decisions.md`: append `2026-12-08` ADR and `ADR-INDEX` line.
- `docs/workflow-guide.md`: update `## 16. Issue Management and Delivery` with duplicate/trunk checks, one-way `Blocked by` gating (block by default with override), and `URL:` sync via configured CLIs.
- `docs/announcements/v7.17.0.md` and `README.md`: add `v7.17.0` announcement (first-person voice, outbound-scrubbed) and update `README.md` top banner (`v7.17.0`) and bottom version label (`v7.16.1` -> `v7.17.0`, `<= 250` lines).
- `tests/test-docs-audit.sh` and `tests/test-readme-shape.sh`: update `v7.16.1` banner assertion to `v7.17.0` and assert `docs/announcements/v7.17.0.md` exists and records its release URL.

## Acceptance Criteria

1. **AC-1 (Duplicate and codebase-reality checks)**: `ai-policy-issue-management.md` and `manage-issues.md` require checking `ai/issues/open/`, `ai/issues/in-progress/`, authenticated upstream trackers, recent trunk history, and referenced files before filing or planning, surfacing matches and asking before proceeding.
   - *Behavioral assertion*: `tests/test-issue-policy.sh` fails if duplicate/trunk-reality scan rules or user confirmation on matches are absent from the policy or procedure.
2. **AC-2 (One-way `Blocked by` field and blocked-planning gate)**: `ai-policy-issue-management.md` and `ai/knowledge/issue-template.md` require `Blocked by` (one-way only; empty when none; absent on old tickets treated as empty; no `Blocks` field), and `STEP-PLAN` stops by default when any blocker is unresolved unless explicitly overridden by the user.
   - *Behavioral assertion*: `tests/test-issue-policy.sh` fails if `Blocked by` is missing from `### Ticket Fields` or `issue-template.md`, if `Blocks:` is added to the template, or if `STEP-PLAN` lacks default blocker gating with explicit override.
3. **AC-3 (External tracker CLI parity, `URL:` sync, and `Reporter:` alignment)**: `manage-issues.md` and `ai-policy-issue-management.md` define configured host CLI (`gh`, `glab`, `az`) lookup and `STEP-SCRUB-OUTBOUND`-gated mutations plus local-shadow (`URL:`) sync with manual URL fallback, and `issue-template.md` requires human-only `Reporter`.
   - *Behavioral assertion*: `tests/test-issue-policy.sh` exercises a `PATH`-isolated mock `gh` issue view/list check, confirms `Reporter: <human user name>` in `issue-template.md`, and checks `URL:` sync + manual fallback clauses.
4. **AC-4 (Authoring standard, docs, and suite integrity)**: `ai-policy-issue-management.md` and `manage-issues.md` pass `validate-policy-authoring.sh`, `validate-protocol.sh` passes `8/8`, `markdownlint-cli2` reports `0` issues, and `tests/run-all.sh` passes `39/39`.
   - *Behavioral assertion*: `bash tests/test-issue-policy.sh`, `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-issue-management.md ai/procedures/manage-issues.md`, `bash support-files/validate-protocol.sh`, `markdownlint-cli2`, and `bash tests/run-all.sh` all exit `0`.

## Verification

- `bash tests/test-issue-policy.sh` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-issue-management.md ai/procedures/manage-issues.md` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect `0` conflicts)
- `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md` (expect `modules=46|policies=27|procedures=19|triggers=64|conflicts=0|errors=0`)
- `bash support-files/validate-protocol.sh` (expect `8/8`)
- `npx markdownlint-cli2` on changed markdown files (expect `0` issues)
- `bash tests/run-all.sh` (expect `PASSED: 39 test scripts`)

## Peer Review Log

- Round 1 (`2026-12-08_15-54_review-15.md`): **CHANGES REQUESTED** (1 Major: include `ai/state/progress.md`, `ai/state/context.md`, and `ai/daily-checkpoints/2026-12-08.md` in the `## Close Sequence` baseline chore commit path list). Fixed in plan.
- Round 2 (`2026-12-08_15-55_review-16.md`): **APPROVED**.

## Risks and Rollback

- **Risk**: Updating `### Ticket Fields` or `ai/knowledge/issue-template.md` could break existing assertions in `tests/test-issue-policy.sh` or `tests/test-protocol-references.sh`, or cause `Blocked by` syntax mismatch with `triage-issues.md`.
  - **Mitigation**: preserve all existing `test-issue-policy.sh` anchors verbatim, keep `Blocked by` comma-separated compatible with `triage-issues.md`, and run `tests/run-all.sh`.
- **Risk**: `issue-template.md` is a knowledge file exempt from knowledge headers (`### Knowledge File Standards`), so edits must keep its exemption intact.
  - **Mitigation**: do not add a `> **Knowledge file.**` header to `issue-template.md` and verify `tests/test-knowledge-repair-fixture.sh`.
- **Rollback**: all changes live on `feature/issue-management-dedup-dependencies-and-tracker-cli` before squash merge; revert the single squash commit on `master` if post-merge rollback is needed.

## Close Sequence

- **Repo**: `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Baseline chore commit (on `master` before opening feature branch)**: `ai/state/progress.md`, `ai/state/context.md`, `ai/daily-checkpoints/2026-12-08.md`, `ai/issues/open/issue-management-dedup-dependencies-and-tracker-cli.md`, `ai/plans/issue-management-dedup-dependencies-and-tracker-cli.md`
- **Feature branch**: `feature/issue-management-dedup-dependencies-and-tracker-cli`
- **Merge mode**: `direct` (squash merge to `master`, delete feature branch, push `master`)
- **Ticket**: move `ai/issues/open/issue-management-dedup-dependencies-and-tracker-cli.md` -> `in-progress/` -> `closed/` with `## Implementation Plan` attached and plan file deleted on the branch before squash merge
- **Release**: `v7.17.0` (`MINOR`) annotated tag on `master` after squash merge, push tag, publish GitHub Release `v7.17.0` after outbound scrub check
- **Checkpoint**: run `PROCEDURE WRITE-CHECKPOINT` on the feature branch before the branch commit
- **Evidence**: `test-issue-policy.sh` exit `0`, `validate-policy-authoring.sh` exit `0`, `validate-protocol.sh` `8/8`, `markdownlint-cli2` `0` issues, `tests/run-all.sh` `39/39`
