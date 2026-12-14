Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Read the live files before the first grilling question and again before the plan, so plans stop missing current facts

Description:

Problem: while writing a plan, the AI often finds a conflict or a fact it missed during grilling. The first plan review of a recent repair plan had 2 Critical and 21 Major findings. By a judgment read of that report (one ticket only, confirm on more reports): about 11 were mechanism edge cases, 7 were missed facts about the current state, 4 were weak acceptance criteria, and 1 was a wrong number. End users likely hit the same, then spend three review rounds.

Parent: `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14). Ship this ticket first: the gate narrowing in the sibling ticket lowers review strictness, and this ticket is the quality lever that replaces it.

Decisions (settled in grilling):

- A full codebase examination before every grilling is not mandatory: no relevance filter before the topic is known, a summary loses the exact lines, it goes stale in a long session, it fills the context early, and it does not fit a large end-user codebase.
- Before round 1, read in full the files the ticket names and the files a reference search finds for the same concept. Each question cites the fact it rests on.
- During grilling, for any new stateful mechanism ask the interrupted, second-run, shrink, and legacy or empty cases.
- Closing impact read: before every plan that gets a plan review (any `AGENTS.md`, policy, or procedure change, L/XL, architectural), whether or not a grilling happened, read every file the decisions change plus the reference-search results, list contradictions and missed required updates, and ask the user only those. Write one line when there are none. It also checks that each acceptance criterion can fail, re-reads the plan after the last edit, and states whether each customization rule applies.
- The codebase map is an index for finding where to look. Facts always come from reading the live files in full, and a reference search runs beside the map.
- No map and the change is M, L, or XL on code or protocol: build one (ask once, because it creates a file). Skip the build for S and docs-only changes. A map that exists is always read, even for S, after the freshness check.
- Freshness has two outcomes and no numeric thresholds. Fresh: no change in git history since `Last examined` and no uncommitted change in mapped areas; read the map. Changed: refresh incrementally, bounded by the changes, and also update the directory map and entrypoints sections when a top-level path or a build or CI file changed.
- With no git history, compare file modification times: any file in the mapped areas newer than the map file counts as changed.
- Refresh lazily at the next grilling or plan, not at every commit or checkpoint.
- The rule lives in `ai/policies/ai-policy-thinking-modes.md` (`## Grilling`) so ticket planning and ad hoc grilling share it; `ai/procedures/manage-issues.md` `STEP-PLAN` points to it. It extends the existing map check in `ai-policy-issue-management.md` (`### Ticket Content`) instead of adding a new ceremony.
- Consider dropping volatile counts and line numbers from the map shape in `ai/policies/ai-policy-codebase-examination.md`; a map dated 4 days earlier listed 28 policies when the tree had 29.

Acceptance criteria:

- The grilling policy states the evidence read before round 1, the state questions, and the closing impact read, with the run condition above.
- The freshness rule has exactly two outcomes and covers the no-git case.
- The map-build rule states the size gate and the single approval question.
- Any new check tests structure, not prose.
- No net increase in steps per run: the closing impact read replaces the late discovery work that plan review rounds do today.

Related: `ai/policies/ai-policy-codebase-examination.md`, `ai/procedures/examine-codebase.md`, `ai/policies/ai-policy-thinking-modes.md`, `ai/procedures/manage-issues.md`, `ai/policies/ai-policy-issue-management.md`, `ai/issues/open/plans-detailed-enough-for-a-weaker-model-to-implement.md`.

---
2026-12-14
Plan: `ai/plans/read-live-files-before-grilling-and-before-the-plan.md` (size M, protocol-rule change, MINOR release `v7.25.0`). It splits the rule ownership between the grilling policy (evidence read, state questions), the issue-management policy (map build gate, closing impact read run on the draft plan before plan review), and the examination policy (`## Freshness Check`). The map-shape counts idea stays open and out of the plan.
