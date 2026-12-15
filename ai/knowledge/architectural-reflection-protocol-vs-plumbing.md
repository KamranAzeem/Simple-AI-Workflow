> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.

# Protocol Over Plumbing

## Context

A policy-driven bootstrap turns AI chat into governance as code. The protocol is a set of declarative markdown files. It has no orchestration framework, no background process, and no brittle API. The trade-off is a few hundred startup tokens for thousands saved in correction, hallucinations, and inconsistent behavior.

## Rule or Fix

- Keep the protocol as plain markdown files.
- Judge each rule, ticket, and example of the shared protocol from an end user's need on any type of project, not from this repository's own habits or costs.
- Draw each example in a question from an end-user project, such as an API service, not from the protocol files.
- Write a protocol rule without an OS-specific command. Say what to check, and let the AI use a built-in tool or the active shell's own command, because end users run on any OS.
- Before adding a rule, check two things: whether the model already does it by default, and whether a real failure shows it does not. Close the ticket when both answers are no, because the rule would be ceremony.
- Load only the policies the project needs.
- Keep policy files short and mandatory.
- Keep lessons in the knowledge stores.
- Use the intent gate and the plan approval to hold the AI to the task.
- Index knowledge by filename and load it on demand.

## Why

- Plain files stay transparent and portable.
- The policies and plan standards ship to every end-user project, and the product promise is that any model tier works safely, so a rule argued only from this repository's cost can fail the people it serves.
- A small loaded set saves startup tokens.
- The token ROI is high: the rules force safety, compliance, and architectural correctness by design.
- A separate knowledge store keeps the rules short.
- The intent gate and the plan approval prevent unrequested work.
- Filename indexing keeps the active context small.
- The protocol is version-controlled, portable, and audit-ready.

## Verify

- Confirm the project runs from `AGENTS.md` and policy files.
- Confirm the active policy set matches the project.
- Confirm the knowledge files are indexed, not loaded in full at boot.
- Confirm an inquiry stops before implementation.
- Confirm a grilling question names the end-user case first and this repository only as evidence.
- Confirm no new rule names a command that exists on one OS only.

## Caveats

- A larger policy set raises startup context.
- A deep framework adds coupling and failure modes.
- The trade-off is deliberate: a small startup cost buys consistent behavior.
