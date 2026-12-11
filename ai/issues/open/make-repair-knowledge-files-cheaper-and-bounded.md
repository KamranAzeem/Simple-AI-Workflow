Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Make `repair knowledge files` cheaper and bounded

Description:

Problem: a friend's project had 58 knowledge files of 15 KB to 30 KB each, some with garbage in them. The checkpoint recommends a repair at 50 files, and the `all` default scope audits the whole store. Every file over 15,000 bytes is a repair candidate, so the procedure reads, copies, rewrites, verifies, and reviews all of them.

Estimate (not measured): reading 58 files at 15 KB to 30 KB once is 0.9 MB to 1.7 MB, about 220,000 to 435,000 tokens at 4 bytes per token. Backups, candidates, verification, and each review round read the same content again. The review step re-reviews until `APPROVED`, with no cap, and since v7.16.0 each review also does repo-wide caller, CI/CD, and testing checks that do not apply to knowledge files.

Goal: a repair that finishes within a predictable, small token budget.

Decisions to settle while grilling:

- Batch by size: repair a fixed number of files per run (for example 5 or 10) and report what is left.
- Warn with an estimated cost and ask before a run over a set number of candidates or bytes.
- Review only the candidates and the manifest, with no repo-wide search, and cap the review loop (see `ai/issues/open/cap-review-and-fix-loops-in-shipped-procedures.md`).
- Trim garbage before the full read where a cheap pre-scan finds it (`head`, `wc -c`, `grep`).
- Default scope: keep `all` only below the 50-file threshold; above it, start with the largest files.
- Recommend a lower-cost model for the run (the docs already advise running it outside focus time).

Acceptance criteria:

- A repair over 58 files of 15 KB to 30 KB reports an estimated cost and runs in bounded batches.
- The review step names a round cap and a limited review scope.
- The fixtures `tests/test-knowledge-repair-fixture.sh` and `tests/run-all.sh` pass; `validate-protocol.sh` passes.

Evidence: `ai/artifacts/2026-12-11_19-15_token-usage-increase-investigation-v7-8-0-to-v7-21-2.md` (local report).

Related: `ai/issues/closed/reduce-repair-state-and-knowledge-time-and-token-cost.md`, `ai/knowledge/boot-baseline-token-cost-levers.md`, `ai/issues/open/investigate-token-usage-increase-over-recent-releases.md`.
