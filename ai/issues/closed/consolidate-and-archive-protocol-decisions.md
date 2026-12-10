Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Consolidate protocol-decisions.md, split superseded ADRs into an archive, and tighten the meta ADR rule

Description:

## Problem

`design-docs/protocol-decisions.md` has grown to `2,034` lines (`229,714` bytes, `279` dated entries, `17,996`-byte `ADR-INDEX`). Because Protocol Developer Mode in `AGENTS.md` requires reading `protocol-decisions.md` in full before any protocol change, every protocol-maintenance session loads ~57K tokens for one file, more than the entire ~140 KB project boot baseline.

The growth comes from two compounding sources:

- Multi-entry same-day bursts, superseded flip-flop chains (coding policy naming, knowledge size/split, init slug whitelist, checkpoint queue layout, verdict hash, auto-recovery), `11` mechanical policy-migration receipts, and `7` pure release-packaging entries stay inline as full entries.
- Recent entries include file inventories, exact counts, and spec detail already owned by live policies, procedures, and tests, raising average entry size from `257` bytes (`2026-05`) to `1,752` bytes (`2026-12`), while `ai-policy-meta.md` forces an ADR entry and `ADR-INDEX` line on every protocol or policy change.

## Scope

- Consolidate same-day bursts and superseded flip-flop chains in `design-docs/protocol-decisions.md` into concise active ADRs (decision, terse context, consequences), and remove pure release-packaging and mechanical-migration receipts covered by git history and release announcements.
- Move retired and superseded historical entries into `design-docs/protocol-decisions-archive.md` (with a clear archive header and cross-reference) so the active `design-docs/protocol-decisions.md` stays lean for mandatory full reads in Protocol Developer Mode.
- Update stale pre-v7.7.0 anchor names and dangling references (such as `ADR-002`) in retained active entries.
- Narrow the ADR entry rule in `ai/policies/ai-policy-meta.md` (`## Required Pre-action Checks`) so only architectural, behavioral, or contract changes require an ADR entry, exempting docs-only patches, count bumps, and mechanical rewrites.
- Confirm whether `AGENTS.md`, `ai/policies/ai-policy-design-docs.md`, `tests/test-docs-audit.sh`, and `support-files/validate-protocol.sh` need updates for the active-versus-archive boundary and `ADR-INDEX` scope.
- Leave `design-docs/specs/policy-loading-contract.md` and `design-docs/specs/spec-template.md` unchanged.

## Acceptance criteria

- Active `design-docs/protocol-decisions.md` size is reduced substantially (target to confirm during grilling, for example under `50 KB`) with zero loss of active architectural decisions.
- Retired and superseded historical ADRs are preserved in `design-docs/protocol-decisions-archive.md` rather than deleted silently.
- `ai/policies/ai-policy-meta.md` defines clear criteria for when a protocol change requires an ADR entry versus when it is exempt.
- `tests/test-docs-audit.sh`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `tests/run-all.sh`, and `markdownlint-cli2` all pass after the changes.

## Notes

- Audit findings recorded on `2026-12-10` across `design-docs/` (`3` files, `2,116` lines, `233,621` bytes total).
- Grill the split boundary, active size target, and `ai-policy-meta.md` ADR threshold before writing a plan (`plan the issue ai/issues/open/consolidate-and-archive-protocol-decisions.md`).

---
2026-12-10
Plan attached below.

