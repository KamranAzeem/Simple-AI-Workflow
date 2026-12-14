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

- **Milestone**: the test cleanup is built on `feature/test-cleanup-structural-checks` (no release): nine wording tests deleted, pins and live counts stripped, `POLICY_FLOOR` removed; v7.29.0 stays the latest release.
- **Validation**: validator 8/8; suite 33/33 in 49 s (was 42 in 80 s); checker Bash 65/65, PowerShell 7 108/108 on `win11` (not re-run; its retirement is ticketed); docs checks are link-only (`tests/test-docs-links.sh`).
- **Stores**: project 16 files (9 standalone under 3 KB), user 32 (27 standalone under 3 KB), team when configured; `ai/shared/` keeps coordination and handoffs.
- **Issues**: 12 open, 0 in-progress, 211 closed; GitHub #14 is closed.
- **Release**: v7.29.0 is the latest (tag, GitHub Release, announcement, README banner, ADR); the test cleanup ships without a tag.

## Active Working Context

- **Objective**: ship the test cleanup (squash merge, no tag), then pick the next ticket from `next-steps.md`; the lean-workflow split is finished (v7.25.0 to v7.29.0).
- **Slide deck**: 94 slides at 2.4rem body (`38.4` px), no speaker notes, strict `audit-slides.sh` gate, 29 D2 diagrams, `.two-image-slide` layout; details in `ai/knowledge/slide-deck-visual-system.md`; the user does not want slide edits for now.
- **Windows verification**: `win11` is for end-user PowerShell scripts only; protocol and development work runs on Linux only (`ai-customization.md`); details in User Knowledge (`windows-win11-vm-powershell-testing.md`).
- **Boot cost**: boot no longer reads the diary (v7.23.0) and the knowledge policy is 12 KB (v7.24.0); the progress window is the next lever; details in `ai/knowledge/boot-baseline-token-cost-levers.md`.
- **Protected spec paths evaluation**: layout delivered (`/tests/`, `/design-docs/specs/`); gates/markers missing; conflicts with TDD/design-docs policies identified.
- **TDD verification pilot**: `WRITE-CHECKPOINT` spec and the Bash checker implemented (the PowerShell 7 checker is being retired); `2027-01-10` review.
- **Live user store**: active store `~/.ai/knowledge/` (32 files); no old-layout fallback present; confirm the migration item is done.
- **Design docs**: 0 in `ai/knowledge/`; `design-docs/` holds `protocol-decisions.md` (`154` active ADRs), `protocol-decisions-archive.md`, and `specs/` (`write-checkpoint-artifacts.md`).
- **Artifacts**: `ai/artifacts/` holds `Simple-AI-Workflow.pptx`, `knowledge-repair-2026-12-04/`, triage reports, and `2026-12-10_21-00_six-hour-run-and-smb-analysis.md`.
- **Always-on**: the 2026-08-31 ADRs chose the two-layer division; the index has no fixed cap; the routing caveat is resolved.
- **Plan review**: a policy or procedure change carries the protocol ADR entry; a missing entry is Major.
- **Young learner design**: distribution policy plus lesson skill, dialect-first, Python-target transpiler, explicit types; decisions in the 2026-11-26 diary.
- **Skills**: 1 workflow package (`kanban-board`), 0 project packages, 0 user packages; team skills only when configured.
- **Codebase map**: refreshed 2026-12-14; the freshness check has two outcomes, warns on a change, and never rewrites; only `codebase refresh` or `examine this codebase` rebuilds it.
- **User preference**: no unnecessary rules, over-engineering, ceremony, or edge-case handling; now a universal rule in the common policy (process and protocol only; code, tests, and security stay outside).
- **Test rule (this repository only)**: tests stay simple and structural; no prose pins, no live-count pins, few shell scripts; `POLICY_FLOOR` is removed; the ADR is `2026-12-14: Tests check structure and behavior...`.
