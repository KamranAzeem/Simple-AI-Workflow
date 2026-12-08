Reported: 2026-09-19
Reporter: Kamran Azeem / Kilo (deepseek-flash)
IssueType: Feature
Severity: P3
Size: M
URL:
Summary: Add a refactoring and codebase-upgrade policy

Description:

Add an on-demand policy for refactor or upgrade requests. The distilled lesson is `upgrade-before-refactor.md` in User Knowledge; the full research is in the local repair artifact.

Candidate principles the research supports:

- Keep refactoring and upgrading as separate, ordered steps: upgrade first until tests pass, then refactor. Never both at once, or a failure cannot be attributed to the right change.
- Establish or find a test baseline before refactoring (Red-Green-Refactor); refactor only without behavior change.
- For legacy codebases, guard against global-state coupling and refactor in small, safe steps; apply the Boy Scout Rule for minor cleanups.
- Determine the goal first (bugs, features, or security) before choosing refactor vs upgrade vs rewrite.
- Apply Fowler's small disciplined steps and SOLID.

Decision needed in the design: on-demand policy loaded by a trigger phrase, or a section in an existing policy. Keep it lightweight and free of external-tool dependencies.

Acceptance criteria:

- A policy defines when it activates and the ordered workflow (upgrade, then refactor; test baseline; small steps).
- Validator stays green; docs updated where they enumerate policies.

---
2026-12-08: Grilled across two rounds, planned (`review-34` `APPROVED`), and implemented `ai/policies/ai-policy-refactoring-and-upgrading.md` (`Mode: trigger`, triggers `refactor`/`refactoring`/`upgrade`/`upgrading`), `tests/test-refactoring-and-upgrading-policy.sh`, updated validator/tests/docs/slides/ADR/`v7.20.0` announcement (`review-35` `APPROVED`). Plan attached below.

## Implementation Plan

```markdown
# Plan: Add standalone refactoring and codebase-upgrading trigger policy (`v7.20.0`)

## Goal

Add `ai/policies/ai-policy-refactoring-and-upgrading.md` as a standalone `Mode: trigger` policy triggered by `refactor`, `refactoring`, `upgrade`, and `upgrading` (with zero changes to `AGENTS.md`, `ai-policy-coding-baseline.md`, or `design-docs/specs/policy-loading-contract.md`), enforcing goal selection, test-baseline establishment, upgrade-before-refactor ordering, legacy global-state guards, small-step refactoring, and conditional large-codebase delegation to `ai-policy-codebase-examination.md`, shipped as `v7.20.0` (`MINOR`).

## Evidence

- Ticket: `ai/issues/open/refactoring-and-upgrading-policy.md` (`Reported: 2026-09-19`, `P3`, `M`, `Blocked by` absent/empty).
- User Knowledge source: `/home/kamran/.ai/knowledge/upgrade-before-refactor.md` (`37` lines): separate upgrade from refactor, find/build test baseline first, upgrade first until baseline passes, refactor second in small steps without changing external behavior, identify goal first (bug, feature, security, upgrade, refactor, rewrite), guard legacy code against global-state coupling.
- Existing policies checked in full:
  - `ai/policies/ai-policy-coding-baseline.md` (`176` lines, `Mode: expertise`): covers general code construction; left untouched so the new policy stays a pure standalone `Mode: trigger` plugin.
  - `ai/policies/ai-policy-codebase-examination.md` (`113` lines, `Mode: procedure`, `Load in: examine-codebase`): already owns Phases 2 to 4 large-codebase mapping, bounded batches, `ai/artifacts/refactor-changelog-<repo>.md`, and map reconciliation.
  - `design-docs/specs/policy-loading-contract.md` (`75` lines) and `ai/policies/ai-policy-meta.md` (`228` lines): govern `Mode: trigger`, `## Triggers`, `### Policy Structure`, `### Rule Structure`, and `### Normative Language`.
- Trigger namespace check: verified `refactor`, `refactoring`, `upgrade`, and `upgrading` against all `46` live modules (`66` triggers) via `support-files/validate-policy-authoring.sh --triggers`; result `0` conflicts, `0` errors.
- Count/floor surfaces verified via grep:
  - `support-files/validate-protocol.sh`: `POLICY_FLOOR=27` -> `28`.
  - `tests/test-team-knowledge.sh`: `modules=46|policies=27|procedures=19|triggers=66` -> `modules=47|policies=28|procedures=19|triggers=70` and `POLICY_FLOOR=28`.
  - `tests/test-user-settings-repair-fixture.sh`: `POLICY_FLOOR=27` -> `28`.
  - `README.md`, `docs/simple-ai-workflow-slides.md` + `docs/slides/simple-ai-workflow-slides.html` (`41 tests`), `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`, `docs/protocol-validation-system.md`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, and `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`.
