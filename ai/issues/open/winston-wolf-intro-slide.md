Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Add Winston Wolf (Pulp Fiction) two-image slide right after introduction

Description:

Goal: add a slide at the beginning of `docs/simple-ai-workflow-slides.md` immediately after the `About me` introduction slide featuring two Pulp Fiction images side by side and a YouTube link at the bottom.

User requirements (captured from `ai/notes/notes.md`):

- Left image: "I am Winston Wolf. I solve problems." (`https://media0.giphy.com/media/v1.Y2lkPTc5MGI3NjExN3J5ZzJ3MTJ2bzV4aWJiM3lnb2o4djgycG02eG13YWQ1NDhkZmpycCZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3otPoCmoVM8gvKbAEo/giphy.gif`)
- Right image: "Do as I say, when I say it." (`https://media1.giphy.com/media/v1.Y2lkPTc5MGI3NjExaGNvdmxxN25qMTlzbGxlcWdtbWZkcTFseTMzODBpangzNHJjYTcwbSZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/xUA7bebzsiDP5Jmati/giphy.gif`)
- No heading, no title, and no body text on the slide — only the two images and the bottom YouTube video link (`https://youtu.be/ZN12-hJI7ws?si=Uu4nMLCXy_3iG9yM`).

Planning notes to address during grilling/planning:

- Confirm whether external GIF URLs or cached local assets under `docs/slides/assets/` (plus copyright/licensing check) are preferred, and verify how `support-files/audit-slides.sh` and `tests/test-docs-audit.sh` handle a headingless two-image slide.

Acceptance criteria (to refine during planning):

- Slide added immediately after `About me` in `docs/simple-ai-workflow-slides.md` and rebuilt into `docs/slides/simple-ai-workflow-slides.html` with no heading/title/body text, two side-by-side images, and the bottom YouTube link.
- Passes `support-files/audit-slides.sh`, visual PNG inspection at `1920x1080`, `markdownlint-cli2`, `tests/test-docs-audit.sh`, and `tests/run-all.sh`.

Related: `docs/simple-ai-workflow-slides.md`, `docs/slides/assets/kamran-azeem.jpg`, `ai/knowledge/slide-deck-visual-system.md`, `ai/policies/ai-policy-presentation.md`.
