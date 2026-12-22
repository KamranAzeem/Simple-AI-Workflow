# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Housekeeping

Govern on-demand inspection and approval-gated cleanup of working files under the project `ai/` directory.

## Triggers

- housekeeping standards

## Loading

- Mode: trigger

## Scope

- Apply this policy only to on-demand housekeeping runs under the project `ai/` directory.
- Exclude `ai/state/`, `ai/knowledge/`, `ai/secrets/`, `ai/policies/`, `ai/procedures/`, and `ai/skills/` from every housekeeping run.
- Leave `ai/secrets/` completely untouched when it exists; never read, scan, index, list, write, or enter it.
- Treat `ai/daily-checkpoints/` as inspect-and-report-only and never delete a daily checkpoint file because it is the append-only archive.
- Protect `ai/shared/coordination.md` from deletion; report it only if it is stale or malformed.
- Inspect every other directory and file under project `ai/`, including `ai/artifacts/`, `ai/plans/`, `ai/notes/`, `ai/code-review-reports/`, `ai/shared/handoffs/`, and `ai/issues/`.
- Exclude everything outside the project `ai/` directory.

## Cleanup Criteria

- Read the optional `**Housekeeping Age Days**` key under `## AI Workflow Configuration` in `ai-customization.md`, and default to `30` days when absent.
- Treat file age at or above that threshold as an inspection signal, never as a standalone deletion reason.
- Require cited usefulness evidence for every deletion candidate.
- Classify each candidate under one of these six categories:
  - `outdated`: references removed code, renamed paths, or retired decisions.
  - `consumed`: already captured in Project Knowledge or User Knowledge.
  - `implemented`: describes a plan, note, or proposal whose change already landed on trunk or in a closed ticket.
  - `superseded`: replaced by a newer file, plan, or decision.
  - `wrong`: contradicts live files, active rules, or verified state.
  - `garbage`: scratch, empty, duplicate, or dead temporary content.
- Write `not verified` whenever a source needed to classify a file cannot be reached or read.
- Flag candidates under `ai/issues/closed/` with an explicit archive-impact warning before requesting approval.

## Approval and Safety

- Always present a complete report grouped by category before deleting any file.
- Include each candidate's path, byte size, age in days, category, and cited evidence in the report.
- Offer `backup ai` before any deletion step runs.
- Require explicit user approval for each group or explicit path list before deleting any file.
- Never delete a file based on AI judgment alone.
- Record every deleted path and its category in today's daily checkpoint.
- Preserve every file when a user declines, skips, or leaves a group unapproved.

## Cost Warning

- Warn the user at the start of every run that housekeeping reads many files and consumes substantial tokens and time.
- Recommend running housekeeping during off-focus maintenance time on a lower-cost model.

## References

- `ai-policy-common.md` (`## Universal Operational Guardrails`, `## State File Ownership Protocol`).
- `PROCEDURE HOUSEKEEPING`, `PROCEDURE CREATE-BACKUP`, and `PROCEDURE WRITE-CHECKPOINT`.

<!-- AI-ASSISTANT: READ-ONLY END -->