Closed on branch `refactor/consolidate-protocol-decisions`: consolidated `design-docs/protocol-decisions.md` (`229,714` -> `51,143` bytes, `141` active entries, `ADR-INDEX` in sync), preserved `138` historical entries in `design-docs/protocol-decisions-archive.md`, narrowed `ai/policies/ai-policy-meta.md` ADR rules, updated `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, `docs/protocol-validation-system.md`, `README.md`, and `docs/announcements/v7.21.2.md`, and passed `validate-policy-authoring.sh`, `validate-protocol.sh` (`8/8`), `tests/run-all.sh` (`41/41`), and `review-15` (`APPROVED`).

## Implementation Plan

# Plan: Consolidate protocol-decisions.md, archive superseded ADRs, and narrow the meta ADR rule

## Goal

Reduce `design-docs/protocol-decisions.md` from `229,714` bytes (`2,034` lines, `279` entries) to a `<= 50 KB` (`51,200` bytes) active ADR ledger without losing historical decisions, preserve all retired, superseded, and receipt entries in `design-docs/protocol-decisions-archive.md`, and narrow `ai/policies/ai-policy-meta.md` so only architectural, contract, procedure-behavior, or script-interface changes require an ADR entry.

## Evidence

- Ticket: `ai/issues/open/consolidate-and-archive-protocol-decisions.md` (`Reported: 2026-12-10`, `Improvement/Refactor`, `Blocked by:` empty).
- Live `design-docs/` baseline (`wc -l -c`):
  - `design-docs/protocol-decisions.md`: `2,034` lines, `229,714` bytes (`279` dated entries; `ADR-INDEX` spans lines `5-285`, `17,996` bytes; average entry size grew from `257` B in `2026-05` to `1,752` B in `2026-12`, with `19` entries on `2026-11-22` and `34` entries on `2026-11-26`).
  - `design-docs/specs/policy-loading-contract.md`: `54` lines, `3,209` bytes (lean, pinned by `tests/test-policy-load-paths.sh` and `tests/test-docs-audit.sh`).
  - `design-docs/specs/spec-template.md`: `28` lines, `698` bytes (lean template).
- Cone-of-influence references checked via `grep`:
  - `AGENTS.md:8,98,99`: requires reading `protocol-decisions.md` in full in Protocol Developer Mode and references the `"No markdown hyperlinks in policy files"` entry.
  - `support-files/validate-protocol.sh:386`: comment references the `"No markdown hyperlinks"` entry.
  - `ai/policies/ai-policy-meta.md:19,42-43,194,210`: requires an ADR entry and `ADR-INDEX` line for every protocol or policy change (`lines 42-43`).
  - `ai/policies/ai-policy-design-docs.md:18-19,105-118` and `tests/test-design-docs-policy.sh:54-55`: pins the developer-mode ADR clause (`write the ADR entry for a protocol change as part of that change`, `trigger is not required for that ADR entry`).
  - `ai/policies/ai-policy-code-review.md:72`: verifies that plans changing `AGENTS.md`, a policy, or a procedure satisfy the meta policy's ADR entry rule.
  - `tests/test-docs-audit.sh:26,54-56,218-249`: verifies `ADR-INDEX` mirrors `^## [0-9]{4}-[0-9]{2}-[0-9]{2}:` headings in `design-docs/protocol-decisions.md`, checks for duplicate dated headings, and pins the active `README.md` announcement banner (`v7.21.1`).
  - `tests/test-readme-shape.sh:52`: pins the current release announcement link (`docs/announcements/v7.21.1.md`) in `README.md`.
  - `docs/protocol-validation-system.md:40`: describes `test-docs-audit.sh` `ADR-INDEX` sync and duplicate checks.
- Uncommitted baseline on `master` (`git status --short` at `bc23d2b`): `ai/state/context.md`, `ai/state/progress.md`, `ai/daily-checkpoints/2026-12-10.md`, plus untracked `ai/issues/open/consolidate-and-archive-protocol-decisions.md`.

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, grounded in user grilling settled on `2026-12-10`.

## Context

User grilling (`2026-12-10`) settled all four choices:

1. **Archive file and `AGENTS.md` boundary:** Keep active decisions in `design-docs/protocol-decisions.md` (loaded in full in Protocol Developer Mode; `AGENTS.md` unchanged) and move superseded, retired, and receipt entries into `design-docs/protocol-decisions-archive.md`.
2. **Release-packaging and migration receipts:** Preserve the `11` mechanical rewrite receipts and `7` pure release-packaging entries in `design-docs/protocol-decisions-archive.md` rather than dropping them.
3. **Active size target and meta ADR rule:** Set a `50 KB` (`51,200`-byte) soft target for `design-docs/protocol-decisions.md`, mandate terse Decision/Context/Consequences entries without file or count inventories, and narrow `ai/policies/ai-policy-meta.md` so an ADR entry is required only for rule, contract, procedure-behavior, or script/validator-interface changes.
4. **Release handling:** Ship as PATCH release `v7.21.2` (`docs/announcements/v7.21.2.md`, `README.md` banner, tag, and GitHub Release after user approval of the draft).

