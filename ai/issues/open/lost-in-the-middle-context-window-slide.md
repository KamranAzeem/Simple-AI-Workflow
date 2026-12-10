Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Add a dedicated "lost in the middle" slide explaining 50% context-window degradation and early compaction

Description:

Goal: add a dedicated slide (with a D2 diagram) to `docs/simple-ai-workflow-slides.md` highlighting the "lost in the middle" degradation that hits AI assistants as context fills toward ~50% of the context window, and why compacting early plus reloading rules resets work into a lean (~5%) context window.

User's proposed analogy (captured from `ai/notes/notes.md`):

- A traveler sets out from City A toward City B across a desert.
- At departure (0%) and early travel (~25% context used), City A is still visible behind them and supplies/provisions are plentiful.
- Near the middle of the desert (~50% context used), neither City A nor City B is visible, orientation is lost, provisions dwindle, and tiredness/thirst triggers hallucinations and mirages that lead them further off course.
- Argument: instead of pushing through the middle of the desert, compact the conversation as context approaches ~50%, reload rules via `post-compaction-recovery`, and continue from a fresh ~5% context window.

Planning prompt to address during grilling/planning:

- Review and improve the desert/City A -> City B analogy (or propose an even clearer visual metaphor alongside it) for a `2.4rem` slide and a `<= 300`-character D2 diagram (`ai/knowledge/slide-deck-visual-system.md`), placed cleanly near `compaction.svg` (`Context window at the start, before compaction, after compaction, and after recovery`).

Acceptance criteria (to refine during planning):

- New slide and D2 diagram source (`docs/slides/diagrams/src/`) + `manifest.tsv` entry added to `docs/simple-ai-workflow-slides.md` and rebuilt into `docs/slides/simple-ai-workflow-slides.html`.
- Passes `support-files/audit-slides.sh` (`>= 36.48` canvas px label floor, `0` overflow, `0` overlap), visual PNG inspection at `1920x1080`, `markdownlint-cli2`, `tests/test-docs-audit.sh`, and `tests/run-all.sh`.

Related: `docs/simple-ai-workflow-slides.md`, `docs/slides/diagrams/src/compaction.d2`, `ai/knowledge/slide-deck-visual-system.md`, `ai/policies/ai-policy-presentation.md`.
