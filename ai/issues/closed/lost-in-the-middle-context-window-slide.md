Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Add one or two bullets to the compaction slide explaining 50% context-window degradation

Description:

Goal: add one or two short bullets to (or alongside) the existing compaction slide in `docs/simple-ai-workflow-slides.md` highlighting that when the context window is about `50%` full, the AI assistant has too much to process and cross-reference and the sharpness of its intelligence decreases. Frame this as one of the reasons to run context compaction early and reload rules via `post-compaction-recovery`.

No new slide, no analogy, and no new D2 diagram are needed.

Acceptance criteria:

- Existing compaction slide in `docs/simple-ai-workflow-slides.md` carries one or two concise bullets explaining the `~50%` context-window degradation reason for compacting early.
- Passes `markdownlint-cli2` and `tests/test-docs-links.sh` (plus `support-files/audit-slides.sh` when the HTML deck is next rebuilt on request).

Related: `docs/simple-ai-workflow-slides.md`, `docs/slides/diagrams/src/compaction.d2`, `ai/policies/ai-policy-presentation.md`.

---
2026-12-22
Owner dropped the desert analogy and dedicated new slide/diagram. Keep it to one or two bullets on the existing compaction slide stating that around 50% context fill the AI has too much to process and cross-reference, reducing sharpness.

---
2026-12-22
Completed alongside `update-the-slide-deck-with-the-features-delivered-from-v7-12-to-v7-31-1.md` (docs-only, Markdown only; HTML deck not rebuilt per owner choice). Added two crisp bullets under `compaction.svg` on the existing compaction slide. Checks passed: `markdownlint-cli2`, `test-docs-links.sh`, `test-docs-audit.sh`.