## Decisions (ADR)

- **ADR-1 (Two-file active/archive ADR split):** `design-docs/protocol-decisions.md` holds active governing decisions under a `50 KB` soft target, while `design-docs/protocol-decisions-archive.md` preserves superseded, retired, and historical receipt entries. `AGENTS.md` keeps pointing to `protocol-decisions.md`, and `design-docs/specs/` stays untouched.
- **ADR-2 (Narrowed meta ADR trigger and terse entry shape):** `ai/policies/ai-policy-meta.md` requires an ADR entry only when a change adds, modifies, or removes a protocol rule, contract, procedure behavior, or validator/script interface, explicitly exempting docs-only changes, count bumps, and mechanical authoring-standard rewrites that preserve rules. New entries stay terse (`Decision`, `Context`, `Consequences`) with no file inventories or count tables.
- **ADR-3 (Archive integrity without `ADR-INDEX` bloat):** `tests/test-docs-audit.sh` keeps strict `ADR-INDEX` sync and duplicate-heading checks on `design-docs/protocol-decisions.md`, and verifies `design-docs/protocol-decisions-archive.md` exists, is non-empty, and has no duplicate dated headings without adding an `ADR-INDEX` block to the archive. The `50 KB` ceiling on `protocol-decisions.md` stays a soft target checked during audit/review, not a hard CI failure.
- **ADR-4 (Preserved anchors and modernized active terms):** Retain `2026-06-19: No markdown hyperlinks in policy files` (and all other active governing entries), keep `INV-001` through `INV-016` intact in a consolidated trigger-model ADR, and update stale pre-v7.7.0 anchor names (`Global AI ...` -> `Workflow AI ...` / `User AI ...`) and dangling plan IDs (`ADR-002`) in active entries.
- **ADR-5 (PATCH release `v7.21.2`):** Because `ai/policies/ai-policy-meta.md` changes, release as `v7.21.2` (`PATCH`) per `ai/knowledge/release-practices.md` after showing the announcement/README/release-notes draft for user approval.

## Deltas

- `design-docs/protocol-decisions-archive.md` (new):
  - Open with an explicit archive header pointing to `design-docs/protocol-decisions.md` as the active ADR authority.
  - Preserve verbatim (or cleanly grouped under their original `## YYYY-MM-DD: <title>` headings) all superseded flip-flop chains (`2026-06-30` full-load knowledge, `2026-07-28`/`31` auto-recovery claims, `2026-08-09` writing-style/custom-policy notes, `2026-08-25` 6-item cap and ubiquitous-language drop, `2026-09-09`/`10` flat issue filenames and commit-hash lag, `2026-09-19`/`10-27` split-budget entries, `2026-10-12` branch-before-edit, `2026-10-21` iterative coding-name drafts, `2026-10-28`/`31` superseded close-order entries, `2026-10-29` `12` line/split/no-split knowledge entries, `2026-11-19` primary index helper, `2026-11-22` `lessons/` path & deferred team skills, `2026-11-25`/`26` core-gate-alone, verdict-hash, and interim queue layouts, `2026-11-26` `10` `v7.9.0` init whitelist entries and `Docs-only PATCH` rule), plus all `11` mechanical policy-rewrite receipts, `7` pure release-packaging entries, and one-time maintenance logs (`~65+` archived dated sections).
