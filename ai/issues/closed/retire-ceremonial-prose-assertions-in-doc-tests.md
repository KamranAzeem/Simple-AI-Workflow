Reported: 2026-12-06
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Remove ceremonial heading and prose assertions from documentation tests

Description:

## Problem

Several test scripts in `tests/` assert exact headings, wording, and prose phrases inside user-facing documentation (`docs/*.md` and `README.md`). Documentation headings and phrasing evolve frequently, so those assertions create maintenance ceremony without testing real functionality.

## Scope

- Audit and remove exact heading and prose-wording assertions across documentation tests while preserving mechanical checks (syntax, parsing, local link verification, ADR index sync, HTML deck rebuild sync, diagram manifest and `32px` checks, derived repository counts, secrets/GUID bans, and Bicep builds):
  - `tests/test-docs-audit.sh`: remove exact phrase/heading assertions against `docs/workflow-guide.md`, `docs/setup.md`, `docs/ai-provider-selection-guide.md`, `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`, `docs/simple-ai-workflow-slides.md` (catalog wording), and `docs/announcements/*`; keep retired-file checks, kept-file existence, ADR index sync, HTML rebuild sync, manifest/asset checks, and derived counts.
  - `tests/test-skills-index.sh`, `tests/test-team-knowledge.sh`, `tests/test-customization-presets.sh`: remove doc-wording pins on `docs/workflow-guide.md`, `docs/ai-customization-guide.md`, `docs/simple-ai-workflow-slides.md`, and `README.md` while keeping all protocol, script, preset-file, and fixture checks.
  - `tests/test-azure-exercises.sh`: remove brittle heading/prose pins on lab markdown files while keeping file existence, local link verification, money/currency/GUID/secret/PEM checks, and Bicep syntax/build checks.
  - Update `docs/protocol-validation-system.md` to reflect the slimmed mechanical checks.

## Acceptance criteria

