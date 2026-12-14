Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Give docs-only changes a light path with no plan file and no review loops

Description:

Problem: a plain edit of `README.md` or a file in `docs/` goes through the same plan template, plan review loops, implementation review, baseline commit, and checkpoint cycle as production code.

Parent: `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14).

Decisions (settled in grilling):

- Docs-only keeps its existing meaning: prose under `README.md` and `docs/`, excluding `docs/ai-customization.md`, `docs/user-settings.md`, and `docs/examples/`. It already skips the full test suite and the release (`ai-policy-meta.md`, `release-practices.md`).
- It skips the Plan Template, behavioral acceptance criteria, the plan review loop, and the implementation peer review.
- It keeps the ticket, a feature branch, `markdownlint-cli2`, `tests/test-docs-links.sh`, and the checkpoint. A slide change also runs `tests/test-docs-audit.sh`.
- Render only the changed slides when previewing a slide edit, not the whole deck.
- A mixed change: any file outside the docs-only set makes the whole change a normal change. No splitting one change into two paths.

Acceptance criteria:

- The issue-management and implement-plan rules state the docs-only path and its kept steps.
- The docs-only definition is stated once and reused by the meta policy and the release rule, with no second definition.
- Any new check tests structure, not prose.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

Related: `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-meta.md`, `ai/procedures/implement-plan.md`, `ai/knowledge/release-practices.md`, `ai/knowledge/slide-deck-visual-system.md`, `ai/issues/open/build-slides-html-only-on-user-request.md`.