- Working tree baseline state: uncommitted post-checkpoint lines in `ai/state/progress.md` and `ai/daily-checkpoints/2026-12-08.md`.

## Depth

Medium (`M` ticket): Context plus Acceptance Criteria, backed by Grilling Rounds 1 and 2 (`2026-12-08`).

## Context

Grilling Rounds 1 and 2 (`2026-12-08`) locked all design choices:

1. **Standalone `Mode: trigger` plugin**: Ship `ai/policies/ai-policy-refactoring-and-upgrading.md` with `Mode: trigger` and zero edits to `AGENTS.md`, `ai-policy-coding-baseline.md`, or `## Loading` schema (`Needs:`/`Depends on:` rejected to avoid unconditional eager loading and validator spec churn).
2. **Natural triggers with tight `## Scope`**: Declare `refactor`, `refactoring`, `upgrade`, and `upgrading` under `## Triggers` so natural user prompts (`"refactor this codebase"`, `"we need to upgrade this codebase from PHP 7.4 to 8.3"`) activate the policy directly, while `## Scope` restricts application to codebase, dependency, framework, and language-version upgrade or refactoring tasks (explicitly excluding protocol-repo updates, OS package updates, and infrastructure SKU changes unless code/IaC refactoring is requested).
3. **Clean boundary and conditional reads**: The new policy owns goal selection, test-baseline establishment, upgrade-before-refactor sequencing, legacy global-state coupling guards, small-step Boy Scout discipline, and external-behavior preservation; it instructs conditional loading of `ai-policy-codebase-examination.md` only when the target codebase exceeds the active context window, plus `ai-policy-common.md` (`Universal Testing Standards`, `Feature Development and Branch-Gating`) and `ai-policy-code-review.md` (`Blocking Review Gate`).
4. **Release target**: `v7.20.0` (`MINOR`).

## Decisions (ADR)

- **ADR-1 (Standalone trigger policy over modifying `ai-policy-coding-baseline.md`)**: Keep `ai-policy-refactoring-and-upgrading.md` independent so projects without `coding-baseline` in `## Active Expertise` still reach it via natural triggers, with zero boot-token cost when unused.
- **ADR-2 (Natural single-word action triggers with tight `## Scope`)**: Use `refactor`, `refactoring`, `upgrade`, and `upgrading` (passing `--triggers` with `0` overlaps) over brittle multi-word phrases, relying on `AGENTS.md` Directive vs. Inquiry dispatch plus an explicit `## Scope` exclusion for non-code upgrades.
- **ADR-3 (Conditional rule-level reads over formal `Needs:` dependencies)**: Follow the existing protocol pattern of conditional rule-level reads (`ai-policy-codebase-examination.md` only when context-bound) rather than adding an eager `Needs:` loader key.
- **ADR-4 (Protocol ADR + `v7.20.0` MINOR)**: Record the decision in `design-docs/protocol-decisions.md` per `ai-policy-meta.md` and release as `v7.20.0`.

## Deltas

