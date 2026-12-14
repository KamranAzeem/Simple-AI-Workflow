# PROCEDURE EXAMINE-CODEBASE: When the user says "examine this codebase", "codebase examination", "codebase refresh", or "refresh codebase map"

## Triggers

- examine this codebase
- codebase examination
- codebase refresh
- refresh codebase map

1. **STEP-LOAD-EXAMINATION-POLICY**: Load `ai-policy-codebase-examination.md` from the **Workflow AI Policies Directory** for the full examiner role definition, fixed map shape, and workflow.
2. **STEP-RESOLVE-EXAMINATION-MODE**: Resolve the target map path for the requested repository or workspace area (`ai/knowledge/codebase-skeleton-map-<repo>.md` or `codebase-map-<repo>.md` for single-repo projects, or `ai/knowledge/codebase-skeleton-map-<workspace>.md` plus `ai/knowledge/codebase-maps/<relative-repo-path>.md` for nested multi-repo workspaces), and read `Last examined: YYYY-MM-DD` when a map exists (calendar age alone never marks a map changed):
    - On `codebase refresh` or `refresh codebase map` (optionally scoped with `<repo-or-path>`): run a fresh Phase 1 build of that target map that overwrites the same single file and store zero delta files (with no repo qualifier in a multi-repo root, rebuild the nested maps that `## Freshness Check` reports changed).
    - On `examine this codebase` or `codebase examination`: run a fresh read-only examination that overwrites that same single file cleanly with zero delta files.
3. **STEP-RUN-EXAMINATION-WORKFLOW**: Follow the workflow defined in the policy. Stop cleanly after Phase 1 when performing read-only examination or refresh; run Phases 2 to 4 only when the user explicitly directs a refactor, applying all Branch-Gating, TDD, and Peer Review guardrails from `ai-policy-common.md`.
4. **STEP-EXIT-EXAMINATION**: Return to normal role when the examination or refresh session concludes.
