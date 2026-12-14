# Codebase Examination Guide

How the Simple-AI-Workflow lets an AI assistant examine (and optionally refactor) a codebase that is **larger than its context window**, without heavyweight tooling.

This guide explains the `codebase-examination` expertise module (`ai/policies/ai-policy-codebase-examination.md`). For the design rationale, see the ADR store at `design-docs/protocol-decisions.md`.

---

## 1. The Problem

A real application can be tens or hundreds of megabytes across thousands of files. Even with a large context window (128 K, 200 K, or 1 M tokens), you cannot paste the whole thing into a prompt. Trying to do so causes:

- High latency and high API cost.
- Degraded reasoning ("needle in a haystack": the model loses the relevant detail in a sea of irrelevant code).
- Hard failures when the content simply exceeds the window.

This is not unique to web apps. The same constraint applies to **infrastructure-as-code** (Terraform, Bicep, Kubernetes manifests) and **database structures** (schemas, migrations, stored procedures).

### Bytes are not tokens

A common confusion: "my skeleton map is only 150 KB, so it fits in 128 K tokens." It does, but not for the reason people assume. Roughly **4 characters ≈ 1 token**, so:

- 128 K tokens ≈ ~512 KB of text
- 150 KB of text ≈ ~38 K tokens

So a 150 KB map fits comfortably even in a 128 K window. But for a genuinely large codebase, even a signatures-only skeleton can exceed the window: so the strategy must never assume the map fits as a single blob. Always reason in **tokens**, and estimate before loading.

---

## 2. The Core Idea: Disk-as-Memory + Tiered JIT Loading

The context window is a **working surface**, not storage. Durable understanding lives on disk in Project Knowledge files and is loaded just-in-time: the same pattern the protocol already uses for knowledge-file indexing, applied recursively to source code.

### Three loading tiers

- **Level 0: Repo Map** (small, kept in context)
  - A directory tree plus a one-line purpose for each directory or module.
  - A few KB even for a codebase of hundreds of MB. This is the always-available navigation surface.

- **Level 1: Module Signature Maps** (loaded on demand, then evicted)
  - For one target area at a time: class, function, route, or resource signatures with implementation bodies stripped out.
  - Loaded when the plan points to that area; dropped once that area's work is done.

- **Level 2: Full File Contents** (transient)
  - Only the handful of files being actively read or edited. Read, act, write back, then drop from context.

### Graceful degradation across window sizes

A smaller window only means **smaller batches and more passes**, never a hard wall. Critically, the tiering applies to the map itself: if the full skeleton is too big, keep only Level 0 resident and load Level 1 module maps one area at a time. Window size changes *how many files per batch*, not *whether the approach works*.

---

## 3. The Four-Phase Workflow

### Phase 1: Map (build or refresh durable understanding on disk)

1. Generate one fixed-shape Level 0 map per repository under `ai/knowledge/`:
   - **Single-repo root**: `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md` when a multi-word slug exceeds six hyphen-separated segments).
   - **Nested multi-repo / architect workspace** (multiple nested `.git` repositories): one top-level workspace overview at `ai/knowledge/codebase-skeleton-map-<workspace>.md` plus one per-repo map mirrored by relative path at `ai/knowledge/codebase-maps/<relative-repo-path>.md` (for example `codebase-maps/docs.md`, `codebase-maps/infrastructure/docs.md`, `codebase-maps/infrastructure/container-images/postgres.md`). This avoids leaf-name collisions and keeps `codebase-maps/` exempt from the 50-file lesson count, six-segment path flattening, and `<3,000`-byte merge rule. Zero separate delta files are stored.
2. Start the file with the canonical `> **Knowledge file.**` header, record `- **Last examined**: YYYY-MM-DD` under `## Context`, and keep the total size within `15,000` bytes under `## Rule or Fix` (`### Directory Map`, `### Build, Test, and CI Entrypoints`, `### Dependencies`), `## Why`, `## Verify`, and `## Caveats` (no commit hashes or changelogs).
3. Include package manifests, build/lint/test commands, and CI/CD definitions (`.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Makefile`, `Dockerfile`, or `None.`) under `### Build, Test, and CI Entrypoints`.
4. Check whether the map is still current before a grilling or a plan reads it. The check is advisory and has two outcomes: fresh or changed. A map is changed when `Last examined` is unreadable, when a commit since that date touches a mapped path, or when the top-level paths or the build and CI files differ from the map. Without git history, newer mapped files count as a change. Calendar age alone never counts. A changed map is never rewritten by the check: the assistant tells you the map may be out of date and asks whether to rebuild it. `"codebase refresh"` (or `"codebase refresh <repo-or-path>"` in a multi-repo workspace), `"refresh codebase map"`, `"examine this codebase"`, and `"codebase examination"` all rebuild the map with a fresh examination that overwrites the map file.
5. Keep read-only mapping and refresh decoupled from refactoring: stop cleanly after Phase 1 and report findings unless you explicitly ask for code changes. If an oversized Level 1 signature dump exceeds `15,000` bytes, store it under `ai/artifacts/` instead of `ai/knowledge/`.
6. Build these maps with the assistant's built-in search, glob, read, and write tools plus read-only `git` queries.

