Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Drop the baseline chore commit and let dirty ai/ paths ride onto the feature branch

Description:

Problem: the baseline chore commit lands the plan and the ticket on trunk before the branch opens. It also carries the post-merge state and diary edits, because the policy forbids commits after a merge. It needs an exact file-list check, which breaks across midnight diary boundaries.

Parent: `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14).

Decisions (settled in grilling):

- Remove the baseline chore commit from `ai-policy-issue-management.md` (`### Work-Item Invariants`) and from `STEP-PREFLIGHT` in `implement-plan.md`.
- Allow a dirty trunk tree only for paths under `ai/` (plans, tickets, state, diary, knowledge). Opening the feature branch carries them, and the branch commits include them.
- All dirty `ai/` paths ride onto the branch, including another ticket's waiting plan and ticket file. Accepted consequence: they land in this ticket's commit and squash merge.
- The clean-tree terminal gate stays valid, because every `ai/` path is committed on the branch. A dirty file outside `ai/` still fails the gate.
- Keep "no post-merge commits" and "no plan-only commit to trunk".
- Conflict to fix: `ai-policy-common.md` says to open the branch before any change to the files, while `ai-policy-issue-management.md` says to plan under `ai/plans/` without a branch. Exempt `ai/` planning records from the branch-first rule.

Acceptance criteria:

- No policy or procedure requires a baseline chore commit or an exact baseline file list.
- The dirty-path rule and the clean-tree gate wording agree across the common policy, the issue-management policy, and `implement-plan.md`.
- A search for the baseline commit finds no stale reference; start with `tests/test-issue-policy.sh`, `docs/workflow-guide.md`, and `design-docs/protocol-decisions.md` (not verified, confirm in the plan).
- A protocol ADR entry records the change.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

Related: `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-common.md`, `ai/procedures/implement-plan.md`, `ai/procedures/write-checkpoint.md`.

Decisions (grilling 2026-12-14, round 5):

- An end-user project has `ai/` git-ignored, or in its own repository, so `ai/` is no concern there. The baseline commit only ever mattered in this repository, which tracks `ai/` except `secrets/`, `artifacts/`, and `code-review-reports/`.
- The shipped policy text stays neutral. It names no setup and adds no rule about `ai/` beyond what git reports: a dirty path under `ai/` never blocks the branch, and the branch commit includes every path git reports under `ai/`. With `ai/` ignored, the rule changes nothing.
- No report line about the carried paths. The squash commit shows them.
- This ticket's own run still takes one last baseline commit, because the current text requires it until this change ships.

---
2026-12-14
Plan written: `ai/plans/drop-the-baseline-chore-commit-and-carry-dirty-ai-paths.md` (size S, protocol-rule change, MINOR release `v7.29.0`). It carries the settled decisions and adds no new one. Plan review is required because the change edits a policy and a procedure.
