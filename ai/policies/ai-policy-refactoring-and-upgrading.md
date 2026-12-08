# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Refactoring and Upgrading

Govern codebase refactoring and platform, language, or dependency upgrades with baseline-first, sequential execution.

## Triggers

- refactor
- refactoring
- upgrade
- upgrading

## Loading

- Mode: trigger

## Scope

- Apply this policy to codebase, dependency, framework, and language-version upgrade or refactoring tasks.
- Exclude protocol-repo updates, OS package updates, and infrastructure SKU changes unless code or IaC refactoring is requested.
- Load `ai-policy-codebase-examination.md` when the target codebase exceeds the active context window.
- Treat `ai-policy-codebase-examination.md` as the owner of multi-batch `refactor-changelog-<repo>.md` logs and map reconciliation for codebases exceeding the active context window.

## Goal Selection

- Identify the goal among bug fix, feature, security fix, upgrade, refactor, or rewrite before modifying any file.
- Reject an unrequested rewrite when a targeted fix, upgrade, or refactor satisfies the goal.
- Confirm the target behavior and success checks with the user before starting a refactor or upgrade.

## Upgrade Before Refactor

- Establish and run a passing test baseline before upgrading dependencies, frameworks, or language versions.
- Complete the platform, language, or dependency upgrade and pass the test baseline before starting any structural refactor.
- Never mix upgrade edits and structural refactors in the same phase or commit.
- Make legacy code compatible with the upgraded target without redesigning unrelated abstractions during the upgrade phase.

## Legacy Code Guards

- Audit legacy modules and callers for shared mutable or global-state coupling before changing interfaces.
- Write characterization tests per `ai-policy-common.md` (`Universal Testing Standards`) when legacy test coverage is missing.
- Isolate global state behind explicit parameters or module boundaries before refactoring dependent callers.

## Incremental Refactoring

- Apply one behavior-preserving change per step using SOLID, DRY, and YAGNI from `ai-policy-common.md` (`Universal Engineering Standards`).
- Run the test baseline after every refactoring step.
- Halt and fix or revert immediately whenever any test fails.
- Apply the Boy Scout Rule only to minor cleanups directly inside the active task scope.

## Verification and Review

- Confirm external behavior remains unchanged after completing the refactoring phase.
- Apply `ai-policy-common.md` (`Feature Development and Branch-Gating`) for branching and commit discipline.
- Apply `ai-policy-code-review.md` (`Blocking Review Gate`) before closing any refactoring or upgrade change.

## References

- `ai-policy-common.md` (`Universal Engineering Standards`, `Universal Testing Standards`, `Feature Development and Branch-Gating`).
- `ai-policy-codebase-examination.md` (mapping, bounded batches, and map reconciliation when the codebase exceeds the active context window).
- `ai-policy-code-review.md` (`Blocking Review Gate`).

<!-- AI-ASSISTANT: READ-ONLY END -->