### Phase 2: Plan (decide before touching)

1. Run Phases 2 to 4 only when you direct a refactor or code change. Analyse first: read the map, identify the exact files a refactor would touch, and present that list. Wait for your go-ahead before editing anything.
2. Write findings and the change plan to `ai/plans/` or `ai/artifacts/` before any code change, so they survive context compaction.

### Phase 3: Perform (bounded batches)

1. Process work in bounded batches (a handful of files per pass) sized to the active window, not the whole codebase at once.
2. After each batch, append a short entry to `ai/artifacts/refactor-changelog-<repo>.md` (changed files and any new or broken references) rather than `ai/knowledge/`.
3. Drop Level 2 file contents from context once a batch is committed; reload only what the next batch needs.

### Phase 4: Reconcile (close the loop)

1. Do a reduce pass: using `ai/artifacts/refactor-changelog-<repo>.md` and `### Dependencies`, find dangling references, broken imports, and unupdated dependents, and fix them.
2. Rebuild `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`) with a fresh Phase 1 build so `Last examined`, `### Directory Map`, `### Build, Test, and CI Entrypoints`, and `### Dependencies` reflect the new reality before declaring the work complete.

### Reading the map before grilling and planning

The map is an index. It tells the assistant where to look; every fact comes from the live files, read in full.

1. Before the first grilling question, the assistant reads each file the ticket names and each live file a reference search finds for the same names, paths, keys, and triggers. Each question then cites the file and the fact it rests on. For a rule that keeps a record between runs, it also asks what happens when a run is interrupted, when the rule runs a second time, when the source shrinks, and when the record is old, empty, or absent.
2. It runs the freshness check on an existing map first. When the outcome is changed, it tells you the map may be out of date and asks whether to rebuild it with `"codebase refresh"`. It keeps using the old map as an index while you decide, and it never rewrites the map on its own.
3. When planning a ticket, a missing map is built only for an `M`, `L`, or `XL` ticket that changes code, infrastructure, or protocol files, and the assistant asks once before it creates the file. Otherwise it continues without a map and writes "no map" in the plan's evidence section.
4. Before the first plan review or the user's approval, a closing impact read re-reads every existing file the plan changes, checks that each new file does not exist yet, lists contradictions and missed required updates, and asks you only about those. The assistant then re-reads the whole plan after every later edit.

---

## 4. What This Deliberately Avoids

This workflow stays lightweight. It does **not** introduce:

- Vector databases or embeddings (Chroma, FAISS).
- External code-graph or indexing tools (LlamaIndex, CodeGraph, Repomix, Aider).
- A separate "planner model" vs "performer model" orchestration: in a single IDE assistant these are just two phases of one agent.

The assistant already has built-in search, read, and glob tools, plus the protocol's JIT indexing. That is enough.

> Note: in this repository, `AGENTS.md` is the protocol entry point: **not** a code skeleton map. Do not confuse the two.

---

## 5. Safety Net (reused, not reinvented)

Large refactors are risky, so this module leans on guardrails the workflow already defines:

- **Branch-gating**: functional changes happen on a human-approved feature branch, merged only after approval (`ai-policy-common.md`).
- **TDD**: when the project's Development Workflow mandates it, characterize existing behavior with tests before changing it.
- **Peer review**: treat a completed refactor as a module and run a peer review (say `"peer review"`) before declaring it done.
- **No silent mass edits**: sweeping changes are proposed and approved in batches.

---

## 6. How to Activate

Say `"codebase examination"` or `"examine this codebase"` for a fresh examination (an existing map reports one of two outcomes, fresh or changed), or say `"codebase refresh"` or `"refresh codebase map"` to rebuild an existing `ai/knowledge/codebase-skeleton-map-<repo>.md` file from scratch, overwriting that one file. The policy is loaded on demand (see the `examine-codebase` procedure module in the clone's `ai/procedures/` store): it is not loaded in full at boot time; the shared index records its metadata only.

---

## 7. Worked Example (PHP: mysqli → PDO)

1. **Map**: Build the fixed-shape repo map at `ai/knowledge/codebase-skeleton-map-legacy-shop.md` (with `Last examined` and `### Build, Test, and CI Entrypoints`). Store oversized Level 1 signatures for the data-access modules in `ai/artifacts/`.
2. **Plan**: From the map, identify the 18 files that issue `mysqli_*` calls. Write the migration plan to `ai/plans/`. Pause for approval.
3. **Perform**: Migrate in batches of ~5 files. After each batch, append to `ai/artifacts/refactor-changelog-legacy-shop.md`. Commit per batch on the feature branch.
4. **Reconcile**: Use the changelog + `### Dependencies` to catch callers that passed a `mysqli` connection handle into a shared helper; update them. Refresh `ai/knowledge/codebase-skeleton-map-legacy-shop.md` with a fresh build.
5. **Review**: Run peer review; merge after APPROVED.

At no point is the whole application in context: only the repo map plus the current batch.
