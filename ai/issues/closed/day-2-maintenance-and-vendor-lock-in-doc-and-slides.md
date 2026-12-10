Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Add Day-2 maintenance, architectural blindness, and vendor lock-in doc linked from README.md

Description:

Goal: create a dedicated, plain-English document at `docs/why-structured-ai-workflow.md` linked from `README.md` addressing developers who assume software is good enough once a Day-1 demo satisfies initial requirements while overlooking Day-2 maintenance, architectural invariants, silent regressions, and single-vendor lock-in.

Source material and settled grilling decisions (2026-12-10 / 2026-12-11):

- **Doc-only scope:** drop slides and drop `ai/artifacts/` staging; write directly into `docs/why-structured-ai-workflow.md` and `README.md` on the implementation branch and share the draft for user sign-off before committing.
- **Self-standing doc:** keep `docs/why-structured-ai-workflow.md` independent of `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md` (which may be retired later).
- **Document outline:**
  - `Executive Summary`: fast Day-1 demos hide Day-2 maintenance cost and operational lock-in.
  - `Quick Comparison: Day-1 vs. Day-2 Reality` table: include the 5 screenshot rows (`Requirement capture`, `Architecture decisions`, `Session continuity`, `Guardrails before edits`, `Day-2 onboarding`) using exact repository paths (`ai/knowledge/`, `ai/state/`, `design-docs/`), plus `Quality and regression safety` and `Model / vendor portability`.
  - `Why Day-1 Demos Feel Effortless`: implicit scaffolding, happy-path training data, small initial blast radius, demo quality bars.
  - `What Breaks on Day 2`: 5 failure modes (lost architectural intent, silent regressions, context rot, multi-session friction, model-capability fragility) illustrated with adding partial invoice payments (`webhook-on-full-balance`) without reading ADRs/invariants silently breaking a nightly accounting sync that expects binary `PAID`/`UNPAID`, caught by `Analyze -> Plan -> Pause`.
  - `Escaping Single-Vendor and Rate-Limit Lock-In`: 5-hour rolling caps, weekly limits, provider outages, and the swappable-engine principle (`AGENTS.md`, `ai/state/*.md`, `design-docs/`).
  - `When Ad-Hoc Is Enough vs. When Structure Pays Off`: throwaway scripts/spikes vs multi-session production codebases.
- **`README.md` links:** add a catalog bullet under `## Docs and slides` and a one-line pointer at the end of `## The pain`.

Acceptance criteria:

- `docs/why-structured-ai-workflow.md` created with all six agreed sections, the seven-row `Quick Comparison: Day-1 vs. Day-2 Reality` table using exact repo paths, zero em dashes or banned words, and zero links to `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`.
- `README.md` links `docs/why-structured-ai-workflow.md` in `## The pain` and `## Docs and slides` while staying within the 250-line cap (`tests/test-readme-shape.sh`).
- `docs/simple-ai-workflow-slides.md` (`19 user-facing docs`) and rebuilt `docs/slides/simple-ai-workflow-slides.html` stay synchronized with the `docs/*.md` count, and `tests/test-docs-audit.sh` verifies existence of `docs/why-structured-ai-workflow.md`.
- `markdownlint-cli2`, `shellcheck tests/test-docs-audit.sh`, `support-files/audit-slides.sh`, `support-files/validate-protocol.sh`, and `tests/run-all.sh` pass cleanly.

Related: `README.md`, `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`.

---
2026-12-11
Grilling settled (2 rounds): dropped slides and `ai/artifacts/` staging; agreed standalone `docs/why-structured-ai-workflow.md` (6 sections, 7-row comparison table from screenshot + quality/portability rows with exact repo paths, zero dependency on `simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`) and `README.md` links under `## The pain` and `## Docs and slides`. Implemented directly under Level 1 user direction without further plan review rounds: created `docs/why-structured-ai-workflow.md`, updated `README.md` (`178` lines), bumped `docs/simple-ai-workflow-slides.md` to `19 user-facing docs` and rebuilt `docs/slides/simple-ai-workflow-slides.html`, updated `tests/test-docs-audit.sh` (fixed `SC2013` loops, added `WHY_DOC` existence, `absent_ci`, and comparison-doc independence checks), verified `markdownlint-cli2` `0`, `shellcheck` `0`, `test-readme-shape.sh`, `test-docs-audit.sh`, `audit-slides.sh` (`94/0`), and `validate-protocol.sh` (`8/8`); unused plan file removed and ticket closed on `master` per user direction.
