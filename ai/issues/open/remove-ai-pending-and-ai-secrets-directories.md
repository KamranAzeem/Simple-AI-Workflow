Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Remove ai/pending and ai/secrets from the workflow directory structure and enforce strict ignore-only handling if ai/secrets exists

Description:

Goal: remove `ai/pending/` and `ai/secrets/` from the workflow's mandatory `ai/` directory structure so neither directory is checked or created during bootstrap or `load context`, while keeping a strict safeguard if a user already has or creates `ai/secrets/`.

Requested behavior:

- Remove `ai/pending/` and `ai/secrets/` from directory creation, structural audits, configuration anchors, and exclusions across `AGENTS.md`, `ai/procedures/load-context.md`, `support-files/validate-protocol.sh`, `ai/policies/ai-policy-common.md`, `docs/`, `docs/slides/diagrams/`, `README.md`, `.gitignore`, `.markdownlint-cli2.jsonc`, and `tests/`.
- Embed an explicit rule in `ai/policies/ai-policy-common.md`: if `ai/secrets/` exists, reading, scanning, indexing, listing, writing, or performing any file or directory operation inside `ai/secrets/` is strictly prohibited.
- Update `load context` (`STEP-PROOF-OF-LOAD` / discovery):
  - If `ai/secrets/` does not exist, say nothing about it (never announce that `ai/secrets/` is missing or absent).
  - If `ai/secrets/` exists, report in the proof of load that `ai/secrets/` was found and will be completely ignored because the AI is prohibited from looking into it.
- Evaluate `support-files/backup-ai.sh` and `support-files/backup-ai.ps1` (`--exclude-secrets`) and related tests/docs to align with the new structure.

Acceptance criteria (to refine during grilling/planning):

- `ai/pending/` and `ai/secrets/` are removed from mandatory directory lists, `mkdir -p` lists, structural checks, and docs/slides/diagrams.
- `ai-policy-common.md` forbids any read, scan, index, write, or other file/directory operation inside `ai/secrets/` when it exists.
- `load-context.md` silently skips `ai/secrets/` when absent and notes ignore-only handling in proof of load when present.
- `validate-protocol.sh`, `validate-policy-authoring.sh`, `audit-slides.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass, with ADR entry in `design-docs/protocol-decisions.md`.

Related: `AGENTS.md`, `ai/policies/ai-policy-common.md`, `ai/procedures/load-context.md`, `support-files/validate-protocol.sh`, `support-files/backup-ai.sh`, `support-files/backup-ai.ps1`, `docs/simple-ai-workflow-slides.md`, `docs/slides/diagrams/src/project-brain.d2`.
