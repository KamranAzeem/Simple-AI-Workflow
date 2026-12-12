# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Knowledge

Govern the knowledge stores and the knowledge file standards.

## Triggers

- knowledge file standards

## Loading

- Mode: trigger

## Scope

- Apply this policy to the **User AI Knowledge Directory** and the **Project AI Knowledge Directory**, and to every knowledge file in either store.
- Treat the configured team store as a third scope owned by `ai-policy-team-knowledge.md`.
- This policy owns the user and project protocols, the ticket file scope, the file standards, the lookup, the retirement, the header literal, and the repair conservation contract.
- The common policy keeps the settings full load and the boot index invariant.

## User Knowledge Protocol

- **Bootstrapping & Load Context: Knowledge (JIT Index)**: Files in the **User AI Knowledge Directory** are indexed at boot, not read in full. Indexing records filenames, paths, and apparent technical domains; a file is read in full only when a task needs it. The filename is the JIT lookup key; apply the naming, split, and lookup rules in `## Knowledge File Standards`; accept the one-file lookup trade-off. This mirrors the Project Knowledge Protocol; Token Rationing governs both.
- **Store size**: apply the 50-file review threshold in `## Knowledge File Standards`.
- **Content Integrity**: The agent MUST NOT modify files within the **User AI Directory** unless explicitly instructed by the user. The explicit `repair knowledge files` trigger is that instruction for the user repair; accept the old scope word as a v7.7.x alias in the repair scope word. The repair asks no further question.
- **Normalization**: Treat User Knowledge files as "lessons learned" to inform problem-solving, not as authoritative codebase logic.
- **What belongs here**: only genuinely cross-project, reusable lessons (a tool's behavior, a pattern that generalizes, a portable fix). Project-specific material belongs in Project Knowledge. The checkpoint's capture step collects these; the user step promotes them and confirms "nothing to add" when none qualify.
- **Format**: Apply `## Knowledge File Standards` to every user knowledge file.

## Project Knowledge Protocol

- **Bootstrapping & Load Context**: Upon session initiation or when executing "load context" commands, the agent MUST index all files in the **Project AI Knowledge Directory** as defined in the knowledge loading step of the load-context procedure module. Indexing means recording filenames, paths, and apparent technical domains: **DO NOT** read the full content of any Project Knowledge file at boot time. Full content is loaded on demand when an active task explicitly requires that specific knowledge. This indexing step is mandatory and must not be merged with the settings and state loading step.
- **Bounded staleness**: Flag a User Knowledge or Project Knowledge file at boot when its indexed domain matches an active expertise domain and its age exceeds 90 days. Use metadata only for age: the commit date for tracked files when `git` is available, or the modified time otherwise. Report flagged files, one line each. The flag is advisory. At task start, re-check the index against the task's keywords. Verify a flagged file against current state and policies when a task loads it. Never read a User Knowledge or Project Knowledge file at boot for staleness. The checkpoint's housekeeping step reuses this same flag, report-only.
- **Precedence**: Project Knowledge takes precedence over Team Knowledge, which takes precedence over User Knowledge, when there is a conflict. Project Knowledge is scoped to the project's architecture, decisions, and constraints; the team policy owns the team store.
- **Content Integrity**: The agent MUST update Project Knowledge files during checkpoints (see the checkpoint knowledge update steps in the write-checkpoint procedure module) to capture new decisions, resolved issues, and technical findings. The explicit `repair knowledge files` trigger is the approval for that repair's merges, trims, restructures, backups, and removals; the repair asks no further question. The agent MUST NOT delete or restructure Project Knowledge files otherwise.
- **Store size, lookup, and retirement**: apply the 50-file review threshold, the task-to-filename lookup, and the retirement rules in `## Knowledge File Standards`.
- **Normalization**: Treat Project Knowledge as **authoritative** for this project's context: it reflects actual decisions made, not general advice. This differs from User Knowledge which is treated as "lessons learned."
- **Format**: Apply `## Knowledge File Standards` to every project knowledge file.

### Ticket File Scope

Files under a `tickets/` subdirectory of the **Project AI Knowledge Directory** represent the status exchange that flows through the customer ticket system (Jira, etc.). They contain:

- Decisions and outcomes communicated through the ticket
- Blockers raised and resolved, as visible to the customer
- References to PRs, builds, and key identifiers as they appear in ticket comments
- Closing conditions and final status

They do NOT contain:

- Technical investigation notes, CLI output, or diagnostic data
- Step-by-step runbooks or command sequences
- AI model handover notes or session diary entries
- Any content not directly shared with or by the customer through the ticket

All such content belongs in named project knowledge files. When creating or updating a ticket file, apply this boundary strictly. Existing content that violates it must be migrated to the appropriate knowledge file, not left in place.

### Ticket Shadow Shape

- Designate the fenced block below as a normative literal artifact.
- Use this shape for every file under `tickets/` in the **Project AI Knowledge Directory**.

```markdown
Tracker-State: Open | In-Progress | Done
URL: <external tracker URL or empty>

# Ticket <ID>: <Summary>

## Context

- <customer-visible problem or request>

## Decisions and Outcomes

- <decision or outcome communicated through the ticket>

## Blockers

- <blocker raised or resolved, or None.>

## References

- <PR, build, or key identifier visible in ticket comments, or None.>

## Closing Conditions

- <closing condition and final status>
```

## Knowledge File Standards

- Apply this section to every knowledge file in the **User AI Knowledge Directory** and the **Project AI Knowledge Directory**.
- Exempt `issue-template.md` from this section.
- Exempt files under `tickets/` from the `> **Knowledge file.**` header and the `## Rule or Fix`, `## Why`, and `## Verify` sections; apply `### Ticket Shadow Shape` instead.
- Exempt a design document under `ai/knowledge/` from this section; the design-docs contract owns it.
- Exempt `ai/knowledge/codebase-maps/` from the 50-file lesson-store threshold count and the six-segment full-path flattening rule so nested repositories keep concise leaf filenames mirrored by relative path.
- Exempt `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` from the `3,000`-byte merge rule so compact per-repository maps never merge into neighbors.
- Use one descriptive H1 per knowledge file.
- Include `## Context`, `## Rule or Fix`, `## Why`, and `## Verify`.
- Include `## Caveats` only when a limitation exists.
- Use `## Rule or Fix` for a checklist.
- Write short sentences and flat bullets.
- Do not use tables.
- Convert every table row to a flat bullet and preserve a row that has no home.
- Do not nest bullets deeper than one level.
- Do not write a specific commit hash, branch name, checkpoint date or title, diary date or title, or state-file path.
- Write a domain term such as commit, branch, or checkpoint only when the lesson requires it; the ban targets session bookkeeping.
- Keep the file self-standing: include the facts, rules, reasons, and checks it needs.
- Do not point at another knowledge file, code file, doc, policy, artifact, backup, or state file.
- Treat a domain command, a system path, or a path that a checklist step writes or edits as content, not a cross-file pointer.
- Do not write a raw secret.
- Do not write an identifying name in a user knowledge file.
- Keep an identifying name in a project knowledge file outside git; a tracked knowledge file follows the commit guardrail.
- Define an identifying name as a person, client, employer, or customer; a technology vendor or product name is content.
- Use 10,000 bytes as a soft target; never let it override completeness.
- Review a file at 15,000 bytes with the automatic cleanup in `PROCEDURE REPAIR-KNOWLEDGE-FILES`.
- Completeness means every reusable rule, fix, reason, check, identifier, and example; it does not mean every observation.
- Delete incident narrative, rehearsal logs, timelines, and per-ticket evidence once the reusable rule is written.
- Name a knowledge file for the task it answers: `<tool-or-domain>-<task>`, lowercase, hyphenated, six or fewer hyphen-separated segments, with no ticket ID, date, or incident name. Count each hyphen-separated segment as one word. The filename is the only index.
- Split a file only by task topic. Do not split by ticket, incident, date, phase, or environment.
- Merge a file under 3,000 bytes into its nearest topic file.
- Use 50 knowledge files per store as a review threshold. The checkpoint reports the count; at 50 or more, it recommends a repair. A new topic is never blocked.
- Split a file over 15,000 bytes after cleanup by task topic. Keep a checklist in one file and report a file that cannot be split.
- Store a cross-project lesson in the user store and its project-specific application in the project store; do not duplicate the same lesson in both. Keep the project store authoritative on a conflict.
- Put a per-PR or per-ticket review finding into one topic rules file; do not keep it as its own knowledge file.
- Keep a generated inventory or deliverable in the project artifacts area or a design document; it is not a knowledge file.
- Check the header before writing a knowledge file; see `### Knowledge File Header`.
- Stop the write and tell the user to run `repair knowledge files` when the header is missing or does not match.

### Knowledge Lookup

- At task start, match the task's tool and domain to the indexed filenames of both stores.
- Read every matching file in full before acting.
- Search the user store with the built-in search when it can reach the path; otherwise use the runner's listing and search forms with absolute paths (ladder bullet 9), skipping hidden, `tmp`, and archive entries.

### Knowledge Retirement

- Delete a ticket file when the ticket is Done in the live tracker, checked live.
- Delete an executed plan once its reusable content is in a knowledge file.
- Delete finished investigation evidence from the project artifacts area after writing its rules and findings to a knowledge file.
- The checkpoint reports these candidates; only the repair deletes.

### Knowledge File Header

- Treat the block below as a normative literal artifact.
- Copy the block verbatim as the first content before the H1.
- Add one blank line after the block.
- Replace a missing or edited block only through `repair knowledge files`.
- Do not edit the block by hand.

```markdown
> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.
```

### Knowledge Repair Conservation Contract

- Treat every old file as a set of atomic items: fact, rule or decision, why, caveat, verification step, identifier, and example.
- Build one manifest in memory before any write.
- Record one row per old item with old ID, old location, new location, disposition, and a one-line reason.
- Set the disposition to `kept`, `merged`, `trimmed`, `removed as defined garbage`, `removed as incident evidence`, `preserved ambiguous`, or `aborted unchanged`.
- Stop a file with an item that has no disposition and leave it unchanged.
- Audit the old file read-only first.
- Define garbage as recording or learned dates, commit hashes, branch names, checkpoint and diary references, state-file paths, artifact and backup pointers, cross-file pointers (except a path a checklist step writes or edits), table markup, and duplicates.
- Preserve every fact, rule, why, caveat, verification, identifier, and example that is not garbage.
- Preserve an ambiguous content item and report it.
- Treat a cross-file pointer as never ambiguous: resolve the fact into the file, or abort the file unchanged and report.
- Merge a duplicate into the survivor with no pointer.
- Do not keep evidence in an artifact or move a long analysis to an artifact.
- Convert every table row to a flat bullet; preserve a row that has no home and report it.
- Add no new claim; report a correction.
- Run an independent review of the old and new files and require an `APPROVED` verdict.
- Apply the blocking review gate in `ai-policy-code-review.md`.
- Fix every finding on `CHANGES REQUESTED`.
- Re-review under the `## Loop Cap` in `ai-policy-code-review.md`.
- Leave the old file unchanged when it cannot pass without content loss or the loop cap is reached.
- Report each file left unchanged.
- Require no human approval beyond the trigger; the `repair knowledge files` trigger is the approval.
- Replace a file only after verification and an `APPROVED` review.
- Delete the temporary candidate after replacement or abort.
- Copy the full old project file to `ai/artifacts/knowledge-repair-<date>/project/` and the full old user file to `<User AI Directory>/knowledge-repair-backups/<date>/user/` before the first change.
- Treat `<User AI Directory>/knowledge-repair-backups/` as a documented exception to the four-store rule.
- Write the manifest to `ai/artifacts/knowledge-repair-<date>/manifest.md` as a single-run conservation receipt with zero delta files.
- Pre-scan each file in the selected store with read-only metadata and pattern checks before reading full bodies.
- Treat a non-exempt file as compliant when line 1 matches the canonical header, required sections (`Context`, `Rule or Fix`, `Why`, `Verify`) exist, size is 3,000 to 15,000 bytes, filename has six or fewer hyphenated segments, table lines are absent, and bookkeeping or pointer markers are absent.
- Treat exempted `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` maps as compliant under the same checks without requiring the 3,000-byte floor.
- Skip compliant files in place with no full read, backup copy, candidate rewrite, item manifest row, or peer review, and record `Skipped compliant: <N>` in the single-run manifest.
- Restrict the full audit, backup, candidate rewrite, and peer review to non-compliant files, merge or split candidates (including `<3,000`-byte files or stores at 50 or more countable files), Done `tickets/` shadows, executed plans, finished artifacts, or explicit `<file-or-topic>` targets.
- Audit all files in full only when the user passes `deep` after the trigger.
- Limit dangling-pointer scans across settings, issues, handoffs, and ticket files to filenames renamed, merged, or deleted in the current run.
- Restore the backup on failure.
- Never let the 10,000-byte target override completeness.
- Keep a file over 15,000 bytes after cleanup as one file and report it.
- Remove a specific commit hash, branch name, checkpoint date or title, diary date or title, or state-file path as session bookkeeping.
- Keep the substantive evidence in the file; do not point at an artifact.
- Split a file by task topic only; never by ticket, incident, date, phase, or environment.
- Merge a file under 3,000 bytes into its nearest topic file, excluding `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md`.
- Keep each store at the 50-file review threshold, excluding `tickets/`, `codebase-maps/`, and `issue-template.md`; the repair reports a remaining overage.
- Delete incident evidence under the `removed as incident evidence` disposition once the reusable rule is written.
- Search the settings, issues, handoffs, and ticket files for pointers to filenames renamed, merged, or deleted in the current run; update project-owned pointers and report a user-space settings pointer.
- Keep a checklist in one file.
- Remove a raw secret in both stores.
- Keep an identifying name in a project file; remove it from a user file.
- Record the manifest, project backup, and user backup paths in the checkpoint and diary.

### Knowledge Repair Manifest Template

- Designate the fenced block below as a normative literal artifact.
- Write `ai/artifacts/knowledge-repair-<date>/manifest.md` as a one-run audit receipt in this flat-bullet shape without markdown tables or separate delta files.

```markdown
# Knowledge Repair Manifest YYYY-MM-DD

- Store: project | user | both
- Counts: <before> -> <after> files
- Backups: <project backup path>; <user backup path or none>
- Skipped compliant: <count or none>

## Items

- `<old-id>` | `<old-location>` -> `<new-location or none>` | <kept|merged|trimmed|removed as defined garbage|removed as incident evidence|preserved ambiguous|aborted unchanged> | <one-line reason>
```

## References

- `ai-policy-common.md` (`## Knowledge Invariant`).
- `ai-policy-team-knowledge.md` (third scope).
- `PROCEDURE LOAD-CONTEXT`, `PROCEDURE WRITE-CHECKPOINT`, and `PROCEDURE REPAIR-KNOWLEDGE-FILES`.

<!-- AI-ASSISTANT: READ-ONLY END -->
