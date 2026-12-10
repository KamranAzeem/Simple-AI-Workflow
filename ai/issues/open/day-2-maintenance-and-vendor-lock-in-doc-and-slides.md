Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Add Day-2 maintenance, architectural blindness, and vendor lock-in slides and doc staged in ai/artifacts for manual review

Description:

Goal: create a dedicated slide or set of slides and a dedicated plain-English document addressing developers who believe software is good enough once a Day-1 demo seems to satisfy initial customer requirements while ignoring Day-2 maintenance, architectural invariants, silent regressions, and single-vendor lock-in.

Source material (captured from `ai/notes/notes.md`):

- **Short pitch:** Day-1 frameworks/training data make demos fast, while Day-2 maintenance and single-vendor chat memory trap architectural intent and block model switches during rate limits or outages.
- **Concrete Day-2 scenario:** adding partial invoice payments with webhook-on-full-balance without reading ADRs/invariants silently breaks a nightly accounting sync that expects binary `PAID`/`UNPAID`; structured workflow catches it in Analyze -> Plan -> Pause before edits.
- **Single-vendor lock-in:** 5-hour rolling windows, weekly caps, or provider outages strand an urgent task because state lives inside one assistant's session instead of repository files (`AGENTS.md`, `ai/state/*.md`, `design-docs/`).
- **Detailed document (`docs/why-structured-ai-workflow.md` + `README.md` link):** Executive Summary; 4 Day-1 reasons (implicit scaffolding, happy-path training data, small initial blast radius, demo quality bars); 5 Day-2 failure modes (lost architectural intent, silent regressions, context rot, multi-session friction, model-capability fragility); swappable-engine principle; when to use ad-hoc vs structured workflow.

Required staged workflow (human constraint):

- Generate both the dedicated document draft and the slide(s) (plus any D2 diagram source and rendered preview) first inside `ai/artifacts/` so the human user can manually review and improve them before anything enters the main documentation or slide deck.
- Keep this ticket in `ai/issues/in-progress/` while iterating on the `ai/artifacts/` drafts until the user explicitly confirms satisfaction with both the slide(s) and the document.
- Only after explicit human approval of both `ai/artifacts/` deliverables, integrate them into the main documentation (`docs/`), `docs/simple-ai-workflow-slides.md` (rebuilding HTML and passing `audit-slides.sh`), and `README.md`, then close this ticket to `ai/issues/closed/` on `master`.
- Write in plain, human-readable English with no broken links (`ai-policy-presentation.md`, `ai-policy-common.md` `## Markdown Output` and `## Humanized Output`, `ai/knowledge/slide-deck-visual-system.md`).

Acceptance criteria (to refine during planning):

- Dedicated document draft and slide(s) draft (using `2.4rem` scale, `<= 300`-char D2 diagrams, no speaker notes) exist in `ai/artifacts/` for manual review.
- Drafts cover the Day-1 illusion, Day-2 maintenance and silent regressions (such as partial-payment status assumptions), operability/auditability gaps, and single-vendor rate-limit/outage lock-in vs repository-native portable state.
- Ticket remains in `ai/issues/in-progress/` during manual review and moves to `ai/issues/closed/` only after explicit user sign-off integrates the approved document and slide(s) into `docs/`, `docs/simple-ai-workflow-slides.md`, and `README.md`.
- `audit-slides.sh`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass after integration.

Related: `ai/notes/notes.md`, `docs/simple-ai-workflow-slides.md`, `ai/policies/ai-policy-presentation.md`, `ai/knowledge/slide-deck-visual-system.md`, `README.md`.
