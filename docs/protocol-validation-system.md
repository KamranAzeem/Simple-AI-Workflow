# Protocol Validation & Maintenance System

## Objective

This document describes the permanent testing and maintenance system for the [`AGENTS.md`](../AGENTS.md) bootstrap and AI policy protocols. It serves as a reference blueprint for ongoing protocol integrity.

## Strategy

1. **Bootstrap & Compliance Verification**:
   - Verify the existence and readability of all core and common policy files (`ai/policies/`).
   - Verify the procedure modules in `ai/procedures/`, the thin `AGENTS.md`, and the boot-payload size targets.
   - Confirm directory structure adherence.
2. **Context & State Integrity**:
   - Verify readability and format of tracking files (`ai/state/next-steps.md`, `ai/state/progress.md`, `ai/state/context.md`).
   - Validate checkpointing capability (create/verify/delete `CP-DRY-RUN.md`).
3. **Linting & Formatting Checks**:
   - Run `markdownlint` on all policy files to ensure structural consistency and compliance with documentation standards.

## Permanent Testing Location

- The validation suite is implemented as a script at [`support-files/validate-protocol.sh`](../support-files/validate-protocol.sh).
- This document serves as the permanent reference for the validation system.

## Implementation

The validation script [`support-files/validate-protocol.sh`](../support-files/validate-protocol.sh) implements:

- A directory scan of `ai/policies/ai-policy-*.md`; every file must carry the guard markers.
- Integration of `markdownlint` checks for policies.
- Temporary checkpoint cycle (create/verify/delete).
- Anchor checks for the shared index step, the dispatch section, the procedure modules, and the protocol index report item.
- The thin-`AGENTS.md` size check and the procedure-store anchors.
- Trigger declaration checks in `support-files/validate-policy-authoring.sh`: shape, placement, ASCII phrases, cross-module duplicates and containment, policy names, procedure-module names, the `#N` procedure trigger, and the thin-`AGENTS.md` shape.
- Loading declaration checks in the same validator: one optional `## Loading` section, its placement, the four modes, the trigger and `Load in` relations, and named errors for every invalid form.
- A `--triggers` mode that runs the namespace check over the full policy and procedure set, plus a fixture test at `tests/test-trigger-rules.sh`. The fixture includes a fence-aware regression that a fenced example heading is not indexed as a policy heading.
- A developer `--index` oracle: `support-files/validate-policy-authoring.sh --index` prints one read-only module line per policy and procedure, including the declared loading mode (`mode=legacy` when absent) and the scope (`workflow` or `project`), then a summary with module counts, trigger count, conflict count, error count, and error classes. It exits 0 when the index is produced, even with existing shape gaps; it exits non-zero when a fatal class exists: `invalid trigger block`, `invalid loading block`, `empty trigger block`, `missing triggers`, `name mismatch`, or `unreadable module`. It is a Protocol Developer Mode tool and the release oracle; the boot builds the index with built-in tools and reports `index-source=builtin`. On the current distribution, `--index` reports 0 errors and exits 0.
- A boot-discovery fixture at `tests/test-load-context-boot.sh`: canaries in every excluded path, a project and workflow skill package, the 16 KB bound, and the built-in index anchors.
- A docs links fixture at `tests/test-docs-links.sh`: local markdown link resolution across `README.md` and `docs/`, `ADR-INDEX` sync, archive presence, and duplicate checks. No doc prose, heading, count, or banner pins are enforced.
- A slide audit fixture at `tests/test-docs-audit.sh`: the diagram manifest and static source rule, the rendered-size gate judge cases, and the offline browser collector cases.
- A state-file budget fixture at `tests/test-state-file-budget.sh`: the shared 30,720-byte budget and the `not condensable` and batch-archive stops in the common policy, the validator, load context, checkpoint, and state repair.
- A scope fixture at `tests/test-scope-migration.sh`: the v7.7.0 scope vocabulary, the live file renames, and a guard against unmarked old scope words.
- A configuration fixture at `tests/test-config-resolution.sh`: the configurable **User AI Directory** and `Default Shell` resolution.
- Script fixtures for the end-user helpers, beside the sync fixture above: `tests/test-sync-init.sh` (`--init`: success, refusals, packaging errors, dry run, idempotence, rollback, and Bash and PowerShell parity), `tests/test-backup-ai.sh` (discovery markers, archives, restore, safety, dry run, failure isolation, and exit codes), and `tests/test-path-probe.sh` (the bounded path probe).
- A Windows verifier at `tests/verify-powershell-scripts.ps1`: run it under PowerShell 7 on Windows to exercise `sync-agents-md.ps1`, `backup-ai.ps1`, and `path-probe.ps1` (dry runs, real runs, old-layout migration, the Merge Policy insertion, the secrets exclusion, the archive ACL, and the probe exit codes). It is not part of `tests/run-all.sh`.
- The reference test at `tests/test-protocol-references.sh` reads `ai/procedures/*.md` for procedure and step definitions and the order-conformance check.
- A sync-script fixture at `tests/test-sync-agents-md.sh` covers the customization, exclusion, and failure paths.
- A load-path fixture at `tests/test-policy-load-paths.sh` covers the four modes, every named loading error, placement, duplicate sections, absent declarations, `Load in` resolution, policy names inside procedures, and the index mode and scope.
- A shape wrapper at `tests/test-policy-shape.sh` runs the authoring validator over every policy, procedure, and `AGENTS.md`, and proves a broken fixture fails. `tests/run-all.sh` runs every test script.
- A router-shape fixture at `tests/test-agents-md-shape.sh` pins the `AGENTS.md` line, word, and byte caps, a 600-character bullet cap, the required sections, and the single-writer mechanics staying in the common policy. It fails on the old router shape.
- A common-policy prose fixture at `tests/test-common-prose-shape.sh` pins one sentence per list item, the banned normative words, no prose outside a rule, and the compatibility anchors. It fails on the old policy with 132 findings.
- A boundary fixture at `tests/test-common-boundary.sh` checks the common title, the no-policy-name rule outside the canonical header blocks, the References pointer to `AGENTS.md`, and the old-title rejection.
- A helper-classification fixture at `tests/test-support-files-helper-classification.sh` reads the "End-user helpers" and "Maintainer tools" headings of `support-files/README.md`, fails on a script under neither heading or an end-user Bash script with no PowerShell sibling, and proves each check with a mutant.
- The validator's own `v6.3` label is the script's label, not the workflow release.

