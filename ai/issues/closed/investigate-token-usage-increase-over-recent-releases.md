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

Related: `ai/knowledge/boot-baseline-token-cost-levers.md`, `ai/issues/closed/reduce-repair-state-and-knowledge-time-and-token-cost.md`, `ai/issues/closed/token-saving-strategies-slide.md`, `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14).

---
2026-12-11
Findings (details in the local report `ai/artifacts/2026-12-11_19-15_token-usage-increase-investigation-v7-8-0-to-v7-21-2.md`):

- The fixed boot payload grew only about 3% from v7.8.0 to v7.21.2 (measured); `AGENTS.md`, the common policy, `load-context.md`, and `implement-plan.md` are essentially unchanged.
- Best-supported causes: unbounded review loops (no round cap in any shipped procedure), heavier reviews since v7.16.0, `repair knowledge files`, and a large latest diary read at boot.
- Friend's data: 58 knowledge files of 15 KB to 30 KB each, some with garbage. A repair reads about 0.9 MB to 1.7 MB once (estimated 220,000 to 435,000 tokens), before backups, candidates, and review rounds. The checkpoint recommends a repair at 50 files.
- Still not verified: his state-file and diary sizes, number of repairs and review rounds, assistant and model, and usage figures.
- Follow-up tickets filed: `cap-review-and-fix-loops-in-shipped-procedures.md`, `make-repair-knowledge-files-cheaper-and-bounded.md`, `bound-latest-diary-read-at-boot-and-cap-diary-growth.md`, `move-knowledge-repair-detail-out-of-boot-loaded-policy.md`, `add-read-only-boot-and-state-size-report.md`. Review scope and plan-review proportion stay in `restore-lean-workflow-and-simplify-docs-rules.md`.

---
2026-12-14
Closed by the user's decision. The investigation is done and its report is in `ai/artifacts/`. The friend's usage numbers never came and will not, and they would only confirm causes already addressed. The follow-up tickets for the loop cap, the cheaper repair, the bounded diary read, and the knowledge policy split are closed and shipped (v7.22.0 to v7.24.0), and the review gate change shipped in v7.27.0. `add-read-only-boot-and-state-size-report.md` stays open as its own ticket.