- `design-docs/protocol-decisions.md`:
  - Consolidate same-day multi-entry bursts into concise active ADRs: `2026-11-22` (`19` Team Knowledge/Skills entries -> `2` ADRs), `2026-11-26` (`6` surviving `v7.10.0`/preset entries -> `2` ADRs), `2026-11-08`/`09` (`4` trigger-model/INV-016 entries -> `2` ADRs preserving all `INV-001..INV-016` rules), `2026-11-16` plugin-extraction entries (trimmed of test-file inventories), and `2026-12-08`/`09`/`10` entries (trimmed to terse Decision/Context/Consequences without file lists or transient count deltas).
  - Add a brief header note pointing to `design-docs/protocol-decisions-archive.md` and stating the `50 KB` soft target.
  - Add the new `2026-12-10` ADR entry for this split and narrowed meta ADR rule, and regenerate the `ADR-INDEX` block to mirror every remaining active `## YYYY-MM-DD:` heading cleanly under `<= 51,200` bytes total file size.
  - Modernize stale pre-v7.7.0 vocabulary (`Global AI ...` -> `Workflow AI ...` / `User AI ...`, `Global Knowledge` -> `User Knowledge`) in retained active entries.
- `ai/policies/ai-policy-meta.md` (`## Scope`, `## Required Pre-action Checks`, `## Standard References`, `## References`):
  - Include `design-docs/protocol-decisions-archive.md` alongside `design-docs/protocol-decisions.md` in `## Scope`, `## Standard References`, and `## References` so both resolve from the **Workflow AI Directory**.
  - Replace the two blanket ADR bullets (`lines 42-43`) with imperative one-sentence rules conforming to `### Rule Structure` and `### Normative Language`: require an ADR entry in `design-docs/protocol-decisions.md` only when a change adds, modifies, or removes a protocol rule, contract, procedure behavior, or validator or script interface; exempt docs-only changes, count updates, and mechanical authoring-standard rewrites that preserve existing rules; require terse Decision, Context, and Consequences prose without file lists or count inventories; keep the `ADR-INDEX` sync check; and require archiving superseded ADRs in `design-docs/protocol-decisions-archive.md`.
- `tests/test-docs-audit.sh`:
  - Keep `ADR-INDEX` sync and duplicate-heading checks on `design-docs/protocol-decisions.md`.
  - Add checks verifying `design-docs/protocol-decisions-archive.md` exists, contains at least one dated heading, and has zero duplicate dated headings.
  - Add `ANNOUNCE7212` (`v7.21.2`) release announcement checks and update `README` banner checks from `v7.21.1` to `v7.21.2`.
- `tests/test-readme-shape.sh`, `docs/protocol-validation-system.md`, `README.md`, and `docs/announcements/v7.21.2.md`:
  - Update `tests/test-readme-shape.sh:52` and `README.md` banner + footer (`v7.21.1` -> `v7.21.2`) and `docs/protocol-validation-system.md:40` (note archive duplicate-heading check).
  - Create `docs/announcements/v7.21.2.md` after showing the draft and obtaining user approval via `ask_user`.

## Acceptance Criteria

- **AC-1 (`design-docs/protocol-decisions.md` `<= 50 KB` and zero active decision loss):** Active `design-docs/protocol-decisions.md` is `<= 51,200` bytes (`wc -c`), retains `2026-06-19: No markdown hyperlinks in policy files`, `INV-001` through `INV-016`, and all active governing decisions with updated v7.7+ scope names, and its `ADR-INDEX` mirrors every active `## YYYY-MM-DD:` heading with zero duplicates.
- **AC-2 (`design-docs/protocol-decisions-archive.md` preservation):** `design-docs/protocol-decisions-archive.md` exists, preserves all retired, superseded, and receipt entries removed from `protocol-decisions.md`, and passes the non-empty and zero-duplicate-heading checks in `tests/test-docs-audit.sh`.
- **AC-3 (`ai/policies/ai-policy-meta.md` ADR rule & authoring compliance):** `ai/policies/ai-policy-meta.md` defines the narrowed ADR scope, exemptions, terse entry rule, `ADR-INDEX` rule, and archive rule, and passes `support-files/validate-policy-authoring.sh ai/policies/ai-policy-meta.md` with zero warnings or errors.
- **AC-4 (Release, validation, and full suite green):** `v7.21.2` announcement/README/release-notes draft is approved by the user; `support-files/validate-protocol.sh` passes `8/8`, `tests/run-all.sh` passes `41/41`, `markdownlint-cli2` reports `0` issues across the repo, and `git tag v7.21.2` plus the GitHub Release are published after squash-merge to `master`.

