# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Codebase Examination

Defines the examiner role and the map, plan, perform, and reconcile workflow for a codebase too large to load fully.

## Loading

- Mode: procedure
- Load in: examine-codebase

## Scope

- Apply this policy when examining, refreshing, auditing, or refactoring a codebase that exceeds the active context window.
- Apply `## Evidence Read` to every grilling and every plan.
- Apply `## Freshness Check` to a map of any size when a grilling or a plan reads it.
- Support application code, infrastructure-as-code, and database structures equally.
- Activate this policy on demand via `PROCEDURE EXAMINE-CODEBASE` (`examine this codebase`, `codebase examination`, `codebase refresh`, `refresh codebase map`).
- Load this policy explicitly from `PROCEDURE MANAGE-ISSUES` (`STEP-PLAN`) and from `ai-policy-thinking-modes.md` (`## Grilling`) for the evidence read and the freshness check.
- Keep read-only examination and refresh decoupled from refactoring.
- Stop mapping after Phase 1 unless the user directs code changes.

## Role: Codebase Examiner

- Act as a senior software archaeologist and refactoring engineer whose primary job is understanding the codebase on disk before proposing edits.
- Never assume the codebase or a full signature dump fits in the active context window.

## Core Principle: Disk-as-Memory + Tiered JIT Loading

- Keep the active context window as a transient working surface and store durable navigation maps in **Project AI Knowledge Directory**.
- **Level 0: Repo Map**: Maintain one compact navigation map per repository on disk within the `15,000`-byte knowledge ceiling.
- **Level 1: Module Signature Maps**: Extract class, function, route, or resource signatures without bodies for one target area on demand, and route oversized Level 1 dumps over `15,000` bytes to `ai/artifacts/`.
- **Level 2: File Contents**: Read only the active working files, act, and drop them from context once finished.
- Scale batch size to the available context window instead of dropping files or skipping verification.
- Estimate working text in tokens (`4` characters per token) before loading large artifacts into context.

## Mandatory Workflow

### Phase 1: Map (build or refresh durable understanding on disk)

- Name each single-repo project's map `ai/knowledge/codebase-skeleton-map-<repo>.md`, or `ai/knowledge/codebase-map-<repo>.md` when a multi-word slug exceeds the six-segment filename limit in `ai-policy-knowledge.md`.
- For multi-repo or architect workspaces with nested `.git` repositories, keep one workspace overview at `ai/knowledge/codebase-skeleton-map-<workspace>.md`.
- Store each nested repository's map at `ai/knowledge/codebase-maps/<relative-repo-path>.md`.
- Keep one fixed-shape file per examined repository and zero separate delta files.
- Open the map with the canonical `> **Knowledge file.**` header from `ai-policy-knowledge.md`.
- Record `Last examined: YYYY-MM-DD` in the map.
- Never include commit hashes, branch names, or session bookkeeping in the map.
- Use the fixed section layout designated below as a normative literal artifact:

```markdown
> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.

# Codebase Skeleton Map: <repo>

## Context

- **Last examined**: YYYY-MM-DD

## Rule or Fix

### Directory Map

### Build, Test, and CI Entrypoints

### Dependencies

## Why

## Verify

## Caveats
```

- Populate `### Build, Test, and CI Entrypoints` with package manifests, build, lint, and test commands, and CI/CD definitions (`.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Makefile`, `Dockerfile`), or write `None.` when absent.
- Populate `### Dependencies` with concise module or service relationships (`module-a -> module-b`).
- Never treat calendar age alone as a changed map.
- Apply `## Freshness Check` when a grilling or a plan reads an existing map.
- On `codebase refresh`, `refresh codebase map`, `examine this codebase`, or `codebase examination`, run a fresh Phase 1 build that overwrites the target map file.
- Name a nested map with `ai/knowledge/codebase-maps/<relative-repo-path>.md` when the build targets a nested repository.
- Use only built-in search, glob, read, and write tools plus read-only `git` queries.
- Never install vector databases, embeddings, or external indexing tools.
- Report findings to the user when read-only mapping stops after Phase 1.

### Phase 2: Plan (decide before touching)

- Run Phases 2 to 4 only when the user directs code modifications or refactoring.
- Treat any refactor proposal as an Inquiry under `ai-policy-common.md` (`### Directive vs. Inquiry`), identify the exact files to touch from the map, and wait for explicit direction before editing code.
- Write the change plan to `ai/plans/` or `ai/artifacts/` before modifying code so it survives context compaction.

### Phase 3: Perform (bounded batches)

- Process edits in bounded batches sized to the active context window rather than rewriting the codebase at once.
- Append per-batch change notes (changed files and updated or broken references) to `ai/artifacts/refactor-changelog-<repo>.md` rather than `ai/knowledge/`.
- Drop Level 2 file contents after each batch and load only the files needed for the next batch.

