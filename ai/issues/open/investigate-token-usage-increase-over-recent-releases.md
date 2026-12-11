Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Task
Severity: P1
Size: M
Label:
URL:
Blocked by:
Summary: Investigate why AI assistant token usage jumped over the last few releases (no code changes)

Description:

A friend who uses the workflow with a time-bound Claude subscription reports that the assistant has used far more tokens than usual over the last few releases. The subscription was used up within a short time, and he had to wait or switch to another assistant. Find what caused the jump.

Rule for this ticket: investigation only. Change no code, policy, procedure, test, or doc. Write findings to `ai/artifacts/` and propose fixes as separate tickets.

Questions to answer:

1. **Boot cost per release:** how many bytes and estimated tokens does a session read at boot (`AGENTS.md`, common policy, active policies, `load-context.md`, settings, state files, index output) in each tag from `v7.8.0` to `v7.21.2`? Which release changed it most, and by how much?
2. **Per-task cost per release:** which rules added reads or loops during normal work (plan template, mandatory plan review, no-cap blocking review gate, state-file proof-of-read, checkpoint steps, knowledge indexing, protocol index, workflow version check)?
3. **Project-side growth:** do end-user projects grow the load over time (state files, daily checkpoints, knowledge index, `ai/issues/`, design docs index)? Which files grow without a bound?
4. **Repeat reads:** which rules force a full re-read of large files (full-file-read rule, recovery, checkpoint re-affirmation)? How often does a normal session trigger them?
5. **Review loops:** how many peer-review rounds do routine changes take, and what does each round cost?
6. **Assistant differences:** does the Claude assistant behave differently from other assistants for the same protocol (parallel tool calls, sub-agents, caching of the large boot prefix)?

Method (read-only):

- Measure each tag in a throwaway checkout or with `git show <tag>:<path>`; do not switch branches in the working clone.
- Estimate tokens from bytes with one stated ratio, and label every figure as measured or estimated.
- Ask the friend for one session's usage log or a before/after comparison, with the names of his projects removed.
- Cross-check against `ai/knowledge/boot-baseline-token-cost-levers.md` and the closed ticket `ai/issues/closed/reduce-repair-state-and-knowledge-time-and-token-cost.md`.

Acceptance criteria:

- A report in `ai/artifacts/` with a per-release table of boot bytes and estimated tokens (`v7.8.0` to `v7.21.2`), the top causes ranked by size, and the evidence for each.
- Each cause is marked confirmed, likely, or not verified.
- Each proposed fix is listed as a candidate ticket with its estimated saving; no fix is implemented here.
- `git status` shows no change outside `ai/artifacts/` and this ticket.

Related: `ai/knowledge/boot-baseline-token-cost-levers.md`, `ai/issues/closed/reduce-repair-state-and-knowledge-time-and-token-cost.md`, `ai/issues/closed/token-saving-strategies-slide.md`, `ai/issues/open/restore-lean-workflow-and-simplify-docs-rules.md`.