- `ai/policies/ai-policy-refactoring-and-upgrading.md` (new, `ai-policy-meta.md`-compliant):
  - Guard header, `READ-ONLY START/END`, `# AI Policy: Refactoring and Upgrading`, one purpose sentence.
  - `## Triggers`: `refactor`, `refactoring`, `upgrade`, `upgrading`.
  - `## Loading`: `- Mode: trigger`.
  - `## Scope`: codebase, dependency, framework, and language-version upgrade or refactoring tasks; exclude protocol-repo updates, OS package updates, and infrastructure SKU changes unless code or IaC refactoring is requested; defer codebases exceeding the active context window and multi-batch execution to `ai-policy-codebase-examination.md`.
  - Domain sections (one sentence per bullet, imperative mood, zero banned modals, zero undefined `small`/`large` qualifiers, zero tables, zero markdown hyperlinks):
    - `## Goal Selection`: identify the goal (bug fix, feature, security fix, upgrade, refactor, or rewrite) before editing; reject an unrequested rewrite when a targeted fix, upgrade, or refactor satisfies the goal.
    - `## Upgrade Before Refactor`: establish or run a passing test baseline before upgrading or refactoring; separate platform, language, or dependency upgrades from internal refactors into sequential phases; complete the upgrade and pass the baseline tests before starting any refactor; never mix upgrade edits and structural refactors in one change.
    - `## Legacy Code Guards`: audit legacy callers for shared mutable or global-state coupling before changing module boundaries; write characterization tests via `ai-policy-common.md` (`Universal Testing Standards`) when legacy coverage is missing; load `ai-policy-codebase-examination.md` when the codebase exceeds the active context window.
    - `## Incremental Refactoring`: apply one behavior-preserving change per step (Fowler/SOLID/DRY/YAGNI via `ai-policy-common.md`); run the test baseline after every step; apply the Boy Scout Rule only to minor cleanups directly inside the active scope; halt and revert or fix before the next step if any test fails.
    - `## Verification and Review`: confirm external behavior stays unchanged across the refactor phase; apply `ai-policy-common.md` (`Feature Development and Branch-Gating`) and `ai-policy-code-review.md` (`Blocking Review Gate`) before closing.
  - `## References`: `ai-policy-common.md`, `ai-policy-codebase-examination.md`, `ai-policy-code-review.md`.
- `support-files/validate-protocol.sh`:
  - Bump `POLICY_FLOOR=28`; add anchor checks for `# AI Policy: Refactoring and Upgrading`, `## Upgrade Before Refactor`, and `## Goal Selection`.
- `tests/test-refactoring-and-upgrading-policy.sh` (new, executable `100755` via `git update-index --chmod=+x`):
  - Verify guard markers, `Mode: trigger`, all 4 triggers, `validate-policy-authoring.sh`, `--triggers`, `--index` (`mode=trigger|workflow`, `modules=47`, `policies=28`, `procedures=19`, `triggers=70`, `conflicts=0`, `errors=0`), key rules (goal selection, test baseline, upgrade before refactor, legacy global-state guard, conditional `ai-policy-codebase-examination.md` read, `## Scope` exclusions), zero edits to `ai-policy-coding-baseline.md`, and negative shape failure checks on a temp broken copy.
- `tests/test-team-knowledge.sh` and `tests/test-user-settings-repair-fixture.sh`:
  - Update `POLICY_FLOOR=28`, `modules=47`, `policies=28`, and `triggers=70`.
- `docs/announcements/v7.20.0.md` (new), `README.md`, `docs/workflow-guide.md`, `docs/protocol-validation-system.md`, `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`, `docs/simple-ai-workflow-slides.md`, `docs/slides/simple-ai-workflow-slides.html`, `tests/test-docs-audit.sh`, `tests/test-readme-shape.sh`, `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`, and `design-docs/protocol-decisions.md`:
  - Update policy/trigger/test counts (`28 policies`, `19 procedures`, `70 triggers`, `41 tests`), document the new policy and triggers, rebuild/audit slides (`0` overflow), rotate `README.md` banner to `v7.20.0`, and add the dated ADR + `ADR-INDEX` entry.

## Acceptance Criteria

- **AC-1 (Standalone authoring-compliant policy & triggers)**: `ai/policies/ai-policy-refactoring-and-upgrading.md` exists, follows `ai-policy-meta.md` (`## Procedure and Policy Authoring`), declares `Mode: trigger` and `refactor`/`refactoring`/`upgrade`/`upgrading` with `0` namespace collisions, leaves `AGENTS.md` and `ai-policy-coding-baseline.md` unchanged, and pins `POLICY_FLOOR=28`.
  - Behavioral assertion: `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-refactoring-and-upgrading.md`, `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`, `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md`, and `bash support-files/validate-protocol.sh` exit `0` with `modules=47|policies=28|procedures=19|triggers=70|conflicts=0|errors=0`.
- **AC-2 (Ordered workflow & conditional boundaries)**: The policy enforces goal selection first, test-baseline requirement, upgrade-before-refactor ordering, legacy global-state coupling guards, one behavior-preserving change per step, Boy Scout scope discipline, and conditional reading of `ai-policy-codebase-examination.md` only when exceeding context.
  - Behavioral assertion: `bash tests/test-refactoring-and-upgrading-policy.sh` passes all structural, rule-anchor, index, and negative-fixture checks (failing when required sections/triggers are removed from a temp copy).
