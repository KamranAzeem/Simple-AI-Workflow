# PROCEDURE EXAMINE-CODEBASE: When the user says "examine this codebase", "codebase examination", "codebase refresh", or "refresh codebase map"

## Triggers

- examine this codebase
- codebase examination
- codebase refresh
- refresh codebase map

1. **STEP-LOAD-EXAMINATION-POLICY**: Load `ai-policy-codebase-examination.md` from the **Workflow AI Policies Directory** for the full examiner role definition, fixed map shape, and workflow.
2. **STEP-RESOLVE-EXAMINATION-MODE**: Check whether `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`) already exists for the target repository or workspace area, and compare `Last examined: YYYY-MM-DD` against recent `git log`, live top-level directories, and CI/build files (calendar age alone never marks a map stale):
    - On `codebase refresh` or `refresh codebase map`: update that single map in place from recent changes since `Last examined` without re-reading untouched modules, falling back to a full Phase 1 Map if no map exists yet, and store zero delta files.
    - On `examine this codebase` or `codebase examination`: if an existing map is current or drifted, offer an incremental refresh or run a fresh read-only examination that overwrites that same single file cleanly with zero delta files.
3. **STEP-RUN-EXAMINATION-WORKFLOW**: Follow the workflow defined in the policy. Stop cleanly after Phase 1 when performing read-only examination or refresh; run Phases 2 to 4 only when the user explicitly directs a refactor, applying all Branch-Gating, TDD, and Peer Review guardrails from `ai-policy-common.md`.
4. **STEP-EXIT-EXAMINATION**: Return to normal role when the examination or refresh session concludes.
