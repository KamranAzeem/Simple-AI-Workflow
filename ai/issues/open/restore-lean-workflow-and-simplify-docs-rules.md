Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: L)
Label:
URL:
Blocked by:
Summary: Restore a lean workflow by removing disproportionate plan/review ceremony for docs and simplifying coupled gates

Description:

Goal: audit and remove the heavy protocol rules and coupled test gates that have made writing documentation and routine updates slow and frustrating, restoring a lean, practical workflow.

Observed pain points to audit and simplify:

1. **No lightweight docs-only path (`ai-policy-issue-management.md`, `ai-policy-code-review.md`):** plain `docs/*.md` and `README.md` edits currently go through the same 11-section Plan Template, behavioral-assertion ACs, multi-round `rubber-duck` plan review, baseline chore commit, feature branch, implementation review, plan attachment, and checkpoint cycle as production code.
2. **Zero-demotion / blocking review churn (`ai-policy-code-review.md` `Blocking Review Gate` and `Scope Discipline`):** `No cap and no demotion` plus pulling pre-existing defects from untouched lines in `reviewed-file scope` turns small documentation or test touches into 4-5+ round whack-a-mole loops over wording or pre-existing script style nits.
3. **Behavioral-assertion vs banned-wording-pin conflict (`ai-policy-issue-management.md`, `docs/protocol-validation-system.md`):** plans require a behavioral assertion per AC while doc tests forbid positive wording pins, forcing artificial one-time verification scripts for plain prose.
4. **Coupled global counts and slide rebuilds (`tests/test-docs-audit.sh`, `docs/simple-ai-workflow-slides.md`):** adding or retiring a single doc in `docs/` breaks `$docs user-facing docs` in the slide deck and forces HTML deck rebuilds plus network-dependent `audit-slides.sh` runs.
5. **Monolithic `tests/test-docs-audit.sh` and strict ShellCheck / case-sensitivity coupling:** touching one assertion inside `tests/test-docs-audit.sh` drags unrelated legacy checks and style findings into scope.
6. **Heavy ceremony in `PROCEDURE IMPLEMENT-PLAN` / `PROCEDURE WRITE-CHECKPOINT`:** baseline chore commit exact file-list pinning across midnight diary boundaries, full-deck slide preview rendering (`render-slides-preview.sh` across ~95 slides) on minor edits, and duplicate bookkeeping across plans, tickets, checkpoints, and state files.

Scope for planning/grilling:

- Audit every policy (`ai/policies/`), procedure (`ai/procedures/`), and test (`tests/`) rule contributing disproportionate overhead to docs, slides, and small changes.
- Define a clean, fast `docs-only` / lightweight-change path (for example: lint + link/hygiene checks + direct human review of the finished file without multi-round plan review or test-script plumbing).
- Decouple `docs/*.md` counts from `docs/simple-ai-workflow-slides.md` or make slide count assertions non-blocking / separately maintained.
- Simplify `ai-policy-code-review.md` and `ai-policy-issue-management.md` (distinguish real correctness/security bugs from non-blocking nits and exempt docs-only prose from behavioral-assertion plans) while keeping real safety gates (branch protection on `master`/`main`, secrets/sensitive-names checks, `validate-protocol.sh`, and deterministic unit tests for real code/scripts) intact.

Acceptance criteria (to refine during grilling):

- Lightweight `docs-only` path agreed with the user and documented in the relevant policies/procedures without breaking core safety guardrails.
- Coupled doc-count / slide-deck / test-script friction identified above removed or decoupled.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass cleanly after simplification.

Related: `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-code-review.md`, `ai/policies/ai-policy-presentation.md`, `ai/policies/ai-policy-meta.md`, `ai/procedures/implement-plan.md`, `tests/test-docs-audit.sh`, `docs/protocol-validation-system.md`.
