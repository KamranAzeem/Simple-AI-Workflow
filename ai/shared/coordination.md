<!--
Created-by: GitHub Copilot
Updated-by: GitHub Copilot
Last modified: 2026-05-21T00:00:00+02:00
Intent: Create missing mandatory coordination board file per AGENTS.md protocol.
-->

# Agent Coordination Board

This file is the shared coordination board for all AI assistants working in this repository.
It must be read before claiming a task and cleared after completing it. It is also the
**awareness channel**: agents learn what others are doing by reading this board, not by
reading each other's state files.

## Ownership Model

- **State files are single-writer**: `ai/state/context.md`, `ai/state/progress.md`, and `ai/state/next-steps.md`
  are the canonical project narrative and are written **only** by the project-root orchestrator.
- **Sub-agents and role-based team members do NOT write the three state files.** They report
  their work here (the board), in their handoff file, and in role-scoped Project Knowledge files.
- The orchestrator **reconciles** this board into the state files at each checkpoint (PROCEDURE WRITE-CHECKPOINT).

## Active Tasks

- [Kilo] [2026-11-22T00:44Z] — DONE: grilled `ai/issues/open/shared-team-knowledge-store.md`; plan at `ai/plans/team-knowledge-store.md`; review-76 APPROVED. No branch, no implementation.
- [Kilo] [2026-11-22T19:05Z] — DONE: implemented and released the team knowledge store v7.1.0; review-79 APPROVED; ticket closed with the plan attached.
- [Kilo handoff-executor] [2026-11-26T15:26Z] — DONE: planned the sync-init role presets; plan review-181 APPROVED; the plan is attached to the closed ticket; no implementation, branch, commit, or state write by the receiver.
- [Copilot] [2026-12-14T13:10Z] — DONE: implemented `read-live-files-before-grilling-and-before-the-plan` (v7.25.0); implementation review APPROVED (review-45); the plan is attached to the closed ticket; the earlier STUCK reports ended with the user's choice of "warn, don't rewrite".
- [Copilot] [2026-12-14T14:00Z] — DONE: implemented `add-a-universal-rule-against-over-engineering-and-edge-case-chasing` (v7.26.0) on `feature/universal-rule-against-over-engineering`; plan review APPROVED (review-49), implementation review APPROVED (review-51); the plan is attached to the closed ticket.
- [Copilot] [2026-12-14T17:35Z] — DONE: implemented `narrow-the-review-gate-and-scope-plan-review` (v7.27.0); plan APPROVED (review-55), implementation review APPROVED (review-56); the plan is attached to the closed ticket.
- [Copilot] [2026-12-14T18:20Z] — DONE: implemented `docs-only-changes-skip-plan-and-implementation-review` (v7.28.0); plan APPROVED (review-59, then review-60 after the count restart), implementation review APPROVED (review-61); the plan is attached to the closed ticket.
- [Copilot] [2026-12-14T19:20Z] — DONE: implemented `drop-the-baseline-chore-commit-and-carry-dirty-ai-paths` (v7.29.0); plan APPROVED (review-62, review-63), implementation review APPROVED (review-64); the plan is attached to the closed ticket.
- [Copilot] [2026-12-14T20:05Z] — DONE: implemented `review-all-tests-for-fixed-phrases-and-keep-them-structural` on `feature/test-cleanup-structural-checks` (no release); implementation review APPROVED (review-65, review-66); the plan is attached to the closed ticket.
- [Copilot] [2026-12-14T22:20Z] — DONE: implemented `retire-the-powershell-checkpoint-checker` on `feature/retire-powershell-checkpoint-checker` (no release); plan APPROVED (review-69 after 67 and 68), implementation review APPROVED (review-70); the plan is attached to the closed ticket.
- [Copilot] [2026-12-14T22:20Z] — DONE: implemented `cross-platform-helper-scripts-macos-and-powershell-parity` on `feature/cross-platform-helper-scripts-rule` (no release); plan APPROVED (review-73 after 71 and 72), implementation review APPROVED (review-75 after 74); the plan is attached to the closed ticket.
- [Copilot] [2026-12-14T23:00Z] — DONE: implemented `build-slides-html-only-on-user-request` on `feature/rebuild-slide-html-only-on-request` (no release); plan APPROVED (review-77 after 76), implementation review APPROVED (review-78); the plan is attached to the closed ticket.
- [Copilot] [2026-12-15T23:00Z] — DONE (merge pending): built `restrict-full-file-reads-to-files-under-15-kb-and-read-only-relevant-areas-of-larger-files` (v7.31.0) on `feature/limit-full-reads-to-protocol-files-and-small-files`; plan APPROVED (reviews 83 to 85), implementation review APPROVED (review-86); the plan is attached to the closed ticket; merge, tag, and release wait for the release-draft approval.

## Protocol

- **Claim**: Before starting a task, add an entry: `[AGENT-NAME] [TIMESTAMP] — <task description>`
- **Clear**: After completing a task (or on handoff), update your entry to a completion record
  here (`[AGENT-NAME] [TIMESTAMP] — DONE: <result / where outputs live>`) and write any durable
  findings to role-scoped Project Knowledge. **Do NOT write the three state files** — the
  orchestrator folds your completion record into them at the next checkpoint.
- **Atomic Update**: Always read this file immediately before writing to it to reduce conflicts.
  This is cooperative coordination, not a lock — keep entries small and append/own-row to
  minimise the race window. For real parallelism, use one status file per agent/task instead of
  a shared board.
