Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: L)
Label:
URL:
Summary: Reduce the time and token cost of repair state files and repair knowledge files

Description:

## Problem

End users report that running `repair knowledge files` and `repair state files`, especially `repair knowledge files`, burns roughly two days of subscription quota and takes over an hour on stronger models. Current doc notes (`README.md`, `docs/setup.md`, `docs/workflow-guide.md`) only advise running repairs outside focus time on a lower-cost model; the underlying procedure cost has not been addressed.

## Observed Cost Drivers

- **Full-corpus mandatory pass in `repair knowledge files`**: `STEP-INDEX-KNOWLEDGE-CORPUS` reads every file in full across the selected store (`project`, `user`, or `both`), `STEP-AUDIT-KNOWLEDGE` checks every file, `STEP-BUILD-KNOWLEDGE-MANIFEST` builds an atomic item-by-item manifest row in memory for every old item across all files, `STEP-WRITE-KNOWLEDGE-CANDIDATE` rewrites candidates, `STEP-VERIFY-KNOWLEDGE-CANDIDATE` re-verifies every item, and `STEP-REVIEW-KNOWLEDGE-REPAIR` runs an independent peer review over both old and new files.
- **No cheap pre-filter or incremental scope**: healthy, compliant files (valid canonical header, under 15,000 bytes, above 3,000 bytes, no tables, no bookkeeping/pointers) still go through the full read, manifest, and review loop when a store is repaired.
- **Per-item condensation and identifier diff in `repair state files`**: when state files exceed 30,720 bytes or 300-character item lines, each line is condensed via diary append, 3-line stub generation, and full identifier diff, plus full header/order/mirror checks.

## Candidate Approaches to Evaluate During Planning

- **Cheap deterministic pre-scan**: skip already-healthy files (valid header, within size bounds, no tables, no forbidden bookkeeping/pointers) unless targeted explicitly or flagged for merge/split.
- **Targeted / scoped repair options**: allow repairing a single file or only files flagged by checkpoint housekeeping (`header`, `table`, `>15 KB`, `<3 KB`, `>50 files`) instead of forcing a full-store pass every time.
- **Mechanical script or lighter manifest/review boundary**: offload deterministic checks (headers, byte counts, table lines, segment counts, pointer scans, identifier diffs) to a read-only helper script or compact delta manifest so the LLM only handles semantic merges/trims, and avoid re-reviewing untouched/mechanically identical files.

## Acceptance criteria

- Documented design decision (`design-docs/protocol-decisions.md`) and updated repair policies/procedures (`ai-policy-knowledge.md`, `ai/procedures/repair-knowledge-files.md`, `ai/procedures/repair-state-files.md`) that substantially reduce per-run token and wall-time cost while preserving the conservation contract (no silent data loss, backups, and review gate on semantic rewrites).
- Supporting helpers/tests (if any) and `tests/run-all.sh`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, and `markdownlint-cli2` pass.

---
2026-12-08: Grilling Rounds 1 and 2 settled all choices: cheap metadata/grep pre-scan inside `repair knowledge files` (no mandatory new runtime script); default scope `all` pre-scans the whole selected store, skips compliant files in place with zero delta files (`Skipped compliant: <N>` in single-run `manifest.md`), supports `<file-or-topic>` and `deep`; retire `dry run` and `STEP-DRY-RUN-KNOWLEDGE-REPAIR`; batch-move `>14`-day completed `progress.md` entries in `repair state files` and `write-checkpoint.md` without per-item stubs; ship as `v7.19.0` (`MINOR`). Plan drafted at `ai/plans/reduce-repair-state-and-knowledge-time-and-token-cost.md`.
