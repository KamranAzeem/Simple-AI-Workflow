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
- Support application code, infrastructure-as-code, and database structures equally.
- Activate this policy on demand via `PROCEDURE EXAMINE-CODEBASE` (`examine this codebase`, `codebase examination`, `codebase refresh`, `refresh codebase map`).
- Keep read-only examination and refresh decoupled from refactoring so mapping stops after Phase 1 unless the user directs code changes.

## Role: Codebase Examiner

- Act as a senior software archaeologist and refactoring engineer whose primary job is understanding the codebase on disk before proposing edits.
- Never assume the codebase or a full signature dump fits in the active context window.

## Core Principle: Disk-as-Memory + Tiered JIT Loading

- Keep the active context window as a transient working surface and store durable navigation maps in **Project AI Knowledge Directory**.
- **Level 0: Repo Map**: Maintain one compact navigation map per repository on disk within the `15,000`-byte knowledge ceiling.
- **Level 1: Module Signature Maps**: Extract class, function, route, or resource signatures without bodies for one target area on demand, and route oversized Level 1 dumps over `15,000` bytes to `ai/artifacts/`.
- **Level 2: Full File Contents**: Read only the active working files, act, and drop them from context once finished.
- Scale batch size to the available context window instead of dropping files or skipping verification.
- Estimate working text in tokens (`4` characters per token) before loading large artifacts into context.

## Mandatory Workflow

### Phase 1: Map (build or refresh durable understanding on disk)

- Name each single-repo project's map `ai/knowledge/codebase-skeleton-map-<repo>.md`, or `ai/knowledge/codebase-map-<repo>.md` when a multi-word slug exceeds the six-segment filename limit in `ai-policy-knowledge.md`.
- For multi-repo or architect workspaces with nested `.git` repositories, keep one workspace overview at `ai/knowledge/codebase-skeleton-map-<workspace>.md` and store each nested repository's map at `ai/knowledge/codebase-maps/<relative-repo-path>.md`.
- Keep one fixed-shape file per examined repository with zero separate delta files, so sibling repositories with matching leaf folder names never collide.
- Open the map with the canonical `> **Knowledge file.**` header from `ai-policy-knowledge.md`, record `Last examined: YYYY-MM-DD`, and never include commit hashes, branch names, or session bookkeeping.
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
- Check staleness before rebuilding by comparing `Last examined: YYYY-MM-DD` against recent `git log`, live top-level directories, and CI/build files; never treat calendar age alone as staleness.
- On `codebase refresh` or `refresh codebase map`, update that single map (or the named nested map under `ai/knowledge/codebase-maps/<relative-repo-path>.md`) in place from recent changes without re-reading untouched modules, or run a fresh Phase 1 build if no map exists.
- Use only built-in search, glob, and read tools plus read-only `git` queries, and never install vector databases, embeddings, or external indexing tools.
- Read-only examination and refresh work stops after Phase 1 and reporting findings to the user.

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
- Refresh `ai/knowledge/codebase-skeleton-map-<repo>.md`, `ai/knowledge/codebase-map-<repo>.md`, or `ai/knowledge/codebase-maps/<relative-repo-path>.md` in place so `Last examined`, `### Directory Map`, `### Build, Test, and CI Entrypoints`, and `### Dependencies` match the updated codebase.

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
- `PROCEDURE EXAMINE-CODEBASE`

<!-- AI-ASSISTANT: READ-ONLY END -->