## Maintainer rules

These rules apply when you maintain the protocol itself, in Protocol Developer Mode (the working directory is the workflow clone). They are not part of an end-user project.

- **Decision entry**: a change that adds, modifies, or removes a protocol rule, contract, procedure behavior, or validator or script interface carries an entry in `design-docs/protocol-decisions.md`, with a matching `ADR-INDEX` line. A docs-only change, a count update, or a rewrite that keeps every rule needs none. A plan that changes `AGENTS.md`, a policy, or a procedure is reviewed for the entry, and a missing entry is a Major finding.
- **Decision store size**: the active entries stay in `design-docs/protocol-decisions.md` (soft target 50 KB). Superseded, retired, and receipt entries move to `design-docs/protocol-decisions-archive.md`, because the AI reads the active file in full before it edits a protocol file. `tests/test-docs-links.sh` checks the index and the archive.
- **Test style**: tests check structure and behavior (headings, section order, tokens inside a named section, triggers and modes, step names, file existence, and script behavior against fixtures), never a whole policy sentence or a live count such as the number of policies.
- **Platforms**: development tooling (validators, tests, and slide tools) runs on Linux only. Only the end-user PowerShell scripts and their tests are checked on Windows.

## Verification Criteria

Success is defined as:

- All policy files present and readable.
- All files passing `markdownlint` (or documented exceptions).
- Checkpoint cycle successfully completed.
