<!-- STATE-FILE-HEADER: context.md START -->
**State-file header. Source: `ai-policy-common.md`, section `## State File Ownership Protocol`, subsection `### Canonical State-File Headers`. Canonical; copy verbatim; do not edit.**

- **Write only:** the present, in `## Current Status` and `## Active Working Context`, edited in place.
- **Never write:** history, completed work, plans, runbooks, ledgers, commands, implementation steps, investigation notes, transcripts, or git metadata. Completed work goes to `progress.md`, pending work to `next-steps.md`, and durable detail to Project Knowledge.
- **Brevity:** at most three short bullets per item, with a pointer to Project Knowledge for detail.
- **Size:** counted in the shared state-file budget in `ai-policy-common.md`. Move resolved items to the diary first; if the shared budget is still exceeded, keep live items and report the overage.
- **Writer:** only the project-root orchestrator writes this file; other agents report on the coordination board.
- **Repair:** if this block is missing or does not match the policy, run `repair state files`. Never rewrite it by hand.

<!-- STATE-FILE-HEADER: context.md END -->

# Project Context

## Current Status

- **Milestone**: v7.20.0 live; standalone `ai-policy-refactoring-and-upgrading.md` (`Mode: trigger`, `refactor`/`refactoring`/`upgrade`/`upgrading`) shipped.
- **Validation**: validator 8/8; suite 41/41; audit 81/0; index 28/19/70; markdownlint 0 (changed files); shellcheck -S warning 0; `restore-ai` PowerShell checks verified on `win11` (`pwsh 7.7.0` and `powershell 5.1.26100.9818`).
- **Stores**: project 16 files (9 standalone under 3 KB), user 31 (27 standalone under 3 KB), team when configured; `ai/shared/` keeps coordination and handoffs.
- **Issues**: 6 open, 0 in-progress, 181 closed; GitHub #14 is closed.
- **Release**: v7.20.0 is live; the announcement and README banner are published.

## Active Working Context

- **Objective**: implement the approved slide-deck plan (`ai/plans/slide-deck-ordering-and-flow-improvements.md`), then the readability ticket; 6 open issues remain.
- **Slide deck**: plan APPROVED (`review-05`): pain-to-answer overview slide, four moves, first D2 diagram (compaction, 40-unit labels); fonts, redraws, and policy in `readable-slide-deck-type-scale-and-diagrams.md`; details in `ai/knowledge/slide-deck-visual-system.md`.
- **Triage design (grilled)**: one shared `ai-policy-triage.md` (`Mode: trigger`) plus `triage-prs.md` (`v7.14.0`) and `triage-issues.md` (`v7.15.0`); targeted checks, 30-item cap, `ai/artifacts/` reports.
- **Windows verification**: run real `.ps1` checks in an available Windows environment per `ai-customization.md`; personal `win11` VM details live in User Knowledge (`windows-win11-vm-powershell-testing.md`).
- **Repair cost**: solved in `v7.19.0` via `STEP-PRESCAN-KNOWLEDGE-CORPUS` compliant-skip (zero delta files), `dry run` retirement, and `>14`-day `progress.md` batch archiving.
- **Boot cost**: the fixed boot baseline is about 140 KB; the common policy stays as is; the progress window is the lever; details in `ai/knowledge/boot-baseline-token-cost-levers.md`.
- **Protected spec paths evaluation**: layout delivered (`/tests/`, `/design-docs/specs/`); gates/markers missing; conflicts with TDD/design-docs policies identified.
- **Live user store**: active store `~/.ai/knowledge/` (31 files); no old-layout fallback present; confirm the migration item is done.
- **Design docs and artifacts**: 0 design docs in `ai/knowledge/`; protocol design docs deferred; `ai/artifacts/` holds `Simple-AI-Workflow.pptx`, `knowledge-repair-2026-12-04/`, and `2026-12-08_21-11_issue-triage.md`.
- **Azure pack**: merged and live; labs 1-3 are cloud-free; the what-if gate is in lab 4; details in the closed ticket's attached plan.
- **Always-on**: the 2026-08-31 ADRs chose the two-layer division; the index has no fixed cap; the routing caveat is resolved.
- **Plan review**: a policy or procedure change carries the protocol ADR entry; a missing entry is Major.
- **Young learner design**: distribution policy plus lesson skill, dialect-first, Python-target transpiler, explicit types; decisions in the 2026-11-26 diary.
- **Skills**: 1 workflow package (`kanban-board`), 0 project packages, user root live; team skills only when configured.
