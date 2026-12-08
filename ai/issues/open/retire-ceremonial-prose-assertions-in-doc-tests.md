Reported: 2026-12-06
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Summary: Remove ceremonial heading and prose assertions from documentation tests

Description:

## Problem

Several test scripts in `tests/` assert exact headings, wording, and prose phrases inside user-facing documentation (`docs/*.md` and `README.md`). Documentation headings and phrasing evolve frequently, so those assertions create maintenance ceremony without testing real functionality.

## Scope

- Audit and remove exact heading and prose-wording assertions across documentation tests while preserving mechanical checks (syntax, parsing, local link verification, ADR index sync, HTML deck rebuild sync, diagram manifest and `32px` checks, derived repository counts, secrets/GUID bans, and Bicep builds):
  - `tests/test-docs-audit.sh`: remove exact phrase/heading assertions against `docs/workflow-guide.md`, `docs/setup.md`, `docs/ai-provider-selection-guide.md`, `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`, `docs/simple-ai-workflow-slides.md` (catalog wording), and `docs/announcements/*`; keep retired-file checks, kept-file existence, ADR index sync, HTML rebuild sync, manifest/asset checks, and derived counts.
  - `tests/test-skills-index.sh`, `tests/test-team-knowledge.sh`, `tests/test-customization-presets.sh`: remove doc-wording pins on `docs/workflow-guide.md`, `docs/ai-customization-guide.md`, `docs/simple-ai-workflow-slides.md`, and `README.md` while keeping all protocol, script, preset-file, and fixture checks.
  - `tests/test-azure-exercises.sh`: remove brittle heading/prose pins on lab markdown files while keeping file existence, local link verification, money/currency/GUID/secret/PEM checks, and Bicep syntax/build checks.
  - Update `docs/protocol-validation-system.md` to reflect the slimmed mechanical checks.

## Acceptance criteria

- Documentation tests check only mechanical invariants (file presence, link resolution, syntax/parsing, ADR index sync, HTML/diagram build integrity, derived counts, and secret/identifier bans) with no exact doc-prose or doc-heading pins.
- Rewording headings or prose in `docs/*.md` or `README.md` without breaking links, builds, or counts keeps `bash tests/run-all.sh` passing.
- `shellcheck -S warning`, `markdownlint-cli2`, `support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-08
Plan: `ai/plans/retire-ceremonial-prose-assertions-in-doc-tests.md` (`APPROVED`, `review-31`).
