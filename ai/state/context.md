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

- **Milestone**: v7.34.0 is shipped (tag, GitHub Release, announcement, README banner, ADR); `ai/pending/` and `ai/secrets/` are removed from the mandatory layout with strict ignore-only handling for `ai/secrets/` (`AGENTS.md` is 155 lines, so downstream projects run `sync-agents-md`).
- **Validation**: validator 8/8; suite 34/34; the Bash checker 65/65 is the only checkpoint checker; `verify-powershell-scripts.ps1` ALL CHECKS PASSED on `win11`; docs checks are link-only (`tests/test-docs-links.sh`).
- **Stores**: project 16 files (9 standalone under 3 KB), user 35 (30 standalone under 3 KB), team when configured; `ai/shared/` keeps coordination and handoffs.
- **Issues**: 7 open local, 0 in-progress, 222 closed; GitHub #16, #18, and #20 are open, and #14, #15, #17, and #19 are closed.
- **Release**: v7.34.0 is the latest; downstream projects pull and run `sync-agents-md` (`AGENTS.md` removed two anchors, now 155 lines).

## Active Working Context

- **Objective**: pick the next ticket from `next-steps.md`; v7.31.1 and the docs update for v7.12 to v7.31.1 are finished.
- **Slide deck**: 94 slides at 2.4rem body (`38.4` px), no speaker notes, strict `audit-slides.sh` gate, 29 D2 diagrams, `.two-image-slide` layout; details in `ai/knowledge/slide-deck-visual-system.md`; the user does not want slide edits for now.
- **Windows verification**: `win11` is for end-user PowerShell scripts only; protocol and development work runs on Linux only (`ai-customization.md`); details in User Knowledge (`windows-win11-vm-powershell-testing.md`); the user asked for efficient use, the latest pulled, and the `Z:` drive.
- **Boot cost**: boot no longer reads the diary (v7.23.0) and the knowledge policy is 12 KB (v7.24.0); the progress window is the next lever; details in `ai/knowledge/boot-baseline-token-cost-levers.md`.
- **TDD verification pilot**: `WRITE-CHECKPOINT` spec and the Bash checker (the only checker); `2027-01-10` review.
- **Live user store**: active store `~/.ai/knowledge/` (35 files); no old-layout fallback present; confirm the migration item is done.
- **Design docs**: 0 in `ai/knowledge/`; `design-docs/` holds `protocol-decisions.md` (`111` active ADRs, `46,384` bytes), `protocol-decisions-archive.md` (`220` entries), and `specs/` (`write-checkpoint-artifacts.md`).
- **Artifacts**: `ai/artifacts/` holds `Simple-AI-Workflow.pptx`, `knowledge-repair-2026-12-04/`, triage reports, `2026-12-10_21-00_six-hour-run-and-smb-analysis.md`, and the 2026-12-15 friend token-use report.
- **Friend token investigation**: his heavy day ran on the pre-v7.22.0 version (27 reviews, no round cap, Minor findings blocked); the fixes since 11 Dec, including the v7.31.0 full-read limit, cover part of it; open decisions are in `next-steps.md`; his repos are cloned in ignored `tmp/`.
- **Always-on**: the 2026-08-31 ADRs chose the two-layer division; the index has no fixed cap; the routing caveat is resolved.
- **Plan review**: a policy or procedure change carries the protocol ADR entry; a missing entry is Major.
- **Young learner design**: distribution policy plus lesson skill, dialect-first, Python-target transpiler, explicit types; decisions in the 2026-11-26 diary.
- **Skills**: 1 workflow package (`kanban-board`), 0 project packages, 0 user packages; team skills only when configured.
- **Codebase map**: refreshed 2026-12-14; the freshness check has two outcomes, warns on a change, and never rewrites; only `codebase refresh` or `examine this codebase` rebuilds it.
- **User preference**: no unnecessary rules, over-engineering, ceremony, or edge-case handling; now a universal rule in the common policy (process and protocol only; code, tests, and security stay outside).
- **End-user lens**: judge every rule, ticket, and example from an end user's need on any project type, not this repository's habits; details in `ai/knowledge/architectural-reflection-protocol-vs-plumbing.md`.
- **Test rule (this repository only)**: tests stay simple and structural; no prose pins, no live-count pins, few shell scripts; `POLICY_FLOOR` is removed; the ADR is `2026-12-14: Tests check structure and behavior...`.
- **Full-read rule (v7.31.0)**: protocol, state, settings, knowledge, review, handoff, and notes files stay full at any size; other files are full under 15,000 bytes and read by relevant parts above; ADR `2026-12-15: Full file reads cover protocol files and work files under 15 KB`.
- **Coordination board (v7.31.1, shipped)**: the handoff policy is a trigger plug-in (`handoff standards`, `claim and execute the handoff`) that alone owns the board; this repository's board is the empty template; the ADR `2026-12-16` records it.
