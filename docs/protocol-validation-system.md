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
- A developer `--index` oracle: `support-files/validate-policy-authoring.sh --index` prints one read-only module line per policy and procedure, including the declared loading mode (`mode=legacy` when absent) and the scope (`workflow` or `project`), then a summary with module counts, trigger count, conflict count, error count, and error classes. It exits 0 when the index is produced, even with existing shape gaps; it exits non-zero when a fatal class exists: `invalid trigger block`, `invalid loading block`, `empty trigger block`, `missing triggers`, `name mismatch`, or `unreadable module`. It is a Protocol Developer Mode tool and the release oracle; the boot builds the index with built-in tools and reports `index-source=builtin`, and `support-files/index-protocol.sh` is an optional maintainer helper. On the current distribution, `--index` reports 0 errors and exits 0.
- A boot-discovery fixture at `tests/test-load-context-boot.sh`: canaries in every excluded path, a project and workflow skill package, the 16 KB bound, and the built-in index anchors.
- A skills fixture at `tests/test-skills-index.sh`: the three roots, the package shape and frontmatter, the one-level rule, hidden and symlink skip, the project-over-team, team-over-user, and user-over-workflow overrides, the cross-type collision report, the 200-character description, the no-body rule, and the 16 KB bound.
- A docs links fixture at `tests/test-docs-links.sh`: local markdown link resolution across `README.md` and `docs/`, `ADR-INDEX` sync, archive presence, and duplicate checks. No doc prose, heading, count, or banner pins are enforced.
- A slide audit fixture at `tests/test-docs-audit.sh`: the diagram manifest and static source rule, HTML rebuild sync, the rendered-size gate judge cases, and the offline browser collector cases.
- Knowledge-rule anchors and a legacy-phrase guard across the knowledge policy, the repair module, the workflow guide, the README, and the slides, plus a rebuilt knowledge-repair fixture at `tests/test-knowledge-repair-fixture.sh`: the topic split, the 3,000-byte merge, the template and ticket exclusions, evidence deletion, deduplication, the pointer report, and retirement.
- The reference test at `tests/test-protocol-references.sh` reads `ai/procedures/*.md` for procedure and step definitions and the order-conformance check.
- A sync-script fixture at `tests/test-sync-agents-md.sh` covers the customization, exclusion, and failure paths.
- A restore fixture at `tests/test-restore-ai.sh` validates `ai/procedures/restore-ai.md`, checks trigger uniqueness, and exercises newest-archive selection, stale-age checks, traversal rejection, and missing-files-only extraction.
- A PR triage fixture at `tests/test-triage-prs.sh` validates `ai/policies/ai-policy-triage.md` and `ai/procedures/triage-prs.md`, checks trigger uniqueness, asserts the bulleted `ai/artifacts/` report shape, and exercises a PATH-isolated mock `gh` dependency/security fixture and missing-CLI error path.
- An issue triage fixture at `tests/test-triage-issues.sh` validates `ai/procedures/triage-issues.md`, checks trigger uniqueness, exercises combined local (`ai/issues/open/` + `in-progress/` context) and mock `gh` upstream issues, checks fallback vs explicit upstream failure, and asserts the bulleted `ai/artifacts/` report shape without `## Drafts (Not Ready)`.
- An outbound content scrub fixture at `tests/test-outbound-content-scrub.sh` covers the Class A and Class B fixtures, the placeholders, the private-IP exception, the common invariant heading, the plug-in section, the trigger and trigger mode, and the three procedure loads.
- A handoff fixture at `tests/test-create-handoff.sh` covers the policy template, the procedure triggers and steps, the valid draft, the incomplete draft, and the final handoff.
- A load-path fixture at `tests/test-policy-load-paths.sh` covers the four modes, every named loading error, placement, duplicate sections, absent declarations, `Load in` resolution, policy names inside procedures, and the index mode and scope.
- A shape wrapper at `tests/test-policy-shape.sh` runs the authoring validator over every policy, procedure, and `AGENTS.md`, and proves a broken fixture fails. `tests/run-all.sh` runs every test script.
- A router-shape fixture at `tests/test-agents-md-shape.sh` pins the `AGENTS.md` line, word, and byte caps, a 600-character bullet cap, the required sections, and the single-writer mechanics staying in the common policy. It fails on the old router shape.
- A common-policy prose fixture at `tests/test-common-prose-shape.sh` pins one sentence per list item, the banned normative words, no prose outside a rule, and the compatibility anchors. It fails on the old policy with 132 findings.
- A protocol-index fixture at `tests/test-protocol-index.sh` runs the optional helper on the real repository, which must report no errors and no conflicts, and on a fixture with a duplicate trigger, which must be reported.
- A boundary fixture at `tests/test-common-boundary.sh` checks the common title, the no-policy-name rule outside the canonical header blocks, the References pointer to `AGENTS.md`, and the old-title rejection.
- An issue-policy fixture at `tests/test-issue-policy.sh` checks the common issue invariant, both triggers, the trigger mode, the template rule and its conditional load, and the two procedure loads.
- A checkpoint-artifacts fixture at `tests/test-write-checkpoint-artifacts.sh` verifies `design-docs/specs/write-checkpoint-artifacts.md` (the `CK-NN` rules: progress retention, chronological order, the 14-day window, no ticked or struck-through backlog items, the 300-character limit on state-file items and on each appended diary line, diary append-only headings, no backticked commit hashes, and no copied report heading) with controls, mutants, waivers, spec-ID consistency, and `--range` / `--live` git checks.
- A helper-classification fixture at `tests/test-support-files-helper-classification.sh` reads the "End-user helpers" and "Maintainer tools" headings of `support-files/README.md`, fails on a script under neither heading or an end-user Bash script with no PowerShell sibling, and proves each check with a mutant.
- The validator's own `v6.3` label is the script's label, not the workflow release.

## Verification Criteria

Success is defined as:

- All policy files present and readable.
- All files passing `markdownlint` (or documented exceptions).
- Checkpoint cycle successfully completed.