- Documentation tests check only mechanical invariants (file presence, link resolution, syntax/parsing, ADR index sync, HTML/diagram build integrity, derived counts, and secret/identifier bans) with no exact doc-prose or doc-heading pins.
- Rewording headings or prose in `docs/*.md` or `README.md` without breaking links, builds, or counts keeps `bash tests/run-all.sh` passing.
- `shellcheck -S warning`, `markdownlint-cli2`, `support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-08: Implemented across 8 test scripts and `docs/protocol-validation-system.md`, verified with `shellcheck`, `markdownlint-cli2`, `validate-protocol.sh` (`8/8`), `tests/run-all.sh` (`40/40`), and behavioral rewording/broken-link probes (`review-32` `APPROVED`). Plan attached below.

## Implementation Plan

````markdown
# Plan: Retire ceremonial heading and prose assertions from documentation tests

## Goal

Remove exact heading, phrasing, and prose-wording assertions on `docs/*.md`, `README.md`, and ADR prose from documentation tests while preserving and strengthening mechanical invariants (file presence, local link resolution, ADR index sync, HTML/diagram build integrity, derived counts, hygiene/stale-token bans, and lab-safety/Bicep checks).

## Evidence

- Ticket: `ai/issues/open/retire-ceremonial-prose-assertions-in-doc-tests.md` (`Reported: 2026-12-06`, `M`, `P3`, `Blocked by` absent/empty).
- Full reads completed:
  - `tests/test-docs-audit.sh` (378 lines): mixes mechanical checks with positive heading/prose pins on `docs/workflow-guide.md`, `docs/setup.md`, `docs/ai-provider-selection-guide.md`, `docs/post-compaction-reload-trigger-setup.md`, `docs/protocol-validation-system.md`, `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`, `docs/announcements/v7.7.0.md`, and individual ADR entries in `design-docs/protocol-decisions.md`; lacks a general local-link check across `docs/*.md`.
  - `tests/test-skills-index.sh` (186 lines): lines 165-167 and 178-179 pin `docs/announcements/v7.7.0.md` title, `README.md` (`v7.7.0`), `docs/workflow-guide.md` (`kanban-board`), and `docs/simple-ai-workflow-slides.md` (`kanban-board`).
  - `tests/test-team-knowledge.sh` (188 lines): lines 141-158 pin prose in `docs/ai-customization-guide.md`, `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`, `README.md`, `docs/ai-customization.md`, and `docs/announcements/v7.1.0.md`, alongside the `LIVE_FILES` legacy-path guard (`team-knowledge/|lessons/`).
  - `tests/test-customization-presets.sh` (167 lines): lines 139-162 pin `## 11. Presets by Role`, trait labels, and `MD044` wording in `docs/ai-customization-guide.md`, `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`, `docs/ai-customization.md`, and 5 ADR headings in `design-docs/protocol-decisions.md`.
  - `tests/test-azure-exercises.sh` (187 lines): lines 36-53 and 109-128 pin exact lab headings (`## Scenario`, `## Prerequisites`, `## The prompt`, `## Verification`, `## Reflection`, `## Teardown`, `## Restored check`) and topic terms (`nsg rule`, `systemctl stop`, `hub`, `peering`, `ADR`), alongside mechanical file, link, safety, and Bicep checks.
  - `tests/test-sync-init.sh` (405 lines): Case 16 (lines 318-338) pins headings and wording in `docs/setup.md` and `docs/ai-customization-guide.md` alongside structural `guide_roles = live_list` and `setup_roles` checks.
  - `tests/test-config-resolution.sh` (77 lines): lines 32-38 pin `docs/ai-customization-guide.md` and `docs/user-settings.md` wording alongside `docs/ai-customization.md` template-key checks and sync tests.
  - `tests/test-scope-migration.sh` (124 lines): lines 107 and 111-115 pin exact headings and wording inside `docs/announcements/v7.7.0.md` alongside the live-path `old_tokens` hygiene guard and `README.md` link/migration-table checks.
  - `tests/test-protocol-references.sh` (146 lines): line 117 enforces an order-drift regression ban forbidding ordered close phrases from leaking into `docs/workflow-guide.md` and `README.md` (intentional negative guard, kept intact).
  - `docs/protocol-validation-system.md` (79 lines): describes the current `test-docs-audit.sh` assertions.
- Live read-only link check across `docs/*.md`, `docs/announcements/*.md`, and `docs/personas/*.md` (excluding fenced code blocks): `0` broken local links.
- Working tree baseline state: uncommitted `v7.19.0` checkpoint in `ai/state/progress.md`, `ai/state/context.md`, and `ai/daily-checkpoints/2026-12-08.md`.

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, backed by Round 1 user grilling decisions.

## Context

Tests in `tests/` should guard mechanical invariants and safety/hygiene regressions rather than snapshotting headings or prose sentences in `docs/*.md` and `README.md`. User Round 1 decisions (2026-12-08) locked:

1. Expand scope to also remove `docs/*.md` heading/wording pins in `tests/test-sync-init.sh` (Case 16) and `tests/test-config-resolution.sh` while keeping structural role/template checks.
2. Keep mechanical hygiene, stale-token, retired-link, and lab-safety guards (`—`, AI-tell words, `Cline`, `ls -R`, `GPT-5.4`, `kamran@wbitt.com`, `protocol-verification-toolchain`, `team-knowledge/|lessons/`, `az` create bans in design labs 01..03, `az group delete`/`show` in labs 04..06, money/GUID/secret/PEM bans, runbook dedup bans, and `README.md` retired-doc/old-announcement link bans), while removing all positive heading, prose, and phrase pins across `docs/*.md` and `README.md`.
3. Add a general local-link resolver across `docs/*.md`, `docs/announcements/*.md`, and `docs/personas/*.md` in `tests/test-docs-audit.sh`; keep `ADR-INDEX` sync, duplicate-heading checks, and non-`docs` protocol/knowledge/spec checks (`AGENTS.md`, `ai/procedures/post-compaction-recovery.md`, `ai/knowledge/*.md`, `design-docs/specs/policy-loading-contract.md`); and drop per-ADR heading/prose assertions from `tests/test-docs-audit.sh` and `tests/test-customization-presets.sh`.
4. Land without a release tag per `design-docs/protocol-decisions.md` (`2026-11-26: Docs-only changes may land without a release`), as zero policy, procedure, trigger, or runtime script behavior changes.

## Decisions (ADR)

- **ADR-1 (Mechanical-only doc test surface)**: Keep link resolution, file presence, `ADR-INDEX` sync, HTML/diagram build integrity, derived counts, hygiene/stale-token bans, and lab-safety/Bicep checks; remove all positive heading and prose pins on `docs/*.md`, `README.md`, and individual ADR entries so rewording documentation never breaks `tests/run-all.sh`.
- **ADR-2 (Full-suite sweep across `test-sync-init.sh` and `test-config-resolution.sh`)**: Include those two scripts in the cleanup rather than leaving isolated `docs/*.md` wording pins outside the five scripts originally named in the ticket.
- **ADR-3 (No release tag)**: Because `AGENTS.md`, `ai/policies/*`, `ai/procedures/*`, and `support-files/*.sh`/`*.ps1` behavior stay unchanged, ship directly to `master` without a version bump or release tag.

## Deltas

- `tests/test-docs-audit.sh`:
  - Remove positive heading, phrase, and table-row-order pins against `docs/ai-provider-selection-guide.md`, `docs/setup.md`, `docs/post-compaction-reload-trigger-setup.md`, `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`, `docs/workflow-guide.md`, `docs/protocol-validation-system.md` (both `present "workflow"` and `absent "global"`), `docs/announcements/v7.7.0.md` (`## Migration map`, `scope-migration-<date>`, `removed in v7.8.0`), and per-ADR assertions on `design-docs/protocol-decisions.md`.
  - Keep retired-doc `missing` checks, kept-doc and announcement `exists` checks plus release-tag URL checks, `README.md` announcement/index link checks and retired-link `absent` checks, `ADR-INDEX` sync + duplicate-heading check, `protocol-verification-toolchain` reference ban, em-dash/AI-tell/stale-token hygiene checks, `manifest.tsv` + `32px`/`24px` SVG + slide asset checks, `build-slides-html.sh`/`render-slides-preview.sh`/`slides-html.template.html`/HTML rebuild `cmp -s` checks, derived counts in `DECK`, `test-path-probe.sh`/`test-scope-migration.sh` existence checks, and non-`docs` checks (`COMPACTION_KNOWLEDGE`, `PROCEDURE`, `AGENTS`, `SCOPE_KNOWLEDGE`, `RELEASE_KNOWLEDGE`, `SPEC`, `MAP`).
  - Add a fenced-block-aware local markdown link resolver across `docs/*.md`, `docs/announcements/*.md`, and `docs/personas/*.md`.
- `tests/test-skills-index.sh`:
  - Remove doc-prose/title pins on `docs/announcements/v7.7.0.md`, `README.md` (`v7.7.0` and `docs/announcements/v7.7.0.md`), `docs/workflow-guide.md` (`kanban-board`), and `docs/simple-ai-workflow-slides.md` (`kanban-board`); keep all fixture, protocol, and `ai/skills/kanban-board/SKILL.md` checks.
- `tests/test-team-knowledge.sh`:
  - Remove doc-wording pins on `docs/ai-customization-guide.md`, `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`, `README.md`, `docs/ai-customization.md` (`team-alpha`), `docs/announcements/v7.1.0.md` (`# v7.1.0`), and the two ADR-wording pins on `design-docs/protocol-decisions.md` (`Team lessons are Class A`, `Team skills are deferred`); keep `docs/ai-customization.md` template key checks (`Team AI Directory`, `Team AI Knowledge Repository`), the `LIVE_FILES` legacy-path guard (`team-knowledge/|lessons/`), and all policy/procedure/fixture/validator checks.
- `tests/test-customization-presets.sh`:
  - Remove `docs/ai-customization-guide.md` (`## 11. Presets by Role`, trait formatting, `linux-system-admin`), `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`, `docs/ai-customization.md` (`coding-baseline`, `linux-system-admin`, `markdownlint-disable-next-line MD044`), and `design-docs/protocol-decisions.md` ADR heading pins; keep all 8 preset file checks under `docs/examples/customization-presets/`.
- `tests/test-azure-exercises.sh`:
  - Remove exact lab headings (`## Scenario`, `## Prerequisites`, `## The prompt`, `## Verification`, `## Reflection`, `## Teardown`, `## Restored check`) and topic wording pins (`nsg rule`, `systemctl stop`, `hub`, `peering`, `ADR`); keep file existence, local link verification, `README.md` link check, `index.md` runbook link, runbook dedup guards, money/currency/GUID/secret/PEM bans, `az` safety bans in design labs 01..03, `az group delete`/`show` checks in labs 04..06, and Bicep syntax/API-version/resource/build checks.
- `tests/test-sync-init.sh`:
  - In Case 16, remove `docs/setup.md` and `docs/ai-customization-guide.md` heading/prose pins; keep `guide_roles = live_list`, `setup_roles` in `live_list`, `template has no Default Shell`, and `presets have no Default Shell`.
- `tests/test-config-resolution.sh`:
  - Remove `docs/ai-customization-guide.md` and `docs/user-settings.md` wording pins; keep `docs/ai-customization.md` template-key checks (`User AI Directory` present, `Default Shell` absent) and all protocol/validator/sync checks.
- `tests/test-scope-migration.sh`:
  - Remove the positive heading and prose pins on `docs/announcements/v7.7.0.md` (lines 107 and 111-115); keep live file checks, `old_tokens` hygiene guard, index scope token checks, `README.md` link check, and `## Path migration in v7.7.0` regression ban.
- `docs/protocol-validation-system.md`:
  - Update the descriptions of `test-docs-audit.sh` and related doc fixtures to reflect mechanical invariants (file presence, link resolution, ADR index sync, HTML/diagram rebuild integrity, derived counts, and hygiene/safety bans) with no heading/prose pins.

## Acceptance Criteria

- **AC-1 (Mechanical-only doc test surface)**: Documentation tests check only mechanical invariants (file presence, local link resolution, syntax/parsing, ADR index sync, HTML/diagram build integrity, derived counts, and hygiene/secret/safety bans) with zero positive heading, prose, or ADR-wording pins on `docs/*.md`, `README.md`, or `design-docs/protocol-decisions.md`.
  - Behavioral assertion: `bash tests/test-docs-audit.sh`, `bash tests/test-skills-index.sh`, `bash tests/test-team-knowledge.sh`, `bash tests/test-customization-presets.sh`, `bash tests/test-azure-exercises.sh`, `bash tests/test-sync-init.sh`, `bash tests/test-config-resolution.sh`, and `bash tests/test-scope-migration.sh` pass, and an audit of those scripts finds zero positive `present`/`require_in`/`grep` wording pins on `docs/*.md`, `README.md`, or ADR entries.
- **AC-2 (Rewording docs keeps suite green)**: Rewording headings or prose in `docs/*.md` or `README.md` without breaking links, builds, counts, or hygiene bans keeps `bash tests/run-all.sh` passing.
  - Behavioral assertion (red-first verification): in a temporary copy or non-committed test harness check, rewording sample headings/prose in `docs/workflow-guide.md`, `docs/setup.md`, `docs/ai-customization-guide.md`, `docs/exercises/azure-companion-architect/lab-01-briefing.md`, and `README.md` fails before the fix and passes all `40` scripts in `bash tests/run-all.sh` after the fix; breaking a local link in `docs/*.md` fails `bash tests/test-docs-audit.sh`.
- **AC-3 (Validation suite and doc sync)**: `shellcheck -S warning`, `markdownlint-cli2`, `support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass, and `docs/protocol-validation-system.md` matches the updated test surface.
  - Behavioral assertion: all four commands exit `0` after final edits with zero warnings/errors.

## Verification

- TDD red-first check before editing test scripts: verify that rewording a heading/prose line in `docs/workflow-guide.md` and `docs/exercises/azure-companion-architect/lab-01-briefing.md` triggers failure under the current `tests/test-docs-audit.sh` and `tests/test-azure-exercises.sh` (revert the temporary test probe immediately), and verify that adding a broken link in a temp test copy fails the new `docs/*.md` link check in `tests/test-docs-audit.sh` before settling.
- After editing:
  - `shellcheck -S warning tests/*.sh`
  - `markdownlint-cli2 docs/protocol-validation-system.md ai/issues/open/retire-ceremonial-prose-assertions-in-doc-tests.md ai/plans/retire-ceremonial-prose-assertions-in-doc-tests.md`
  - `bash support-files/validate-protocol.sh`
  - `bash tests/run-all.sh`
  - Re-test rewording headings/prose in `docs/*.md` and `README.md` (temporarily, then revert) to confirm `bash tests/run-all.sh` passes, and verify a temporary broken link in `docs/*.md` fails `bash tests/test-docs-audit.sh` (then revert).

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-08_19-48_review-30.md`): **CHANGES REQUESTED** (2 Major: added `tests/test-scope-migration.sh` `v7.7.0.md` prose pins and `tests/test-team-knowledge.sh` ADR-wording pins to `## Deltas`; noted `tests/test-protocol-references.sh` negative order-drift guard in `## Evidence`).
- Round 2 (`ai/code-review-reports/2026-12-08_19-50_review-31.md`): **APPROVED** (all Round 1 findings resolved; Close Sequence, baseline, and behavioral assertions verified).

## Risks and Rollback

- **Risk 1**: Removing a wording pin could accidentally drop a real hygiene or safety ban (such as `az` create commands in design labs or stale `Cline` references). Mitigation: separate positive wording/heading checks from negative hygiene/safety bans line by line during edits and verify in peer review.
- **Risk 2**: New `docs/*.md` link resolver could false-positive on fenced code examples. Mitigation: strip fenced code blocks (` ``` `) before extracting markdown links, matching the verified `0`-broken baseline.
- **Rollback**: All changes are isolated on branch `feature/retire-ceremonial-prose-assertions-in-doc-tests`; revert or drop the branch before squash-merge if needed.

## Close Sequence

- **Repository**: `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Merge mode**: `direct` (squash-merge to `master`, delete feature branch, push to `origin/master`)
- **Feature branch**: `feature/retire-ceremonial-prose-assertions-in-doc-tests`
- **Baseline chore commit before branching**: stage and commit `ai/state/progress.md`, `ai/state/context.md`, `ai/daily-checkpoints/2026-12-08.md`, `ai/issues/open/retire-ceremonial-prose-assertions-in-doc-tests.md`, and `ai/plans/retire-ceremonial-prose-assertions-in-doc-tests.md` on `master` after verifying clean status against that exact baseline path list.
- **Ticket**: move `ai/issues/open/retire-ceremonial-prose-assertions-in-doc-tests.md` to `ai/issues/in-progress/` on branch open; attach plan under `## Implementation Plan`, replace active plan link with `Plan attached below.`, and move to `ai/issues/closed/retire-ceremonial-prose-assertions-in-doc-tests.md` before deleting `ai/plans/retire-ceremonial-prose-assertions-in-doc-tests.md`.
- **Checkpoint**: run `PROCEDURE WRITE-CHECKPOINT` on the branch before the final branch commit.
- **Release**: none (`docs/tests`-only cleanup per `2026-11-26: Docs-only changes may land without a release`).
- **Evidence required**: `shellcheck -S warning`, `markdownlint-cli2`, `support-files/validate-protocol.sh`, `bash tests/run-all.sh` (`40/40`), `APPROVED` implementation peer review report, clean branch/tree terminal gate, and pushed `master`.
````
