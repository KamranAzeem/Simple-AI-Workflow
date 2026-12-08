Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: L)
Label:
URL:
Summary: Reduce the time and token cost of repair state files and repair knowledge files

Description:

## Problem

End users report that running `repair knowledge files` and `repair state files`, especially `repair knowledge files`, burns roughly two days of subscription quota and takes over an hour on stronger models. Current doc notes (`README.md`, `docs/setup.md`, `docs/workflow-guide.md`) only advise running repairs outside focus time on a lower-cost model; the underlying procedure cost has not been addressed.

## Observed Cost Drivers

- **Full-corpus mandatory pass in `repair knowledge files`**: `STEP-INDEX-KNOWLEDGE-CORPUS` reads every file in full across the selected store (`project`, `user`, or `both`), `STEP-AUDIT-KNOWLEDGE` checks every file, `STEP-BUILD-KNOWLEDGE-MANIFEST` builds an atomic item-by-item manifest row in memory for every old item across all files, `STEP-WRITE-KNOWLEDGE-CANDIDATE` rewrites candidates, `STEP-VERIFY-KNOWLEDGE-CANDIDATE` re-verifies every item, and `STEP-REVIEW-KNOWLEDGE-REPAIR` runs an independent peer review over both old and new files.
- **No cheap pre-filter or incremental scope**: healthy, compliant files (valid canonical header, under 15,000 bytes, above 3,000 bytes, no tables, no bookkeeping/pointers) still go through the full read, manifest, and review loop when a store is repaired.
- **Per-item condensation and identifier diff in `repair state files`**: when state files exceed 30,720 bytes or 300-character item lines, each line is condensed via diary append, 3-line stub generation, and full identifier diff, plus full header/order/mirror checks.

## Candidate Approaches to Evaluate During Planning

- **Cheap deterministic pre-scan**: skip already-healthy files (valid header, within size bounds, no tables, no forbidden bookkeeping/pointers) unless targeted explicitly or flagged for merge/split.
- **Targeted / scoped repair options**: allow repairing a single file or only files flagged by checkpoint housekeeping (`header`, `table`, `>15 KB`, `<3 KB`, `>50 files`) instead of forcing a full-store pass every time.
- **Mechanical script or lighter manifest/review boundary**: offload deterministic checks (headers, byte counts, table lines, segment counts, pointer scans, identifier diffs) to a read-only helper script or compact delta manifest so the LLM only handles semantic merges/trims, and avoid re-reviewing untouched/mechanically identical files.

## Acceptance criteria

- Documented design decision (`design-docs/protocol-decisions.md`) and updated repair policies/procedures (`ai-policy-knowledge.md`, `ai/procedures/repair-knowledge-files.md`, `ai/procedures/repair-state-files.md`) that substantially reduce per-run token and wall-time cost while preserving the conservation contract (no silent data loss, backups, and review gate on semantic rewrites).
- Supporting helpers/tests (if any) and `tests/run-all.sh`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, and `markdownlint-cli2` pass.

---
2026-12-08: Grilling Rounds 1 and 2 settled all choices: cheap metadata/grep pre-scan inside `repair knowledge files` (no mandatory new runtime script); default scope `all` pre-scans the whole selected store, skips compliant files in place with zero delta files (`Skipped compliant: <N>` in single-run `manifest.md`), supports `<file-or-topic>` and `deep`; retire `dry run` and `STEP-DRY-RUN-KNOWLEDGE-REPAIR`; batch-move `>14`-day completed `progress.md` entries in `repair state files` and `write-checkpoint.md` without per-item stubs; ship as `v7.19.0` (`MINOR`). Plan attached below.

## Implementation Plan

