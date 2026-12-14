> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.

# Codebase Skeleton Map: Simple-AI-Workflow

## Context

- **Last examined**: 2026-12-14
- The repository is both the workflow clone and the protocol product (`AGENTS.md`, policy tree, procedure tree, distribution scripts, tests, and user docs).
- Its own `ai/` holds state, tickets, plans, knowledge, reviews, notes, and artifacts on the same root.
- This is a Level 0 map (`<= 15,000` bytes): directories, build/test/CI entrypoints, and key dependencies, not a signature dump.
- The map is an index for finding where to look. Read the live files for facts; counts and line numbers are deliberately left out because they go stale first.

## Rule or Fix

### Directory Map

- `AGENTS.md`: the thin boot protocol, configuration anchors, dispatch, precedence, and procedure tier.
- `ai-customization.md`: the project's workflow path, user path, active expertise, traits, compliance, design-docs location, and merge mode.
- `AGENTS.md`: the thin boot protocol, configuration anchors, dispatch, precedence, and procedure tier. It is copied verbatim into end-user projects.
- `ai-customization.md`: this project's workflow path, user path, active expertise, traits, compliance, design-docs location, merge mode, and development rules (review round cap, Windows VM scope, checkpoint checker rule).
- `ai/policies/`: one `ai-policy-<domain>.md` per domain; the common policy is always loaded. Each other policy declares one `## Loading` mode: `expertise` (listed in the customization), `trigger` (named phrases), or `procedure` (loaded by one procedure step). Groups: common and meta guardrails, review and issue management, knowledge, knowledge repair, team knowledge, user settings, triage, codebase examination, design docs, handoff, thinking modes, presentation, refactoring and upgrading, outbound content scrub, and domain rules (cloud, API, data, DBA, Linux, Windows, mobile, web, observability, accounting, career, academic). `compliance/` is an empty directory kept for the structural audit.
- `ai/procedures/`: one triggered procedure module per task (boot, checkpoint, issues, plans, peer review, handoff, backup and restore, repair of knowledge, state files, and user settings, design docs, codebase examination, PR and issue triage, project bootstrap).
- `ai/state/`, `ai/daily-checkpoints/`, `ai/issues/`, `ai/plans/`, `ai/knowledge/`, `ai/shared/`, `ai/skills/`: operational state, the diary archive, ticket directories (`open/`, `in-progress/`, `closed/`), transient plans, JIT knowledge, coordination board and handoffs, and the `kanban-board` skill package.
- `ai/code-review-reports/`, `ai/artifacts/`, `ai/notes/`, `ai/pending/`, `ai/secrets/`: local working areas excluded from boot scans.
- `design-docs/`: `protocol-decisions.md` (active ADR store), `protocol-decisions-archive.md` (history), and `specs/` (`policy-loading-contract.md`, `spec-template.md`, and the acceptance spec `write-checkpoint-artifacts.md`).
- `docs/`: user guides (setup, workflow, customization, policies, validation, compliance, multi-agent), `announcements/` (one file per release), `examples/` (customization presets, handoffs, knowledge base, skills), `exercises/azure-companion-architect/`, `personas/`, and the slide deck (`simple-ai-workflow-slides.md`, with `slides/` holding `assets/`, `diagrams/` D2 sources in `src/`, SVGs, `manifest.tsv`, and the built HTML).
- `support-files/`: sync scripts (`sync-agents-md.sh` and `.ps1`), backup scripts (`backup-ai.sh` and `.ps1`), `path-probe.sh` and `.ps1`, `validate-protocol.sh`, `validate-policy-authoring.sh`, the optional `index-protocol.sh` with its contract, and slide tools (`build-slides-html.sh`, `build-slide-diagrams.sh`, `audit-slides.sh`, `render-slides-preview.sh`, `slides-html.template.html`). Its `README.md` documents the end-user scripts.
- `tests/`: one `test-*.sh` per policy, procedure, script, or doc check, run by `run-all.sh`. Also `test-write-checkpoint-artifacts.ps1` (a PowerShell copy of the checkpoint checker; retirement is ticketed) and `verify-powershell-scripts.ps1` (end-user PowerShell script checks, Windows only). Fixture data lives in `fixtures/`, `handoff/`, `outbound-content-scrub/`, and `team-alpha/`.
- `README.md`, `LICENSE.md`, `.gitignore`, `.markdownlint-cli2.jsonc`, `.aiignore.example`, `.gitattributes`, `gitignore-example.txt`: repo metadata and distribution examples.
- `.kilo/`: Kilo runtime directory; not protocol state.

### Build, Test, and CI Entrypoints

- **CI/CD workflows**: None. (All validation runs via local scripts and test runners below.)
- **Protocol and authoring validation**: `bash support-files/validate-protocol.sh`, `bash support-files/validate-policy-authoring.sh <changed files>`, `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` after a trigger change, and `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md`.
- **Full test suite**: `bash tests/run-all.sh` (runs every `tests/test-*.sh`, stops at the first failure; `test-knowledge-repair-fixture.sh` runs with `--all`).
- **Checkpoint checker**: `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint` after each checkpoint and before the commit.
- **Docs-only changes**: `markdownlint-cli2` (`.markdownlint-cli2.jsonc`) and `bash tests/test-docs-links.sh`; add `bash tests/test-docs-audit.sh` when slides change.
- **Slides**: `bash support-files/build-slide-diagrams.sh` (D2 to SVG), `bash support-files/build-slides-html.sh`, `bash support-files/audit-slides.sh`, and `bash support-files/render-slides-preview.sh`.
- **Shell lint**: `shellcheck` on changed scripts.
- **End-user PowerShell scripts**: `tests/verify-powershell-scripts.ps1` on the Windows test VM only; protocol and development work runs on Linux.
- **Sync and backup helpers**: `bash support-files/sync-agents-md.sh` or `support-files/sync-agents-md.ps1`, and `bash support-files/backup-ai.sh` or `support-files/backup-ai.ps1`; each has a dry run.

