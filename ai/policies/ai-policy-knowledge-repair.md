# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Knowledge Repair

Govern the batch rules, the pass memory, the conservation contract, and the manifest of `repair knowledge files`.

## Loading

- Mode: procedure
- Load in: repair-knowledge-files

## Scope

- Apply this policy to every run of PROCEDURE REPAIR-KNOWLEDGE-FILES.
- This policy owns the batch rules, the pass memory, the pre-scan, the conservation contract, and the manifest template.
- The knowledge policy owns the knowledge file standards, the lookup, the retirement rules, and the header literal.
- Apply `## Knowledge File Standards` in the knowledge policy to every eligible file a run reads or writes.

## Terms

- Define a countable file as a knowledge file that counts toward the 50-file review threshold, which excludes `tickets/`, `codebase-maps/`, and `issue-template.md`.
- Define an eligible file as a file that `## Knowledge File Standards` applies to.
- Exclude `issue-template.md`, files under `tickets/`, and design documents from the eligible files.
- Include codebase maps in the eligible files.
- Define a pass as one sweep in the mode `full` that reads every eligible file of a store once.
- Define the pool as the eligible files that a run may take its batch from.
- Define the batch as the files that a run repairs, taken from the pool.
- Define a listed file as a file that the `## Files` section of a complete `full` manifest of the current pass names.
- Define the current pass as the complete `full` manifests of the store after the newest one whose `Remaining` is `none`.
- Define the skip set as the files whose most recent `## Files` outcome, across the store's complete manifests, is `aborted unchanged` or `cannot be split`.

## Batch Rules

- Handle one store per run: the project store or the user store.
- Run `both` as the project run followed by the user run, each with its own folder and manifest.
- Select the mode `named` when the user names a `<file-or-topic>` target.
- Select the mode `full` in every other case when the store has 50 or more countable files, when the user passes `deep`, or when the store's newest complete `full` manifest has a `Remaining` value other than `none`.
- Select the mode `failing` in every remaining case.
- Keep the mode `full` until an unfinished pass ends, even when merges bring the store below 50 files.
- Start a fresh `full` pass after a finished pass only while the store has 50 or more countable files or the user passes `deep`.
- Take the pool in the mode `failing` from the eligible files that the pre-scan flags.
- Take the pool in the mode `full` from the eligible files that the current pass has not listed.
- Take the pool in the mode `named` from the named files.
- Remove the skip set from the pool in every mode except `named`.
- Take the batch from the pool: the files that the pre-scan flags first, then the rest in filename order.
- Repair at most five files per store per run, in every mode.
- Read every batch file in full in the mode `full`, even when the pre-scan marks it compliant.
- Run the retirement candidates in the same run before the batch.
- Apply `### Knowledge Retirement` in the knowledge policy to each retirement candidate.
- Check each ticket shadow against the live tracker before deleting it.
- Give each retirement a manifest row, a backup copy, and a place in the review.
- Do not count a retirement against the five files.
- Change only batch files and files the run creates, apart from the two exceptions below.
- Allow the first exception for retirement deletions.
- Allow the second exception for updates to project-owned pointers to filenames this run changes.
- Give each exception a manifest row, a backup copy, and a place in the review.
- Skip a merge or move that would change any other existing file.
- Record the skipped file with the outcome `aborted unchanged` and the reason, so the skip set holds it until the user names it with its merge partner.
- Merge a file under 3,000 bytes only into a batch file or a new file.

## Pass Memory

- Treat the manifests of the store under `<User AI Backups Directory>/<project-prefix>/knowledge-repair-*/` (for the project store) or `<User AI Backups Directory>/user-store/knowledge-repair-*/` (for the user store) as the only memory between runs.
- Ignore a manifest that has no `Mode` line, because it predates this policy.
- Count only a manifest with `Status: complete` as pass memory or skip-set evidence.
- List each file that a run creates with the outcome `repaired`.
- Let a later complete manifest override an earlier outcome, so a successful retry removes a file from the skip set.
- Write `Remaining` as the number of files left in the pool after the batch, or `none` when no file is left.
- Report `pass complete` when a `full` run writes `Remaining: none`.
- Write a manifest with `Status: complete` and `Remaining: none` when the pool of a `full` run is empty at the start.
- Give that manifest no batch rows and keep any retirement rows in it.
- Never start or end a pass from a `failing` run or a `named` run.
- Report the waiting paths and the skipped paths per store at the end of each run.