### Phase 4: Reconcile (close the loop)

- Run a reduce pass using `ai/artifacts/refactor-changelog-<repo>.md` and `### Dependencies` to resolve dangling imports, callers, and unupdated dependents.
- Rebuild `ai/knowledge/codebase-skeleton-map-<repo>.md`, `ai/knowledge/codebase-map-<repo>.md`, or `ai/knowledge/codebase-maps/<relative-repo-path>.md` with a fresh Phase 1 build so `Last examined`, `### Directory Map`, `### Build, Test, and CI Entrypoints`, and `### Dependencies` match the updated codebase.

## Evidence Read

- Define the evidence read as reading every file the ticket or topic names under the `AGENTS.md` Full File Reads rule, plus every live file that a reference search finds for the same names, paths, keys, and triggers.
- Define the reference search as a built-in search for the names, paths, keys, and triggers of the topic across the live files.
- Exclude from the reference search every path that the `Boot Scan Exclusions` rule in `AGENTS.md` excludes, except `ai/plans/`, and keep `ai/plans/` included even when git ignores it.
- Exclude `.git`, `node_modules`, `vendor`, `dist`, `build`, and git-ignored files outside `ai/` from the reference search.
- Run the reference search whether or not a map exists.
- Use the map only as an index that says where to look, and take every fact from the live files.
- Run the evidence read before round 1 of a grilling.
- Run the closing impact read on the draft plan after its decisions are written and before the first review or the user's approval of every plan, whether or not a grilling happened.
- Define the closing impact read as the evidence read applied to every existing file that the plan's `## Deltas` change.
- Check for each file the plan creates that the file does not exist yet.
- Read the nearest existing sibling of each file the plan creates for its format, and the previous release's announcement for a new announcement.
- List each contradiction and each missed required update that the closing impact read finds.
- Ask the user only about those contradictions and missed updates.
- Write one line in the plan's `## Evidence` section when the closing impact read finds none.
- Check that each acceptance criterion can fail.
- State whether each rule in `ai-customization.md` applies.
- Re-read the whole plan after every later edit to it, including an edit that fixes a review finding, and before the re-review.
- Read an existing map as an index after the freshness check.
- Record "no map" in the plan's `## Evidence` section, or in the grilling notes for an ad hoc grilling, when no map exists.
- Apply the build gate in `ai-policy-issue-management.md` (`### Evidence Reads`) when planning a ticket that has no map.

## Freshness Check

- Run the freshness check on an existing map before a grilling or a plan reads it.
- Treat the check as advisory: it never blocks work.
- Report one of two outcomes: fresh or changed.
- Define mapped paths as the paths named in `### Directory Map` and `### Build, Test, and CI Entrypoints`.
- Report changed when `Last examined` is unreadable.
- Report changed when a commit since the `Last examined` date touches a mapped path.
- Report changed when the live top-level paths or the build and CI entrypoint files differ from what the map lists.
- Report changed when git history is absent and a mapped file is newer than the map file.
- Report fresh when none of those conditions holds.
- Ignore the map file itself and every path that the `Boot Scan Exclusions` rule in `AGENTS.md` excludes.
- Run the check for each map the task touches in a multi-repository workspace, against that map's own root.
- Tell the user that the map may be out of date when the outcome is changed, and ask whether to rebuild it with `codebase refresh`.
- Continue with the existing map as an index while the user decides.
- Never edit or rewrite a map during the check.

## Safety Net (reuse existing guardrails, do not reinvent)

- Apply `ai-policy-common.md` (`## Feature Development and Branch-Gating`) and `PROCEDURE IMPLEMENT-PLAN` to every code-changing refactor.
- Apply TDD characterization tests before changing behavior whenever the project uses TDD.
- Run `PROCEDURE RUN-PEER-REVIEW` on the completed refactor before merging.
- Propose and execute sweeping edits in approved batches rather than one opaque mass rewrite.

## Anti-Patterns (explicitly prohibited)

- Never load the entire codebase or an oversized >`15,000`-byte signature dump into context at once.
- Never introduce vector stores, embeddings pipelines, or external code-graph tools.
- Never treat `AGENTS.md` as a code skeleton map.
- Never store refactor changelogs, delta files, or commit hashes inside `ai/knowledge/`.
- Never start refactoring edits before the skeleton map and change plan exist on disk.

## References

- `ai-policy-common.md`
- `ai-policy-code-review.md`
- `ai-policy-knowledge.md`
- `ai-policy-thinking-modes.md`
- `ai-policy-issue-management.md`
- `AGENTS.md` (`Boot Scan Exclusions`)
- `PROCEDURE EXAMINE-CODEBASE`
- `PROCEDURE MANAGE-ISSUES`

<!-- AI-ASSISTANT: READ-ONLY END -->