### Dependencies

- `AGENTS.md` -> policy anchors and procedure triggers.
- `ai/procedures/*` -> loaded policies and support scripts.
- `ai/policies/*` -> `support-files/validate-policy-authoring.sh` and policy fixtures.
- `support-files/validate-protocol.sh` -> `AGENTS.md`, mandatory `ai/` directories, and `ai/shared/coordination.md`.
- `support-files/sync-agents-md.sh` and `.ps1` -> `AGENTS.md`, `ai/policies/`, `ai/procedures/`, and `docs/examples/customization-presets/`.
- `tests/*` -> policies, procedures, docs, slides, and support scripts (`tests/test-issue-policy.sh`, `tests/test-peer-review-policy.sh`, `tests/test-codebase-examination.sh`, `tests/test-docs-audit.sh`, `tests/test-docs-links.sh`).
- `docs/*` -> authoritative protocol modules under `AGENTS.md`, `ai/policies/`, and `ai/procedures/`.
- `docs/exercises/azure-companion-architect/*` -> README docs index and `tests/test-azure-exercises.sh`.
- `design-docs/protocol-decisions.md` -> decisions binding policy and procedure changes; a protocol-rule change adds an ADR entry and its `ADR-INDEX` line, and `tests/test-docs-links.sh` fails on a stale index.
- `design-docs/specs/write-checkpoint-artifacts.md` -> `tests/test-write-checkpoint-artifacts.sh` (and the PowerShell copy) check the checkpoint artifacts against this spec.
- `design-docs/specs/policy-loading-contract.md` -> `## Loading` declarations in policies, `tests/test-policy-load-paths.sh`, and `ai/procedures/load-context.md`.
- Boot and state surface: `AGENTS.md`, `ai/procedures/load-context.md`, `ai/procedures/post-compaction-recovery.md`, `ai/procedures/write-checkpoint.md`, the canonical state-file headers in `ai/policies/ai-policy-common.md`, `support-files/validate-protocol.sh`, `tests/test-load-context-boot.sh`, and `tests/test-state-file-budget.sh`.
- Plan, review, and ticket surface: `ai/policies/ai-policy-issue-management.md` (ticket fields, plan template, work-item invariants including the baseline commit), `ai/policies/ai-policy-code-review.md` (severity gate, 3-round loop cap, report format), `ai/policies/ai-policy-thinking-modes.md` (grilling and brainstorming), `ai/policies/ai-policy-design-docs.md`, `ai/procedures/manage-issues.md`, `ai/procedures/implement-plan.md`, `ai/procedures/run-peer-review.md`, and `tests/test-issue-policy.sh`, `tests/test-peer-review-policy.sh`, `tests/test-thinking-modes-policy.sh`.
- Knowledge surface: `ai/policies/ai-policy-knowledge.md` (stores, file standards, header literal), `ai/policies/ai-policy-knowledge-repair.md` (five-file batches, pass memory, manifests), `ai/procedures/repair-knowledge-files.md`, `ai/policies/ai-policy-team-knowledge.md`, and `tests/test-knowledge-repair-fixture.sh`.
- Triage surface: `ai/policies/ai-policy-triage.md`, `ai/procedures/triage-prs.md`, `ai/procedures/triage-issues.md`, and their tests.
- Handoff surface: `ai/policies/ai-policy-handoff.md`, `ai/procedures/create-handoff.md`, `ai/shared/coordination.md`, `ai/shared/handoffs/`, `tests/test-create-handoff.sh`, and `docs/multi-agent-runbook.md`.
- Slide surface: `docs/simple-ai-workflow-slides.md`, `docs/slides/diagrams/src/*.d2` through `manifest.tsv`, the slide tools in `support-files/`, `ai/policies/ai-policy-presentation.md`, and `tests/test-docs-audit.sh`.

## Why

- A map kept on disk lets a later examination choose the smallest area to load instead of re-reading the whole repository.
- The surface lists above show which policies, procedures, scripts, and tests move together, so a change starts from the whole cone of influence and not one file.
- The repository is policy text plus fixtures. The map is the navigation layer; the policy modules remain the rules.

## Verify

- The live tree is the source of truth for counts: policies, procedures, tests, Project Knowledge, User Knowledge, design docs, open tickets, and skills.
- Run `support-files/validate-protocol.sh`; it asserts the mandatory paths and the coordination file.
- Run `tests/run-all.sh`; the suite is the executable contract for the scripts and docs.
- Recheck a cited line before editing; policy and procedure line numbers move when a section is added.

## Caveats

- Line references are a point-in-time snapshot and drift when files move. The live tree is the source of truth for counts.
- This map is not a rule source. The owning policy or procedure governs a conflict.
- The v7.7.0 migration moved the project store to `ai/knowledge/`, the user store to `knowledge/`, and the team store to `knowledge/`. The map reflects the new layout.