## Write Order and Recovery

- Build the manifest in memory for the retirements and the batch before any write.
- Record every split, merge, and rename destination in the in-memory manifest once the candidates exist.
- Name the project run folder `<User AI Backups Directory>/<project-prefix>/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/`, using the same `<project-prefix>` that `PROCEDURE CREATE-BACKUP` builds.
- Name the user run folder `<User AI Backups Directory>/user-store/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/`.
- Store `manifest.md`, backup copies (`project/` or `user/`), and temporary candidate files (`candidates/`) inside that run folder.
- Never write repair manifests, backups, or temporary candidates under project `ai/artifacts/`.
- Never overwrite an existing run folder; stop and report instead.
- Copy the backups of the batch files and the retirement candidates before the first candidate is written.
- Copy the backup of each pointer file that the pointer scan finds before the first change to it.
- Write the candidates to `candidates/` inside the run folder.
- Review the candidates before any change to a real file.
- Write the manifest with `Status: in progress` before the first change to a real file.
- List every file the run will change, delete, or update in that manifest with the outcome `planned`.
- List every file the run will create in that manifest with the outcome `planned new`.
- Apply the changes one file at a time, replacing each file whole.
- Delete each batch source file that a merge, split, or rename replaces and that no final output reuses as its path, after its new files are installed.
- Write the final manifest with the real outcomes and `Status: complete` under a temporary name.
- Rename the temporary manifest to `manifest.md`.
- Find any manifest of the store with `Status: in progress` under `<User AI Backups Directory>/<project-prefix>/knowledge-repair-*/` (project store) or `<User AI Backups Directory>/user-store/knowledge-repair-*/` (user store) at the start of a run.
- Restore every `planned` file from that manifest's backup folders.
- Remove every `planned new` file that manifest lists.
- Rewrite that manifest with `Status: restored`.
- Report the restore before selecting a batch.
- Never count a manifest with `Status: restored` as pass memory or skip-set evidence.
- Use only the store's own `<project-prefix>/` or `user-store/` folder inside **User AI Backups Directory** under the repair-procedure exception in `AGENTS.md`.

## Pre-Scan

- Pre-scan each file in the selected store with read-only metadata and pattern checks before reading full bodies.
- Treat a non-exempt file as compliant when line 1 matches the header literal in `### Knowledge File Header` of the knowledge policy, the heading shape holds, size is 3,000 to 15,000 bytes, the filename has six or fewer hyphenated segments, table lines are absent, and bookkeeping or pointer markers are absent.
- Define the heading shape as exactly one H1 in the file, placed right after the header block, and each of `## Context`, `## Rule or Fix`, `## Why`, and `## Verify` exactly once in that order.
- Allow extra sections apart from the bookkeeping markers that the pre-scan flags.
- Allow no bullet nested deeper than one level.
- Count headings and bullets outside fenced code blocks only.
- Anchor the heading shape on the end of the header block, not on a line number.
- Treat exempted `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` maps as compliant under the same checks without requiring the 3,000-byte floor.
- Skip compliant files in place in the mode `failing`, with no full read, backup copy, candidate rewrite, item manifest row, or peer review.
- Record `Skipped compliant: <N>` in the manifest.
- Restrict the full audit, backup, candidate rewrite, and peer review to the batch, the retirement candidates, and the pointer updates.
- Limit dangling-pointer scans across settings, issues, handoffs, and ticket files to filenames renamed, merged, or deleted in the current run.

## Knowledge Repair Conservation Contract

