# Why Use a Structured AI Workflow

## Executive Summary

Ad-hoc AI coding feels effortless on Day 1. You describe a feature, watch a working demo appear in minutes, and ship it. By Day 2, that speed turns into guesswork: architectural rules live only in yesterday's chat transcript, new changes silently break old assumptions, and hitting a vendor rate limit leaves you stranded mid-incident.

Simple AI Workflow solves the Day-2 problem without locking you into a platform. Plain Markdown files in `AGENTS.md`, `ai/`, and `design-docs/` keep your project rules, architecture decisions, and current task state on disk beside your code. Any AI assistant you open reads the same trail and follows the same engineering checks.

## Quick Comparison: Day-1 vs. Day-2 Reality

| Dimension | Ad-Hoc "Vibe Coding" | Simple-AI-Workflow |
| --- | --- | --- |
| Requirement capture | Scattered across chat prompts | Structured `vision` -> `PRD` -> `acceptance criteria` |
| Architecture decisions | Implicit in generated files | Explicit `HLD`, `LLD`, and `ADRs` in `design-docs/` |
| Session continuity | Lost on context compaction or new chat | Preserved via `ai/state/context.md`, `ai/state/progress.md`, and handoffs |
| Guardrails before edits | AI edits immediately on prompt | Mandatory **Analyze -> Plan -> Pause** gate |
| Day-2 onboarding | Read code and guess intent | Read `ai/knowledge/`, `ADRs`, and `delivery-ledger.md` in `design-docs/` |
| Quality and regression safety | Manual demo checks ("looks right") | Test-first acceptance criteria and strict peer review reports |
| Model and vendor portability | Trapped in one assistant's session memory | Plain Markdown state in `AGENTS.md`, `ai/state/`, and `design-docs/` |

## Why Day-1 Demos Feel Effortless

If you only judge an AI assistant by Day-1 greenfield work, process looks like dead weight. Four tailwinds flatter ad-hoc prompting at the start of a project:

1. **Implicit scaffolding**: Framework generators, starter templates, and ORMs wire up routing, auth boilerplate, and database connections automatically. The AI looks smarter because the framework is carrying half the architecture.
2. **Happy-path training data**: Public repositories contain thousands of greenfield CRUD apps, standard dashboards, and clean API demos. An assistant reproduces those familiar patterns cleanly on the first pass.
3. **Small initial blast radius**: When a codebase has ten files and zero downstream consumers, there are no hidden invariants, shared schemas, or legacy jobs to break.
4. **Demo quality bars**: Day-1 acceptance asks "does the happy path work once on screen?" It rarely tests error recovery, concurrency, edge cases, or operational runbooks.

## What Breaks on Day 2

Once real users, external integrations, and multiple coding sessions enter the picture, ad-hoc prompting starts failing in five predictable ways:

1. **Lost architectural intent**: Why does a service avoid distributed locks? Why does a queue retry three times before dead-lettering? Without `design-docs/` and `ai/knowledge/`, those decisions stay trapped in expired chat tabs.
2. **Silent regressions**: An assistant that jumps straight to editing files misses assumptions outside the file it opened.
   - **Example**: Suppose a billing app processes invoices and you ask the AI to add partial invoice payments (`webhook-on-full-balance`). Without reading your ADRs and system invariants first, the AI updates the invoice schema and triggers the webhook only when the remaining balance hits zero. Nothing crashes in unit tests. In production, a nightly accounting sync expects binary `PAID`/`UNPAID` invoice states and silently skips partial settlements until month-end reconciliation fails.
   - **How the workflow catches it**: The mandatory **Analyze -> Plan -> Pause** gate forces the assistant to inspect callers, downstream jobs, and `design-docs/` before touching code, flagging the binary `PAID`/`UNPAID` assumption while the change is still a plan line.
3. **Context rot**: Long sessions fill the context window with stack traces, file dumps, and revised instructions. Attention degrades, and earlier rules get pushed out during compaction.
4. **Multi-session friction**: Starting a fresh session or handing work to a teammate requires re-explaining constraints from scratch, wasting time and inviting drift.
5. **Model-capability fragility**: Swapping models, changing prompt phrasing, or hitting a quiet model update alters what the assistant remembers to check unless explicit procedures enforce the steps.

## Escaping Single-Vendor and Rate-Limit Lock-In

Most developers notice vendor lock-in only during an outage or a deadline crunch:

- You hit a **5-hour rolling cap** right in the middle of debugging a production issue.
- You exhaust a **weekly usage limit** two days before a release.
- Your primary provider has a **regional outage** or degraded latency while a hotfix is waiting.

When session history, pending tasks, and design decisions live inside one vendor's chat memory, switching tools means starting over. You spend your emergency rebuilding context from git diffs and memory.

Simple AI Workflow treats the LLM as a swappable engine. The model is rented; your memory and rules are yours. Because the protocol lives in plain repository files (`AGENTS.md`, `ai/state/*.md`, `ai/knowledge/`, and `design-docs/`), you can pause mid-task, run `"checkpoint"`, open another assistant or model, run `"load context using AGENTS.md protocol"`, and continue from the exact same next step.

## When Ad-Hoc Is Enough vs. When Structure Pays Off

Structured workflows are not meant for every prompt. Use the right weight for the job:

- **Ad-hoc prompting is enough** for throwaway scripts, one-off data conversions, syntax lookups, regex checks, and isolated exploratory spikes you plan to delete after testing.
- **Structure pays off immediately** for multi-session applications, production services, external API or accounting integrations, compliance-bound projects, and repositories shared across engineers or assistants.

If you want to try the workflow on a real codebase, start with [Setup](setup.md) or read the [Workflow guide](workflow-guide.md) and [README](../README.md).
