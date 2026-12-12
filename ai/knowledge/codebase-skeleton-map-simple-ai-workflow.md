> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.

# Codebase Skeleton Map: Simple-AI-Workflow

## Context

- **Last examined**: 2026-12-10
- The repository is both the workflow clone and the protocol product (`AGENTS.md`, policy tree, procedure tree, distribution scripts, tests, and user docs).
- Its own `ai/` holds state, tickets, plans, knowledge, reviews, notes, and artifacts on the same root.
- This is a Level 0 map (`<= 15,000` bytes): directories, build/test/CI entrypoints, and key dependencies, not a signature dump.

## Rule or Fix

### Directory Map

- `AGENTS.md`: the thin boot protocol, configuration anchors, dispatch, precedence, and procedure tier.
- `ai-customization.md`: the project's workflow path, user path, active expertise, traits, compliance, design-docs location, and merge mode.
- `ai/policies/`: 28 modular policy files covering common guardrails, meta authoring, review, issue management, knowledge, triage, examination, presentation, refactoring and upgrading, and domain rules.
- `ai/procedures/`: 19 triggered procedure modules (`load-context`, `manage-issues`, `implement-plan`, `run-peer-review`, `examine-codebase`, `triage-prs`, `triage-issues`, `write-checkpoint`, etc.).
- `ai/state/`, `ai/daily-checkpoints/`, `ai/issues/`, `ai/plans/`, `ai/knowledge/`, `ai/shared/`, `ai/skills/`: operational state, diary archive, ticket directories (`open/`, `in-progress/`, `closed/`), transient plans, JIT knowledge, coordination board/handoffs, and `kanban-board` skill.
- `ai/code-review-reports/`, `ai/artifacts/`, `ai/notes/`, `ai/pending/`, `ai/secrets/`: local working areas excluded from boot scans.
- `design-docs/`: `protocol-decisions.md` active ADR store, `protocol-decisions-archive.md` historical archive, and `specs/` templates and acceptance contracts (including `write-checkpoint-artifacts.md`).
- `docs/`: user-facing guides, presets, exercises, announcements, and slide deck (`docs/simple-ai-workflow-slides.md` and `docs/slides/`).
- `support-files/`: sync scripts (`sync-agents-md.sh`, `sync-agents-md.ps1`), `validate-protocol.sh`, `validate-policy-authoring.sh`, backup helpers, and slide build/audit/render tools.
- `tests/`: automated fixture suite (`tests/run-all.sh`); includes `test-write-checkpoint-artifacts.sh` (and PowerShell 7 `test-write-checkpoint-artifacts.ps1`), `verify-powershell-scripts.ps1`, `test-issue-policy.sh`, `test-peer-review-policy.sh`, `test-codebase-examination.sh`, `test-refactoring-and-upgrading-policy.sh`, `test-docs-audit.sh`, `test-docs-links.sh`.
- `README.md`, `LICENSE.md`, `.gitignore`, `.markdownlint-cli2.jsonc`, `.aiignore.example`, `.gitattributes`, `gitignore-example.txt`: repo metadata and distribution examples.
- `.kilo/`: Kilo runtime directory; not protocol state.

### Build, Test, and CI Entrypoints

- **CI/CD workflows**: None. (All validation runs via local scripts and test runners below.)
- **Protocol and authoring validation**: `bash support-files/validate-protocol.sh` (`8/8` checks), `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`, and `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md`.
- **Full test suite**: `bash tests/run-all.sh` (runs all `tests/test-*.sh` scripts; `test-knowledge-repair-fixture.sh --all` runs extended repair cases).
- **Docs, lint, and slides**: `markdownlint-cli2` (`.markdownlint-cli2.jsonc`), `shellcheck`, `bash support-files/build-slides-html.sh`, and `bash support-files/audit-slides.sh`.
- **Sync and backup helpers**: `bash support-files/sync-agents-md.sh` / `support-files/sync-agents-md.ps1` and `bash support-files/backup-ai.sh` / `support-files/backup-ai.ps1`.

### Dependencies

- `AGENTS.md` -> policy anchors and procedure triggers.
- `ai/procedures/*` -> loaded policies and support scripts.
- `ai/policies/*` -> `support-files/validate-policy-authoring.sh` and policy fixtures.
- `support-files/validate-protocol.sh` -> `AGENTS.md`, mandatory `ai/` directories, and `ai/shared/coordination.md`.
- `support-files/sync-agents-md.sh` and `.ps1` -> `AGENTS.md`, `ai/policies/`, `ai/procedures/`, and `docs/examples/customization-presets/`.
- `tests/*` -> policies, procedures, docs, slides, and support scripts (`tests/test-issue-policy.sh`, `tests/test-peer-review-policy.sh`, `tests/test-codebase-examination.sh`, `tests/test-docs-audit.sh`, `tests/test-docs-links.sh`).
- `docs/*` -> authoritative protocol modules under `AGENTS.md`, `ai/policies/`, and `ai/procedures/`.
- `docs/exercises/azure-companion-architect/*` -> README docs index and `tests/test-azure-exercises.sh`.
- `design-docs/protocol-decisions.md` -> decisions binding policy and procedure changes.
- Plan-quality and review surface: `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-code-review.md` (the uniform Critical, Major, and Minor gate; the 3-round loop cap with `Round: N of <max>` and a stuck report; reference search only when a name or path changes; `Testing`; `Accepted Risks / Waivers`), `ai/policies/ai-policy-design-docs.md`, and `The plan template, assertion floor, depth, and clean-tree gate are live.`
- Handoff surface: `ai/policies/ai-policy-handoff.md`, `ai/procedures/create-handoff.md`, `ai/shared/coordination.md`, `ai/shared/handoffs/`, `tests/test-create-handoff.sh`, and `docs/multi-agent-runbook.md`.

## Why

- A map kept on disk lets a later examination choose the smallest area to load instead of re-reading the whole repository.
- The plan-quality and handoff surfaces above are the parts a change to plans, reviews, tickets, coordination, or handoffs touches first.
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