## Verification

- `wc -c design-docs/protocol-decisions.md design-docs/protocol-decisions-archive.md`: verify `protocol-decisions.md <= 51200` bytes and archive is populated.
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-meta.md`: verify exit `0`.
- `bash support-files/validate-protocol.sh`: verify `8/8` pass.
- `bash tests/test-docs-audit.sh && bash tests/test-readme-shape.sh && bash tests/test-policy-shape.sh && bash tests/test-design-docs-policy.sh`: verify targeted checks pass.
- `bash tests/run-all.sh`: verify all `41/41` suite scripts pass.
- `~/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2`: verify `0` lint issues across the repository.
- Post-merge verification on `master`: confirm `validate-protocol.sh` `8/8`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, and `gh release view v7.21.2` succeed cleanly.

## Peer Review Log

- `2026-12-10` (`review-13`, `CHANGES REQUESTED`): two Minor findings (`ai/code-review-reports/` is git-ignored in `.gitignore` and omitted from committed baseline path list; `ai-policy-meta.md` delta extended to `## Scope` and `## Standard References`). Fixed both before re-review.
- `2026-12-10` (`review-14`, `APPROVED`): both `review-13` findings resolved; zero open findings.

## Risks and Rollback

- **Risk:** Consolidating multi-entry bursts could accidentally drop a nuance still relied on by a policy or test. **Mitigation:** Cross-check every retained invariant (`INV-001..INV-016`, `No markdown hyperlinks`, test anchors) against the original `2,034`-line file during peer review, and preserve all removed historical entries in `design-docs/protocol-decisions-archive.md`.
- **Risk:** Edited rules in `ai/policies/ai-policy-meta.md` could violate `### Rule Structure` or `### Normative Language`. **Mitigation:** Validate immediately with `support-files/validate-policy-authoring.sh ai/policies/ai-policy-meta.md` and run `tests/test-policy-shape.sh`.
- **Rollback:** All changes live on feature branch `refactor/consolidate-protocol-decisions` until squash-merge; reverting before merge requires only discarding the branch, and post-merge revert is a single `git revert` on `master`.

## Close Sequence

- **Repository:** `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`).
- **Base ref & merge mode:** `master`, `Merge Mode: direct` (squash-merge, delete branch, push `origin/master`).
- **Branch:** `refactor/consolidate-protocol-decisions` (opened only upon `"implement the plan"`, after baseline chore commit).
- **Baseline chore paths on `master` (before branching):** `ai/state/context.md`, `ai/state/progress.md`, `ai/daily-checkpoints/2026-12-10.md`, `ai/issues/open/consolidate-and-archive-protocol-decisions.md`, and `ai/plans/consolidate-and-archive-protocol-decisions.md` (`ai/code-review-reports/` stays untracked per `.gitignore`).
- **Ticket lifecycle:** `git mv` `ai/issues/open/consolidate-and-archive-protocol-decisions.md` to `in-progress/` on branch open; at close, attach this plan under `## Implementation Plan`, replace the dated plan link with `Plan attached below.`, `git mv` to `ai/issues/closed/consolidate-and-archive-protocol-decisions.md`, and delete `ai/plans/consolidate-and-archive-protocol-decisions.md`.
- **Release (`v7.21.2` PATCH):** Draft announcement, `README.md` banner, and release notes in a temp file, obtain explicit user approval via `ask_user`, commit `docs/announcements/v7.21.2.md` and `README.md` on the branch, run checkpoint on branch, commit, squash-merge to `master`, delete branch, push `origin/master`, create annotated tag `v7.21.2`, push tag, publish GitHub Release `v7.21.2`, and run post-merge verification (`validate-protocol.sh`, `test-docs-audit.sh`, `test-readme-shape.sh`).
