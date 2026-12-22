# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Documentation

Govern structure, classification, and evidence rules for workload documentation and short operational guides.

## Triggers

- documentation standards
- workload documentation
- write a how-to
- write a tutorial
- write a runbook
- reference documentation
- write an explanation

## Loading

- Mode: trigger

## Scope

- Apply this policy to documentation for an existing workload, capability transfer, tutorial, how-to, runbook, reference document, or explanation document.
- Define `workload document` as documentation covering a complete deployed workload, service, platform, or capability transfer.
- Define `short guide` as a how-to, runbook, or short operational note covering one task.
- Keep design documents (`vision`, `prd`, `hld`, `lld`, `risk-and-gap-analysis`, `delivery-ledger`, `adr-<nnn>-<short>`) under `ai-policy-design-docs.md` and leave that policy unchanged.
- Keep knowledge articles under `ai-policy-knowledge.md` and leave that policy unchanged.
- Do not adopt arc42 for this policy.
- Apply `ai-policy-common.md` (`## Markdown Output`, `### Humanized Output`, `## Investigation Contract`) to every document.

## Document Classification and Level Selection

- Classify every documentation request under Diátaxis as one of `tutorial`, `how-to`, `reference`, or `explanation`.
- State both the Diátaxis type and the chosen level (`workload document` or `short guide`) before drafting any text.
- Ask the user when the Diátaxis type or the document level is unclear.
- Follow these shape rules for the four Diátaxis types:
  - `tutorial`: write a guided, step-by-step learning exercise that builds a working result for a beginner.
  - `how-to`: write goal-oriented steps that solve one concrete operational or engineering task.
  - `reference`: write structured, accurate factual descriptions for lookup without narrative filler.
  - `explanation`: write conceptual discussion of architecture, design trade-offs, and background context.

## Workload Document Structure

- Place an overview first, naming the purpose, owner, environments, criticality, primary reader, data-flow diagram, and dependencies.
- Match the depth and evidence of every section to the named primary reader.
- Include all five Well-Architected pillar sections after the overview:
  - `Reliability`: cover targets (`SLO`, `RTO`, `RPO`), failure modes, and recovery.
  - `Security`: cover identity, network isolation, secrets, data protection, and governance.
  - `Cost Optimization`: cover SKUs, rationale, scaling drivers, budgets, and disabled components.
  - `Operational Excellence`: cover IaC, pipeline approvals, monitoring, alerts, runbooks, safe changes, and rollback.
  - `Performance Efficiency`: cover sizing, scaling rules, known limits, and quotas.
- Include these four required parts inside every pillar section:
  - `Requirement`: state what the pillar demands for this workload.
  - `Design decision`: state what was built, the trade-off, and the rejected alternative.
  - `Evidence`: cite a verifiable source such as an IaC file, live query, or log, or write `not verified`.
  - `Gap or risk`: state what does not meet the target yet and name an owner.
- End every workload document with an operations and change guide containing runbooks, access and PIM requirements, contacts, and a safe-change procedure.

## Short Guide Structure

- Use this fixed order for every `short guide` (`how-to`, `runbook`, or operational note):
  - `Goal`: state the single outcome the reader achieves.
  - `Prerequisites`: list required access, tools, and prior state.
  - `Steps`: write numbered steps with one clear action per step.
  - `Verify`: show how to confirm the task succeeded.
  - `Undo`: show how to revert or clean up the change.
  - `Known problems`: list common failure modes and their fixes.
- Do not add Well-Architected pillar sections to a `short guide`.

## Evidence Rules

- Cite a checkable source for every claim under `Evidence`.
- Write `not verified` whenever no verifiable source exists or can be checked.
- Record a gap with a named owner under `Gap or risk` whenever `Evidence` states `not verified`.
- Never fabricate metrics, URLs, resource names, or verification results.

## References

- `ai-policy-common.md` (`## Markdown Output`, `### Humanized Output`, `## Investigation Contract`).
- `ai-policy-design-docs.md`.
- `ai-policy-knowledge.md`.
- `ai-policy-meta.md`.

<!-- AI-ASSISTANT: READ-ONLY END -->
