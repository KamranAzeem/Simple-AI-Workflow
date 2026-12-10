Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Feature
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Require Linux/macOS Bash compatibility and PowerShell 7 parity for all end-user AI helper scripts

Description:

Goal: embed a permanent workflow design requirement that every helper script intended for an AI assistant to run on an end-user's computer must be compatible with Linux and macOS (Bash) and have an equivalent PowerShell 7 script for Windows.

Motivation: helper scripts that rely on Linux/GNU-only flags (for example GNU `sort -z`, `date -d`, or `stat -c`) break on macOS, and Bash-only helpers leave Windows users without a native PowerShell 7 path. Making cross-platform parity part of the workflow design and authoring rules prevents future helpers from shipping without it.

Requested scope (to refine during grilling/planning):

- Codify the rule in the protocol/authoring design (`ai/policies/ai-policy-meta.md`, `ai/policies/ai-policy-common.md`, `design-docs/protocol-decisions.md`, and developer workflow docs):
  - Any helper script an AI assistant runs on an end-user machine must have a macOS-compatible Bash implementation (no unguarded GNU-only extensions) and a matching PowerShell 7 (`.ps1`) implementation.
  - Clearly distinguish end-user helper scripts (`support-files/` scripts invoked by procedures/AI on user projects) from dev-only test/build tooling under `tests/` and maintainer-only scripts.
- Audit existing end-user helper scripts under `support-files/` (`path-probe`, `sync-agents-md`, `backup-ai`, `index-protocol`, `validate-*`, etc.) for macOS Bash compatibility and missing PowerShell 7 equivalents, and record any gaps.
- Add static/lint or test-suite checks where feasible so new end-user helper scripts cannot omit macOS portability or PowerShell 7 parity silently.

Acceptance criteria (to refine during grilling/planning):

- The cross-platform helper requirement (Linux + macOS Bash compatibility and PowerShell 7 parity) is documented in the governing policy and ADR store.
- Existing `support-files/` helper scripts are audited and any missing PowerShell 7 parity or macOS compatibility gap is either fixed or tracked cleanly.
- Validation and test checks enforce or verify the requirement per the agreed design.
- Real PowerShell 7 checks run on `win11` (keeping the VM running until closed and pushed, per VM policy); macOS verification is documented honestly if no macOS host is available.

Related: `ai/policies/ai-policy-meta.md`, `ai/policies/ai-policy-common.md`, `ai/procedures/load-context.md`, `support-files/README.md`, `design-docs/protocol-decisions.md`.
