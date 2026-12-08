Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: Add dedicated feature sections and slides for PR triage and open-issue triage

Description:

## Problem

PR triage (`v7.14.0`, `"triage prs"`) and open-issue triage (`v7.15.0`, `"triage issues"`) were added to `README.md`, `docs/workflow-guide.md`, and `docs/simple-ai-workflow-slides.md` only as brief command mentions and short subsections. Because these are major workflow features, they need dedicated feature descriptions in documentation and dedicated slides in the deck.

## Scope

Work on a docs-only branch (`docs/triage-features-docs-and-slides`, no release tag per `release-practices.md`):

- **`README.md`**: add a dedicated `### Triage` (or expanded feature bullets under `## What you get`) describing PR triage (`"triage prs"`) and open-issue triage (`"triage issues"`), read-only `gh`/`glab`/`az` CLI use, security-first and dependency-ordered ranking, stale/superseded/obsolete/invalid flags, and `ai/artifacts/` bulleted reports while staying under the 250-line cap.
- **`docs/workflow-guide.md`**: add a dedicated numbered section (`## 26. PR and Open-Issue Triage`) covering both features in plain English (triggers, local vs upstream scope, `in-progress/` context rule, configured host CLIs, targeted codebase checks, 4-tier ranking, staleness/size thresholds, 30-item cap, and `ai/artifacts/` output), and link Sections 12 and 16 to it.
- **`docs/simple-ai-workflow-slides.md` and `docs/slides/simple-ai-workflow-slides.html`**: add dedicated slides in `Part 1: The Pain` (backlog chaos, hidden dependencies, buried security PRs), `Part 2: The Solution` (PR triage and open-issue triage with configured CLIs), and `Part 3: How to Use This Workflow` (a dedicated triage walkthrough slide), rebuild HTML via `support-files/build-slides-html.sh`, and verify `support-files/audit-slides.sh` (`0` overflow).
- Run peer review (`APPROVED`), `markdownlint-cli2`, `support-files/validate-protocol.sh`, `tests/run-all.sh`, checkpoint, and squash-merge to `master`.

## Acceptance criteria

- `README.md` (`<= 250` lines), `docs/workflow-guide.md` (`## 26. PR and Open-Issue Triage`), and `docs/simple-ai-workflow-slides.md` (Pain, Solution, and Part 3 slides) describe both PR triage and open-issue triage clearly in plain English with zero broken links.
- `support-files/build-slides-html.sh`, `support-files/audit-slides.sh` (`0` overflow), `markdownlint-cli2`, `support-files/validate-protocol.sh` (`8/8`), and `tests/run-all.sh` (`38/38`) pass.

---
2026-12-08
Plan drafted at `ai/plans/triage-features-docs-and-slides.md`.