- **AC-3 (Docs, slides, ADR, and full suite)**: `design-docs/protocol-decisions.md` (`ADR-INDEX` synced), `docs/workflow-guide.md`, `docs/protocol-validation-system.md`, `docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md`, `docs/simple-ai-workflow-slides.md` + `docs/slides/simple-ai-workflow-slides.html` (`0` overflow), `docs/announcements/v7.20.0.md`, `README.md`, `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`, and updated count assertions in `tests/` pass all checks.
  - Behavioral assertion: `bash tests/run-all.sh` (`41/41`), `bash support-files/audit-slides.sh`, `shellcheck -S warning tests/*.sh support-files/*.sh`, and `markdownlint-cli2` exit `0` with zero issues.

## Verification

- TDD red-first: write `tests/test-refactoring-and-upgrading-policy.sh` before creating `ai/policies/ai-policy-refactoring-and-upgrading.md`, run `bash tests/test-refactoring-and-upgrading-policy.sh` and confirm it fails because the policy and `POLICY_FLOOR=28` are missing.
- After implementing:
  - `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-refactoring-and-upgrading.md`
  - `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)`
  - `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md`
  - `bash support-files/validate-protocol.sh`
  - `bash tests/test-policy-load-paths.sh`
  - `bash support-files/build-slides-html.sh && bash support-files/audit-slides.sh`
  - `shellcheck -S warning tests/*.sh support-files/*.sh`
  - `markdownlint-cli2` on all changed/new markdown files
  - `bash tests/run-all.sh` (`41/41`)

## Peer Review Log

- Round 1 (`ai/code-review-reports/2026-12-08_21-28_review-33.md`): **CHANGES REQUESTED** (1 Major: replaced undefined `small`/`large` policy terms with `## Incremental Refactoring`, `"one behavior-preserving change per step"`, and `"codebases exceeding the active context window"` per `ai-policy-meta.md`; added `tests/test-policy-load-paths.sh` to `## Verification`).
- Round 2 (`ai/code-review-reports/2026-12-08_21-30_review-34.md`): **APPROVED**.

## Risks and Rollback

- **Risk 1 (Non-code `upgrade` prompt matching)**: Prompts like `"upgrade Ubuntu packages"` match the `upgrade` word. Mitigation: `## Scope` explicitly restricts rules to codebase, dependency, framework, and language-version upgrades and refactoring, keeping non-code tasks harmless.
- **Risk 2 (Missed count pins across `tests/` and `docs/`)**: Updating `27 -> 28` policies, `66 -> 70` triggers, and `40 -> 41` tests touches multiple count assertions. Mitigation: verified all matches upfront via repo-wide grep and validate via `tests/run-all.sh`.
- **Rollback**: All edits live on `feature/refactoring-and-upgrading-policy`; drop the branch before squash-merge if aborted.

## Close Sequence

- **Repository**: `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Merge mode**: `direct` (squash-merge to `master`, delete feature branch, push to `origin/master`)
- **Feature branch**: `feature/refactoring-and-upgrading-policy`
- **Baseline chore commit before branching**: stage and commit `ai/state/progress.md`, `ai/daily-checkpoints/2026-12-08.md`, `ai/issues/open/refactoring-and-upgrading-policy.md`, and `ai/plans/refactoring-and-upgrading-policy.md` on `master` after verifying clean status against that exact baseline path list.
- **Ticket**: move `ai/issues/open/refactoring-and-upgrading-policy.md` to `ai/issues/in-progress/` on branch open; attach plan under `## Implementation Plan`, replace active plan link with `Plan attached below.`, and move to `ai/issues/closed/refactoring-and-upgrading-policy.md` before deleting `ai/plans/refactoring-and-upgrading-policy.md`.
- **Checkpoint**: run `PROCEDURE WRITE-CHECKPOINT` on the branch before the final branch commit.
- **Release**: `v7.20.0` (`MINOR`) — keep `docs/announcements/v7.20.0.md` and `README.md` banner in the branch commit; after squash-merge and pushing `master`, create annotated tag `v7.20.0`, push `v7.20.0`, and publish GitHub Release `v7.20.0` after `STEP-SCRUB-OUTBOUND`.
- **Evidence required**: `validate-policy-authoring.sh`, `validate-protocol.sh` (`8/8`), `audit-slides.sh` (`0` overflow), `shellcheck -S warning`, `markdownlint-cli2`, `tests/run-all.sh` (`41/41`), `APPROVED` implementation peer review report, clean terminal gate, pushed `master`, pushed tag `v7.20.0`, and live GitHub Release URL.
```
