Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Add side-by-side screwdriver/pliers vs expanded multitool slide opposing cut-down workflow

Description:

Goal: add a slide to `docs/simple-ai-workflow-slides.md` comparing two toolsets side by side as images to answer arguments for a slim/cut-down workflow with only one or two features.

User requirements (captured from `ai/notes/notes.md`):

- Left side image: a simple screwdriver and pliers.
- Right side image: an expanded multitool (such as a Leatherman Wave or Gerber Centerdrive) with all tools visible/expanded.
- Core argument: when you suddenly need a small knife or saw, why go searching for it outside when it can already be at hand inside your toolset — why insist on carrying only two tools?
- Placement: decide the best placement in the deck with the user during planning/grilling.

Planning notes to address during planning:

- Source or generate clear, license-safe images (or local assets under `docs/slides/assets/`) suitable for `2.4rem` / `1920x1080` slide rendering alongside `ai/knowledge/boot-baseline-token-cost-levers.md` (which already documents the decision to keep one complete workflow rather than a cut-down slim edition).

Acceptance criteria (to refine during planning):

- New comparison slide added at the user-approved location in `docs/simple-ai-workflow-slides.md` and rebuilt into `docs/slides/simple-ai-workflow-slides.html`.
- Passes `support-files/audit-slides.sh`, visual PNG inspection at `1920x1080`, `markdownlint-cli2`, `tests/test-docs-audit.sh`, and `tests/run-all.sh`.

Related: `docs/simple-ai-workflow-slides.md`, `ai/knowledge/boot-baseline-token-cost-levers.md`, `ai/knowledge/slide-deck-visual-system.md`, `ai/policies/ai-policy-presentation.md`.

---
2026-12-10
Grilling settled: place immediately after `Route the context, do not load it all` in `docs/simple-ai-workflow-slides.md`, use `.two-image-slide` with heading `Carrying a multitool is much better than carrying just two loose tools` and bottom line `Extra rules stay folded until needed: why search for a knife or a saw when your toolset already carries them?`, and store local Wikimedia Commons CC0 assets at `docs/slides/assets/screwdriver-and-pliers.jpg` and `docs/slides/assets/expanded-multitool.jpg` (user plans to swap in personal tool photos later). Plan dropped after review; grilling decisions retained.

---
2026-12-22
Won't fix: closed on owner direction (not wanted in the slide deck).
