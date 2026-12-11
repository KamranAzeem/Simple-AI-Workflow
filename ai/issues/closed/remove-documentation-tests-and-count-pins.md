Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: P2
Size: M
Label:
URL:
Blocked by:
Summary: Remove documentation test ceremony (wording, count, banner, and README-shape pins)

Description:

Documentation work was slowed by tests that pinned prose instead of protecting behavior. Adding one doc, one trigger, or one release banner broke unrelated tests. No end-user project consumes these tests.

Decisions:

- Keep only local markdown link resolution (`README.md`, `docs/`), `ADR-INDEX` sync, and the slide tooling fixtures.
- Remove retired-doc lists, release-banner and announcement pins, word bans, live protocol counts, README size cap, and doc-table parsing.
- Remove volatile counts from `README.md` and the slide deck.
- A docs-only change runs `markdownlint-cli2` and `tests/test-docs-links.sh` instead of the full suite.
- Leave `docs/ai-customization.md`, `docs/user-settings.md`, `docs/examples/`, the sync scripts, and their fixtures untouched.

Acceptance criteria:

- `tests/test-readme-shape.sh` is removed; `tests/test-docs-links.sh` is added and passes.
- `tests/test-docs-audit.sh` keeps only slide tooling fixtures and passes.
- Edited tests pass `bash -n` and `shellcheck -S warning`; `bash tests/run-all.sh` passes.
- `README.md` and the slide deck carry no volatile counts; `audit-slides.sh` reports `0` defects.

Workflow ceremony (plans, reviews, baseline commits) is tracked in `ai/issues/open/restore-lean-workflow-and-simplify-docs-rules.md`.
