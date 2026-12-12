Reported: 2026-12-12
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Run build-slides-html.sh only when the user asks for it

Description:

User note (2026-12-12): `support-files/build-slides-html.sh` must run only on request, not automatically after every issue closure.

What forces it today:

- `ai/policies/ai-policy-presentation.md:57`: "Rebuild the deck after a content or diagram change."
- `tests/test-docs-audit.sh:128`: rebuilds the HTML into a temp file and fails when it differs from `docs/slides/simple-ai-workflow-slides.html`, so any deck edit without a rebuild breaks `tests/run-all.sh`.
- `ai/knowledge/slide-deck-visual-system.md:43` describes that sync check.

Proposed change:

- Change the policy rule to rebuild the HTML deck only when the user asks.
- Remove the HTML sync check from `tests/test-docs-audit.sh`; keep the audit judge and collector fixtures.
- Update the knowledge line and `ai-policy-meta.md` / `release-practices.md` if they imply a rebuild.

Acceptance criteria:

- A deck `.md` edit without a rebuild passes `tests/run-all.sh`.
- No policy or procedure tells the AI to run `build-slides-html.sh` without a user request.
