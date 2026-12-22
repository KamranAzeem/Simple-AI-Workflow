# PROCEDURE HOUSEKEEPING: Analyze and clean up non-excluded files under project ai/

## Triggers

- run housekeeping
- run full cleanup
- clean up ai directory

**Boundaries**: This procedure runs on demand only and adds zero cost at boot. It analyzes files under project `ai/` except `ai/state/`, `ai/knowledge/`, `ai/secrets/` (never read, scan, index, list, write, or enter it if present), `ai/policies/`, `ai/procedures/`, and `ai/skills/`. It never deletes a file in `ai/daily-checkpoints/` (inspect and report only) or `ai/shared/coordination.md` (flag only if stale or malformed).

**Cost warning**: Housekeeping reads many files and can consume substantial tokens and time, especially on a stronger model or a large `ai/` tree. Run it during off-focus maintenance time and switch to a lower-cost model when possible.

1. **STEP-LOAD-HOUSEKEEPING-POLICY**: Load `ai-policy-housekeeping.md` from the **Workflow AI Policies Directory** in full. Keep all files strictly read-only until `STEP-APPROVE-AND-DELETE`.
2. **STEP-WARN-COST**: Print the token and time warning before scanning: note that housekeeping reads many files, consumes substantial tokens and time, and should be run during off-focus maintenance time on a lower-cost model.
3. **STEP-RESOLVE-HOUSEKEEPING-SCOPE**: Read optional `**Housekeeping Age Days**: <N>` under `## AI Workflow Configuration` in `ai-customization.md`; default to `30` days when absent. List all directories and files under project `ai/`, skipping `ai/state/`, `ai/knowledge/`, `ai/secrets/` (never entering or listing it), `ai/policies/`, `ai/procedures/`, and `ai/skills/`. Mark `ai/daily-checkpoints/` and `ai/shared/coordination.md` as protected (inspect and report only; never delete).
4. **STEP-ANALYZE-AI-FILES**: Inspect every in-scope file (using file size, age against the configured threshold as an inspection signal, and content/reference checks against live files, git history, `ai/knowledge/`, and `ai/issues/closed/`). Never classify a file for deletion on age alone. Tag each candidate with one usefulness category (`outdated`, `consumed`, `implemented`, `superseded`, `wrong`, or `garbage`) and cite concrete evidence, or write `not verified` when a source cannot be read.
5. **STEP-REPORT-CANDIDATES**: Print a grouped report listing each candidate's path, byte size, age in days, category, and cited evidence. Keep `ai/daily-checkpoints/` and `ai/shared/coordination.md` items in a separate report-only section marked protected. Show an explicit archive-impact warning for any candidate under `ai/issues/closed/`. Offer to run `backup ai` before any deletion.
6. **STEP-APPROVE-AND-DELETE**: Stop and wait for explicit user approval by group or path list. Never delete anything without explicit approval, and never delete files in `ai/daily-checkpoints/`, `ai/shared/coordination.md`, or any excluded directory. Delete only the exact approved paths.
7. **STEP-LOG-CLEANUP**: Record every deleted path and its category as short bullets in today's daily checkpoint under `ai/daily-checkpoints/YYYY-MM-DD.md` (creating it with the canonical header if absent), and report the final counts (`deleted`, `kept`, `protected`, `not verified`).
