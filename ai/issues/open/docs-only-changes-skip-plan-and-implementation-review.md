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

Decisions settled in grilling, second round (2026-12-14):

- Evidence: the definition sits word for word in `ai-policy-meta.md` and `ai/knowledge/release-practices.md`. The issue-management policy and `implement-plan.md` ship to end-user projects that have no `tests/test-docs-links.sh` and no meta policy.
- The single definition (the file set and the checks to run) lives in a new `## Docs-Only Changes` section of `ai-customization.md`. The issue-management policy and `implement-plan.md` say a change that touches only files in that section is docs-only, and a project with no such section has no light path. The meta policy and `release-practices.md` point to that section. `docs/ai-customization.md` documents the section.
- The AI classifies the change from the files the ticket names and states it in one line. When the work needs a file outside the set, it stops and writes a plan. The user can say "plan it" at any time to force the normal path.
- With no plan file, the ticket is the spec. The branch is `feature/<ticket-slug>`, the base is the trunk, the merge mode comes from `## Merge Policy`, and there is no release. `STEP-RECORD` skips the plan attach and the plan delete. The ticket still moves to `closed/` in the branch commit.
- The slide rule is one line in `ai/knowledge/slide-deck-visual-system.md` (line 46): pass the changed slide numbers to `support-files/render-slides-preview.sh`, which already accepts them. No script change and no presentation policy change.
- Approval (added during plan review, 2026-12-14): the implementation request is the approval for the baseline commit, the branch, the commits, the squash merge to the trunk, and the push of a docs-only change. The issue policy names those actions, and line 71 of `ai-policy-common.md` is edited in place to cover them. The pin at `tests/test-issue-policy.sh` line 103 becomes a section-token check (user choice B, 2026-12-14).

Acceptance criteria:

- The issue-management and implement-plan rules state the docs-only path and its kept steps.
- The docs-only definition is stated once, in `ai-customization.md`, and the meta policy and the release rule point to it, with no second definition.
- Any new check tests structure, not prose.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

Related: `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-meta.md`, `ai/procedures/implement-plan.md`, `ai/knowledge/release-practices.md`, `ai/knowledge/slide-deck-visual-system.md`, `ai/issues/open/build-slides-html-only-on-user-request.md`.

---
2026-12-14
Plan written: `ai/plans/docs-only-changes-skip-plan-and-implementation-review.md` (size M, protocol-rule change, MINOR release `v7.28.0`). It carries the second-round decisions and adds no new one. Plan review is required because the change edits a policy and a procedure.