```markdown
# Plan: Reduce Time and Token Cost of Knowledge and State Repairs

## Goal

Substantially reduce wall-time and token usage of `repair knowledge files` and `repair state files` by adding a cheap metadata/grep pre-scan that skips already-compliant knowledge files in place (zero delta files), scoping review and item-level manifests to non-compliant or merge/split candidates, retiring the redundant `dry run` mode from `repair knowledge files`, and batch-moving `>14`-day `progress.md` entries in `repair state files` (`v7.19.0` MINOR, `AGENTS.md` untouched).

## Evidence

- `ai/issues/open/reduce-repair-state-and-knowledge-time-and-token-cost.md`: documents user reports of >1h runs and ~2 days of quota burn driven by full-corpus reads, full item-level manifests, dual-version peer review over healthy files, and per-item state-file condensation.
- `ai/procedures/repair-knowledge-files.md` and `ai/policies/ai-policy-knowledge.md`: currently force `STEP-INDEX-KNOWLEDGE-CORPUS` to read every file in full, `STEP-BUILD-KNOWLEDGE-MANIFEST` to build one row per old item across the entire store, `STEP-REVIEW-KNOWLEDGE-REPAIR` to peer-review all old/new files, and `STEP-DRY-RUN-KNOWLEDGE-REPAIR` to repeat Steps 1 to 5 before throwing the manifest away.
- `ai/procedures/repair-state-files.md` and `ai/procedures/write-checkpoint.md`: `>14`-day completed `progress.md` entries already archive cleanly to the daily checkpoint, while live `context.md` items need 3-line stubs and identifier diffs.
- `support-files/validate-protocol.sh`: currently enforces `STEP-DRY-RUN-KNOWLEDGE-REPAIR` (line 45) alongside `STEP-REPLACE-KNOWLEDGE-REPAIR`, `STEP-REVIEW-KNOWLEDGE-REPAIR`, `STEP-REVIEW-KNOWLEDGE-SIZE`, and `STEP-REPORT-KNOWLEDGE-REPAIR`.
- `tests/test-knowledge-repair-fixture.sh` and `tests/test-state-file-budget.sh`: cover `repair knowledge files` conservation/manifest/exemptions (`--dry-run` currently tested) and the `30,720`-byte / `300`-char state-file budget.

## Depth

`L` ticket: High-Level Design (HLD), Low-Level Design (LLD) mapped to Acceptance Criteria, Plan-local ADRs, Deltas, Behavioral Verification, and Close Sequence.

## Context

Grilling Rounds 1 and 2 (`2026-12-08`) locked these design choices:

1. **Pre-scan mechanism (script-free)**: Keep `repair knowledge files` and `repair state files` self-standing using cheap metadata and read-only pattern checks (`head`, `wc -c`, `grep`) with no new mandatory runtime script.
2. **Skip compliant files with zero delta files**: Skip files passing the cheap pre-scan in place (no full-body read, no item-by-item manifest rows, no candidate rewrite, no peer review) and record `Skipped compliant: <N>` in the single-run `manifest.md` receipt (`zero delta files`).
3. **Default scope (`all`) and qualifiers**: Default scope scans the entire selected store (`project` by default; `user` or `both` supported) via the cheap pre-scan, skipping compliant files and repairing only non-compliant/merge/split candidates; `<file-or-topic>` targets one file or topic, and `deep` runs an explicit full-store semantic duplicate audit.
4. **Retire `dry run` from `repair knowledge files` (Option A)**: Remove `dry run` and `STEP-DRY-RUN-KNOWLEDGE-REPAIR`, because full backups plus conservation aborts and `APPROVED` peer review already protect every file while `dry run` burns ~60% of tokens up front; `STEP-HOUSEKEEPING-AND-STALE-SCAN` at checkpoint stays the free report-only preview.
5. **State-file batching (`progress.md` vs `context.md`)**: Batch-move completed `progress.md` entries older than 14 days to the daily checkpoint in one chronological block (zero stub, zero per-item identifier diff), reserving per-item 3-line stubs and identifier diffs for live `context.md` items over `300` chars or when the shared `30,720`-byte budget remains exceeded.
6. **Release target**: `v7.19.0` (`MINOR`).

### High-Level Design (HLD)

- **Two-stage knowledge repair pipeline**:
  - *Stage 1 (Cheap Pre-Scan, zero full-body reads)*: Inspect file metadata and boundary markers across the target scope (`project`, `user`, `both`, or `<file-or-topic>`) to partition files into **Compliant (skip in place)** vs **Repair Candidates (non-compliant, `<3,000`-byte merge candidates, `>15,000`-byte split/trim candidates, Done `tickets/`, executed `ai/plans/`, or finished `ai/artifacts/`)**. Exempt paths (`issue-template.md`, `codebase-maps/**/*.md`, `codebase-skeleton-map-*.md`, `tickets/*.md`) follow their specific rules (`codebase-maps/` and `tickets/` excluded from the 50-file count; `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` excluded from `<3,000`-byte merging).
  - *Stage 2 (Conservation-Gated Repair on Candidates Only)*: Read in full, manifest item-by-item, back up, rewrite candidates, verify, and peer-review **only** files in the Repair Candidates set (plus any `<file>` named by `<file-or-topic>`, or the whole store only when `deep` is requested). Compliant files are never copied to `candidates/`, never listed item-by-item in `manifest.md`, and never sent through dual-version peer review; `manifest.md` records `Skipped compliant: <N>`. Dangling-pointer scans run only for filenames actually renamed, merged, or deleted.
- **State-file repair fast path**:
  - Run header/newline/H1 normalization and chronological ordering as before.
  - When `progress.md` holds entries older than 14 days, move them in one chronological batch to `ai/daily-checkpoints/YYYY-MM-DD.md` (`### Archived progress entries (>14 days)`) without creating per-item stubs or running per-item identifier diffs.
  - Run per-item 3-line stub + identifier-diff condensation only for resolved/oversized (`>300`-char) live `context.md` items or remaining over-budget entries after the batch archive.

### Low-Level Design (LLD)

- **LLD-1 (`ai-policy-knowledge.md` & `repair-knowledge-files.md`: Cheap Pre-Scan & Compliant Skip)**:
  - Define exact pre-scan pass criteria for a regular knowledge file (skipping exempted artifacts cleanly): line 1 matches the exact `> **Knowledge file.**` header, required headings (`## Context`, `## Rule or Fix`, `## Why`, `## Verify`) are present, byte size is `3,000..15,000` (with `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` exempt from `<3,000` bytes so compliant maps are skipped in place), filename has `<= 6` hyphen-separated segments (with `codebase-maps/` exempt), zero table lines (`^|`), and zero forbidden bookkeeping/pointer patterns (`ai/state/`, `ai/artifacts/`, `ai/daily-checkpoints/`, `## Evidence`, or markdown links `[text](path)`).
  - Add `STEP-PRESCAN-KNOWLEDGE-CORPUS` before `STEP-INDEX-KNOWLEDGE-CORPUS`: read full bodies, build item-level manifest rows, write backups/candidates, verify items, and run `STEP-REVIEW-KNOWLEDGE-REPAIR` **only** for Repair Candidates (non-compliant files, mergeable `<3,000`-byte files, `>15,000`-byte files, Done `tickets/`, or all files when `deep` is passed or store count `>= 50` requires cross-file consolidation).
  - Update `STEP-AUDIT-KNOWLEDGE` / dangling-pointer check so `settings/`, `issues/`, `handoffs/`, and `tickets/` are scanned only for filenames in the renamed/merged/deleted set.
  - Record `Skipped compliant: <N>` in the single-run `manifest.md` (zero delta files).
- **LLD-2 (`repair-knowledge-files.md`: Scope Qualifiers & `dry run` Retirement)**:
  - Update `STEP-RESOLVE-KNOWLEDGE-SCOPE`: default scope is `all` (meaning pre-scan the entire `project` store, skipping compliant files and repairing candidates); support `user`, `both`, `<file-or-topic>`, and `deep` (explicit full-store semantic audit).
  - Remove `dry run` from `STEP-RESOLVE-KNOWLEDGE-SCOPE`, delete `STEP-DRY-RUN-KNOWLEDGE-REPAIR` from `repair-knowledge-files.md`, and remove the two `dry run` bullets from `ai-policy-knowledge.md` (`### Knowledge Repair Conservation Contract`).
  - Update `support-files/validate-protocol.sh` to replace `STEP-DRY-RUN-KNOWLEDGE-REPAIR` with `STEP-PRESCAN-KNOWLEDGE-CORPUS`.
- **LLD-3 (`repair-state-files.md` & `write-checkpoint.md`: `progress.md` Batch Archive)**:
  - In `repair-state-files.md` (`STEP-REPAIR-STATE`) and `write-checkpoint.md` (`STEP-STATE-FILE-TRIMMING`): move completed `progress.md` entries older than 14 days to today's daily checkpoint in one chronological batch under `### Archived progress entries (>14 days)` with zero stub lines and zero per-item identifier diffs, reserving the 3-line stub + identifier diff pipeline strictly for live `context.md` items over `300` characters or remaining budget condensation.
- **LLD-4 (Tests, Docs, Slides, ADR, Release `v7.19.0`)**:
  - Update `tests/test-knowledge-repair-fixture.sh`: add compliant files (`>= 3,000` and `<= 15,000` bytes with valid headers/sections) alongside non-compliant files, verify compliant files stay untouched (`Skipped compliant` count > 0 in `manifest.md` and absent from `manifest.md` `## Items` and `candidates/`), remove `--dry-run` mode/assertions, and assert `STEP-PRESCAN-KNOWLEDGE-CORPUS`, `deep` qualifier, and absence of `dry run` / `STEP-DRY-RUN-KNOWLEDGE-REPAIR`.
  - Update `tests/test-state-file-budget.sh`: verify `repair-state-files.md` and `write-checkpoint.md` batch-move `>14`-day `progress.md` entries without stubs/diffs while preserving `not condensable` / `30,720`-byte / `300`-char rules.
  - Update `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md` + rebuild HTML (`0` overflow), `docs/announcements/v7.19.0.md`, `README.md`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, and `design-docs/protocol-decisions.md`.

## Decisions (ADR)

- **Decision**: Pre-scan knowledge stores with cheap metadata/grep checks (`head`, `wc -c`, `grep`), skip compliant files in place (`Skipped compliant: <N>` in the single-run `manifest.md`), allow `<file-or-topic>` and `deep` qualifiers, and keep zero delta files and zero mandatory runtime scripts.
  - **Context**: Full-corpus reads, full item manifests, and dual-version peer review over already-compliant files caused >1h runs and ~2 days of quota burn.
  - **Consequence**: Compliant stores finish in seconds with minimal tokens; `deep` remains available when a full-store semantic duplicate scan is desired.
- **Decision**: Retire `dry run` and `STEP-DRY-RUN-KNOWLEDGE-REPAIR` from `repair knowledge files`.
  - **Context**: `dry run` repeated ~60% of the expensive reads and manifest generation while backups plus conservation aborts and `APPROVED` peer review already protect real repairs, and checkpoint housekeeping previews flagged files for free.
  - **Consequence**: `repair knowledge files` has one streamlined path (`validate-protocol.sh` drops `STEP-DRY-RUN-KNOWLEDGE-REPAIR` for `STEP-PRESCAN-KNOWLEDGE-CORPUS`).
- **Decision**: Batch-move completed `progress.md` entries older than 14 days to the daily checkpoint without per-item stubs or identifier diffs; reserve stubs and identifier diffs for live `context.md` items.
  - **Context**: `progress.md` is recent history only, and `2026-11-26` entries already demonstrated clean batch archiving under `### Archived progress entries (>14 days)`.
  - **Consequence**: State-file trimming and repair run faster with fewer LLM turns while preserving live context identifiers.

## Deltas

- `ai/policies/ai-policy-knowledge.md`: Add cheap pre-scan rules and compliant-skip rules in `### Knowledge Repair Conservation Contract`; remove `dry run` bullets; document `deep` full-store audit and `Skipped compliant: <N>` receipt handling.
- `ai/procedures/repair-knowledge-files.md`: Update `STEP-RESOLVE-KNOWLEDGE-SCOPE` (default `all` with compliant-skip, `<file-or-topic>`, `deep`, no `dry run`), add `STEP-PRESCAN-KNOWLEDGE-CORPUS`, scope `STEP-INDEX-KNOWLEDGE-CORPUS` / `STEP-AUDIT-KNOWLEDGE` / `STEP-BUILD-KNOWLEDGE-MANIFEST` / `STEP-BACKUP-KNOWLEDGE` / `STEP-WRITE-KNOWLEDGE-CANDIDATE` / `STEP-VERIFY-KNOWLEDGE-CANDIDATE` / `STEP-REVIEW-KNOWLEDGE-REPAIR` to Repair Candidates only, remove `STEP-DRY-RUN-KNOWLEDGE-REPAIR`, and scope pointer scans to changed filenames.
- `ai/procedures/repair-state-files.md` & `ai/procedures/write-checkpoint.md`: Batch-move completed `>14`-day `progress.md` entries to the daily checkpoint under `### Archived progress entries (>14 days)` with no stub lines or per-item identifier diffs, keeping 3-line stubs + identifier diffs for live `context.md` condensation.
- `support-files/validate-protocol.sh`: Replace `STEP-DRY-RUN-KNOWLEDGE-REPAIR` anchor with `STEP-PRESCAN-KNOWLEDGE-CORPUS`.
- `tests/test-knowledge-repair-fixture.sh`: Add compliant-skip fixture scenario (`Skipped compliant` > 0, untouched compliant files absent from `manifest.md` `## Items` and `candidates/`), remove `--dry-run` path, and verify `STEP-PRESCAN-KNOWLEDGE-CORPUS`, `deep`, and `dry run` removal.
- `tests/test-state-file-budget.sh`: Assert `progress.md` `>14`-day batch archive rule in `repair-state-files.md` and `write-checkpoint.md`.
- `docs/workflow-guide.md`: Update `## 17. State-File Health and Repair` and `## 23. Knowledge File Standards and Repair` (remove `dry run`, document pre-scan compliant-skip, `<file-or-topic>`, `deep`, and `progress.md` batching).
- `docs/simple-ai-workflow-slides.md` & `docs/slides/simple-ai-workflow-slides.html`: Update the `Keep state and knowledge stores healthy` slide to reflect compliant-skip repair and `progress.md` batching, rebuild HTML, and run `support-files/audit-slides.sh`.
- `docs/announcements/v7.19.0.md` & `README.md`: Draft the `v7.19.0` announcement, banner, and release notes in a temp file first (`STEP-SCRUB-OUTBOUND`), write `docs/announcements/v7.19.0.md`, and update `README.md` banner and version reference (`v7.19.0`).
- `tests/test-docs-audit.sh` & `tests/test-readme-shape.sh`: Flip `v7.18.2` -> `v7.19.0` banner/announcement checks and assert `docs/workflow-guide.md` drops `dry run` for knowledge repair.
- `design-docs/protocol-decisions.md`: Append `2026-12-08` ADR entry and mirrored `ADR-INDEX` line (`v7.19.0` MINOR).

## Acceptance Criteria

1. **Cheap pre-scan skips compliant knowledge files with zero delta files (LLD-1)**: `ai-policy-knowledge.md` and `repair-knowledge-files.md` define `STEP-PRESCAN-KNOWLEDGE-CORPUS` with exact metadata/grep pass criteria, skip compliant files from full reads, backups, item-level manifest rows, candidate writes, and peer review, record `Skipped compliant: <N>` in `manifest.md`, and store zero delta files.
   - *Behavioral assertion*: `tests/test-knowledge-repair-fixture.sh --all` places a compliant knowledge file (`3,000..15,000` bytes, valid header, zero tables/pointers) in the fixture store, verifies `Skipped compliant:` > 0 in `manifest.md`, verifies the compliant file is not listed in `manifest.md` `## Items` or backed up/rewritten in `candidates/`, and fails if `STEP-PRESCAN-KNOWLEDGE-CORPUS` is absent.
2. **Default `all` scope, `<file-or-topic>` / `deep` qualifiers, and `dry run` retirement (LLD-2)**: `repair-knowledge-files.md` defaults to `all` (whole store pre-scanned with compliant skip), supports `<file-or-topic>` and `deep`, and removes `dry run` and `STEP-DRY-RUN-KNOWLEDGE-REPAIR` across policy, procedure, validator, and guide.
   - *Behavioral assertion*: `support-files/validate-protocol.sh` checks `STEP-PRESCAN-KNOWLEDGE-CORPUS`, `tests/test-knowledge-repair-fixture.sh --all` asserts `deep` and rejects `STEP-DRY-RUN-KNOWLEDGE-REPAIR` / `dry run` in `ai-policy-knowledge.md` and `repair-knowledge-files.md`, and `tests/test-docs-audit.sh` asserts `docs/workflow-guide.md` drops `dry run` for knowledge repair.
3. **State-file `>14`-day batch archiving (LLD-3)**: `repair-state-files.md` and `write-checkpoint.md` move completed `progress.md` entries older than 14 days to the daily checkpoint as one chronological batch with no per-item stub or identifier diff, keeping 3-line stubs + identifier diffs for live `context.md` condensation.
   - *Behavioral assertion*: `tests/test-state-file-budget.sh` verifies both `repair-state-files.md` and `write-checkpoint.md` specify batch archiving `>14`-day `progress.md` entries without per-item stubs while keeping `not condensable` and `30,720`-byte / `300`-char checks.
4. **Docs, slides, ADR, and full suite (LLD-4)**: Guide, slides (`0` overflow), `v7.19.0` announcement, `README.md`, ADR index, validators, linters, and all `40` test scripts pass with `AGENTS.md` untouched and counts at `27` policies, `19` procedures, `66` triggers.
   - *Behavioral assertion*: `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`, `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`, `bash support-files/audit-slides.sh`, `bash tests/run-all.sh`, `shellcheck -S warning`, and `markdownlint-cli2` all exit `0`.

## Verification

- `bash support-files/validate-protocol.sh` (expect 8/8 pass)
- `bash support-files/validate-policy-authoring.sh AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect 0 violations)
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect 0 conflicts)
- `bash support-files/audit-slides.sh` (expect 81 slides, 0 overflow)
- `bash tests/test-knowledge-repair-fixture.sh --all && bash tests/test-state-file-budget.sh && bash tests/test-docs-audit.sh && bash tests/test-readme-shape.sh`
- `bash tests/run-all.sh` (expect all 40 test scripts pass)
- `shellcheck -S warning support-files/validate-protocol.sh tests/test-knowledge-repair-fixture.sh tests/test-state-file-budget.sh tests/test-docs-audit.sh tests/test-readme-shape.sh`
- `~/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2` on all modified and new markdown files (expect 0 issues)

## Peer Review Log

- **Round 1 (`2026-12-08_19-15_review-27.md`)**: `CHANGES REQUESTED` (0 Critical, 0 Major, 2 Minor: add required section headings check and `<3,000`-byte map exemption to `LLD-1` pre-scan criteria; replace 3 em dashes in `LLD-1..LLD-3`). Fixed both Minor items.
- **Round 2 (`2026-12-08_19-16_review-28.md`)**: `APPROVED` (0 Critical, 0 Major, 0 Minor). Verified HLD, LLD-to-AC traceability, behavioral assertions, ADR entry requirement, and `## Close Sequence` bindings.

## Risks and Rollback

- **Risk**: Skipping compliant files in default `all` mode could miss a semantic duplicate between an untouched compliant file and a touched file.
  - **Mitigation**: Document `deep` qualifier for explicit full-store semantic duplicate passes, and continue checking `<3,000`-byte merge targets and `>= 50`-file stores.
- **Risk**: Removing `STEP-DRY-RUN-KNOWLEDGE-REPAIR` touches `support-files/validate-protocol.sh` and `tests/test-knowledge-repair-fixture.sh`.
  - **Mitigation**: Replace the anchor with `STEP-PRESCAN-KNOWLEDGE-CORPUS` in the same commit and leave `repair-user-settings.md` and historical release announcements (`v5.4.0`, `v5.4.1`) untouched.
- **Rollback**: All changes stay on branch `feature/reduce-repair-state-and-knowledge-time-and-token-cost` until squash-merged; deleting the branch restores `master` cleanly.

## Close Sequence

- **Repo**: `KamranAzeem/Simple-AI-Workflow` (`/home/kamran/Projects/Personal/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Branch**: `feature/reduce-repair-state-and-knowledge-time-and-token-cost` (opened only at `PROCEDURE IMPLEMENT-PLAN`)
- **Merge mode**: `direct` (from `## Merge Policy` in `ai-customization.md`; squash-merge to `master`, delete feature branch, push `origin master`)
- **Baseline chore commit on `master` (at `implement the plan` start)**: stage and commit the current working-tree checkpoint files (`ai/state/progress.md`, `ai/state/context.md`, `ai/daily-checkpoints/2026-12-08.md`) plus planning records (`ai/issues/open/reduce-repair-state-and-knowledge-time-and-token-cost.md`, `ai/plans/reduce-repair-state-and-knowledge-time-and-token-cost.md`) after clean-tree/path-list verification.
- **Ticket**: `ai/issues/open/reduce-repair-state-and-knowledge-time-and-token-cost.md` (move to `ai/issues/in-progress/` on branch; attach plan under `## Implementation Plan`, replace active plan link with `Plan attached below.`, move to `ai/issues/closed/` and delete `ai/plans/reduce-repair-state-and-knowledge-time-and-token-cost.md` before branch commit).
- **Release**: `v7.19.0` (`MINOR`), drafting the announcement, banner, and GitHub release body in a temp file and running `STEP-SCRUB-OUTBOUND` first, then tagging (`git tag -a v7.19.0 -m "..."`) and pushing after squash-merge to `master`, and publishing via `gh release create v7.19.0`.
- **Verification evidence**: `validate-protocol.sh` 8/8, `validate-policy-authoring.sh` 0 errors, `audit-slides.sh` 0 overflow, `tests/run-all.sh` 40/40 passed, `markdownlint-cli2` 0 issues, `shellcheck -S warning` 0 warnings.
```