- Treat every old file as a set of atomic items: fact, rule or decision, why, caveat, verification step, identifier, and example.
- Build one manifest in memory before any write.
- Record one row per old item with old ID, old location, new location, disposition, and a one-line reason.
- Set the disposition to `kept`, `merged`, `trimmed`, `removed as defined garbage`, `removed as incident evidence`, `preserved ambiguous`, `aborted unchanged`, or `cannot be split`.
- Leave a file with an item that has no disposition unchanged.
- Audit the old file read-only first.
- Define garbage as recording or learned dates, commit hashes, branch names, checkpoint and diary references, state-file paths, artifact and backup pointers, cross-file pointers (except a path a checklist step writes or edits), table markup, and duplicates.
- Preserve every fact, rule, why, caveat, verification, identifier, and example that is not garbage.
- Preserve an ambiguous content item.
- Report each ambiguous content item.
- Treat a cross-file pointer as never ambiguous.
- Resolve the fact of a cross-file pointer into the file.
- Abort the file unchanged when the fact cannot be resolved into the file.
- Merge a duplicate into the survivor with no pointer.
- Do not keep evidence in an artifact.
- Do not move a long analysis to an artifact.
- Convert every table row to a flat bullet.
- Preserve a table row that has no home.
- Report each preserved table row.
- Add no new claim.
- Report each correction.
- Run an independent review of the old and new files.
- Require an `APPROVED` verdict.
- Limit the review to the old and new pair of every batch file, the retirement rows, the pointer updates, the manifest, and the rename search.
- Apply the blocking review gate in `ai-policy-code-review.md`.
- Fix every blocking finding on `CHANGES REQUESTED`.
- Re-review under the `## Loop Cap` in `ai-policy-code-review.md`.
- Leave the old file unchanged when it cannot pass without content loss or the loop cap is reached.
- Report each file left unchanged.
- Treat the `repair knowledge files` trigger as the full approval for a run.
- Ask no question before a run.
- Replace a file only after verification and an `APPROVED` review.
- Delete the temporary candidate after replacement or abort.
- Copy the full old project file to `<User AI Backups Directory>/<project-prefix>/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/project/` before the first change to it.
- Copy the full old user file to `<User AI Backups Directory>/user-store/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/user/` before the first change to it.
- Restore the backup on failure.
- Never let the 10,000-byte target override completeness.
- Keep a file as one file when a topic split is not possible after cleanup.
- Record that file as `cannot be split` when it stays over 15,000 bytes.
- Report each `cannot be split` file.
- Remove a specific commit hash, branch name, checkpoint date or title, diary date or title, or state-file path as session bookkeeping.
- Keep the substantive evidence in the file.
- Do not point at an artifact.
- Split a file by task topic only.
- Never split a file by ticket, incident, date, phase, or environment.
- Merge a file under 3,000 bytes into its nearest topic file, excluding `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md`.
- Delete incident evidence under the `removed as incident evidence` disposition once the reusable rule is written.
- Search the settings, issues, handoffs, and ticket files for pointers to filenames renamed, merged, or deleted in the current run.
- Update the project-owned pointers.
- Report a user-space settings pointer.
- Keep a checklist in one file.
- Remove a raw secret in both stores.
- Keep an identifying name in a project file.
- Remove an identifying name from a user file.
- Record the manifest, project backup, and user backup paths in the checkpoint and diary.

## Knowledge Repair Manifest Template

- Designate the fenced block below as a normative literal artifact.
- Write one manifest per run in `manifest.md` inside the run folder, in this flat-bullet shape without markdown tables or separate delta files.

```markdown
# Knowledge Repair Manifest YYYY-MM-DD_HH-MM-SS

- Store: project | user
- Mode: full | failing | named
- Status: in progress | complete | restored
- Counts: <before> -> <after> files
- Backups: <project backup path>; <user backup path or none>
- Skipped compliant: <count or none>
- Remaining: <count or none>

## Files

- `<path>` | <planned | planned new | repaired | removed | kept | aborted unchanged | cannot be split>

## Items

- `<old-id>` | `<old-location>` -> `<new-location or none>` | <kept|merged|trimmed|removed as defined garbage|removed as incident evidence|preserved ambiguous|aborted unchanged|cannot be split> | <one-line reason>
```

## References

- `ai-policy-knowledge.md` (`## Knowledge File Standards`, `### Knowledge Retirement`, `### Knowledge File Header`).
- `ai-policy-code-review.md` (`## Loop Cap`, `### Blocking Review Gate`).
- `PROCEDURE REPAIR-KNOWLEDGE-FILES`.

<!-- AI-ASSISTANT: READ-ONLY END -->
