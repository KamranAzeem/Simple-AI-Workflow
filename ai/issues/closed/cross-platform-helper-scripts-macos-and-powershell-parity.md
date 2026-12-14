Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Feature
Severity: P3
Size: S
Label:
URL:
Blocked by:
Summary: Require Linux/macOS Bash compatibility and PowerShell 7 parity for all end-user AI helper scripts

Description:

Goal: embed a permanent workflow design requirement that every helper script intended for an AI assistant to run on an end-user's computer must be compatible with Linux and macOS (Bash) and have an equivalent PowerShell 7 script for Windows.

Motivation: helper scripts that rely on Linux/GNU-only flags (for example GNU `sort -z`, `date -d`, or `stat -c`) break on macOS, and Bash-only helpers leave Windows users without a native PowerShell 7 path. Making cross-platform parity part of the workflow design and authoring rules prevents future helpers from shipping without it.

Requested scope (to refine during grilling/planning):

- Codify the rule in the protocol/authoring design (`ai/policies/ai-policy-meta.md`, `ai/policies/ai-policy-common.md`, `design-docs/protocol-decisions.md`, and developer workflow docs):
  - Any helper script an AI assistant runs on an end-user machine must have a macOS-compatible Bash implementation (no unguarded GNU-only extensions) and a matching PowerShell 7 (`.ps1`) implementation.
  - Clearly distinguish end-user helper scripts (`support-files/` scripts invoked by procedures/AI on user projects) from dev-only test/build tooling under `tests/` and maintainer-only scripts.
- Audit existing end-user helper scripts under `support-files/` (`path-probe`, `sync-agents-md`, `backup-ai`, `index-protocol`, `validate-*`, etc.) for macOS Bash compatibility and missing PowerShell 7 equivalents, and record any gaps.
- Add static/lint or test-suite checks where feasible so new end-user helper scripts cannot omit macOS portability or PowerShell 7 parity silently.

Acceptance criteria (to refine during grilling/planning):

- The cross-platform helper requirement (Linux + macOS Bash compatibility and PowerShell 7 parity) is documented in the governing policy and ADR store.
- Existing `support-files/` helper scripts are audited and any missing PowerShell 7 parity or macOS compatibility gap is either fixed or tracked cleanly.
- Validation and test checks enforce or verify the requirement per the agreed design.
- Real PowerShell 7 checks run on `win11` (keeping the VM running until closed and pushed, per VM policy); macOS verification is documented honestly if no macOS host is available.

Related: `ai/policies/ai-policy-meta.md`, `ai/policies/ai-policy-common.md`, `ai/procedures/load-context.md`, `support-files/README.md`, `design-docs/protocol-decisions.md`.

2026-12-14: Grilled in three rounds. The audit found no gap: the three end-user helpers (`sync-agents-md`, `backup-ai`, `path-probe`) already have a Bash and a PowerShell 7 script, and the other seven `support-files/` scripts are maintainer tools. Decisions: the rule lives in the meta policy only (not the common policy); "macOS compatible" means Bash 3.2 and options that GNU and macOS tools both support, with guarded fallbacks; `support-files/README.md` gets "End-user helpers" and "Maintainer tools" headings; one small structural test checks the pairs; one `bash:3.2` container run is recorded here (the user approved the image pull); no release; Severity P3, Size S.

2026-12-14: Plan written (size S, no release, no Windows run). Plan attached below.

2026-12-14: Implemented on `feature/cross-platform-helper-scripts-rule` (no release, no Windows run). Audit: read `backup-ai.sh`, `sync-agents-md.sh`, and `path-probe.sh` in full against decision 3 and found no gap. No GNU-only option is used. Empty arrays are guarded under `set -u`, and `path-probe.sh` falls back from `timeout` to `gtimeout` to `perl`. Bare `mktemp` and `mktemp -d` are documented as macOS safe ("behaves as if -t tmp was supplied"). Container run: `bash:3.2` (3.2.57, busybox tools, image pulled once with approval) on a temp copy of the repository mounted read-only. `bash -n` on the three scripts: 0. `path-probe.sh`: existing path 0, missing path 1. `backup-ai.sh`: no projects dry and real 0, dry run 0, real run 0, `--exclude-secrets` 0 (the archive without secrets has no `ai/secrets/`). `sync-agents-md.sh`: legacy project dry run 0 and real run 0 (config section added, legacy key removed, state file and knowledge store migrated), `--list-presets` printed the presets, `--init` 0. Not exercised: the user-store and team-store branches of the sync run (the fixture has no user directory), and macOS tools. No Bash 3.2 incompatibility found. Reviews: plan round 1 and 2 CHANGES REQUESTED (review-71, review-72), round 3 APPROVED (review-73); implementation round 1 CHANGES REQUESTED (review-74, the sibling mutant did not isolate its check; fixed), round 2 APPROVED (review-75).

## Implementation Plan

# Plan: Cross-platform rule for end-user helper scripts

Max review rounds: 3

## Goal

Every helper script that syncs, backs up, or probes a user's projects or directories has a Bash version that works on Linux and macOS and a PowerShell 7 version for Windows. The rule is written once in the meta policy, recorded as a decision, and guarded by one small structural test. The maintainer tools (the scripts that develop, validate, or publish the protocol) stay Linux only.

## Evidence

Files read in full this session (line counts): the ticket (32), `ai/policies/ai-policy-meta.md` (218), `support-files/README.md` (171), `support-files/path-probe.sh` (46), `ai/policies/ai-policy-issue-management.md` (216), the thinking-modes and codebase-examination policies, and `ai/procedures/load-context.md` (123). `support-files/backup-ai.sh` lines 78 to 100 and 205 to 302, and `tests/test-state-file-budget.sh` (41) were read in part; `sync-agents-md.sh` (834 lines) was searched, not read in full.

Reference search (live files, history excluded): `macOS`, `Darwin`, `PowerShell 7`, and `parity` appear in `support-files/README.md` (lines 9, 78, 79), `ai/policies/ai-policy-user-settings.md` (line 82), `ai/policies/ai-policy-windows-system-admin.md`, `docs/ai-customization-guide.md`, and the open ticket `add-read-only-boot-and-state-size-report.md` (line 19, which says a new script gets Bash and PowerShell 7 "per the cross-platform ticket"). `tests/test-scope-migration.sh` (line 56) names the meta policy by path only. No test or validator pins the meta policy's section list.

Confirmed facts:

- Three scripts run on an end-user machine: `sync-agents-md`, `backup-ai`, and `path-probe`. Each has a `.sh` and a `.ps1`, and `tests/verify-powershell-scripts.ps1` covers all three on `win11`. `path-probe` is used by `ai/procedures/load-context.md` and `ai/procedures/restore-ai.md` but is not listed in `support-files/README.md`.
- The other seven `.sh` scripts in `support-files/` are maintainer tools, meaning scripts that develop, validate, or publish the protocol: `validate-protocol.sh`, `validate-policy-authoring.sh`, `index-protocol.sh`, and the four slide scripts. The docs already say so: `docs/custom-policy-howto.md` line 66 calls the validators "developer tools" and `index-protocol.sh` "an optional maintainer helper", `ai/procedures/load-context.md` line 50 calls `index-protocol.sh` "a maintainer and release-check tool", and its contract says the boot does not use it. A user may run a validator on their own policy file (`docs/custom-policy-howto.md` lines 62 to 64), but that is policy authoring, not sync, backup, or probe work. `ai/policies/ai-policy-presentation.md` line 68 names `build-slide-diagrams.sh`, a script that reads this repository's `docs/slides/diagrams/`. The two classes are split by purpose, so no script is in both. A search of the procedures, policies, `AGENTS.md`, `ai-customization.md`, and `docs/*.md` (review-73) found no script outside `sync-agents-md`, `backup-ai`, and `path-probe` that a procedure runs or that tells a user to sync, back up, or probe a project. `index-protocol.sh` uses `declare -A`, which Bash 3.2 lacks; the rule leaves that tool alone because it is a maintainer tool, and Risks says so. The 2026-12-14 decision keeps development tooling on Linux only.
- A pattern search of the three end-user `.sh` files finds no `sort -z`, `date -d`, `stat -c`, `readlink -f`, `sed -i`, `declare -A`, or `mapfile`. `path-probe.sh` falls back from `timeout` to `gtimeout` to `perl`. `backup-ai.sh` guards empty arrays under `set -u`. The three scripts use `find -print0`, `sed -E`, `cp -a`, `tar --exclude`, and `mktemp`, which GNU and macOS tools both support.
- macOS has never run any of them, and no macOS host exists. The only local container images are `alpine` and a few tools; none has Bash 3.2, so one pull of `bash:3.2` is needed. The user approved that pull.
- The meta policy's scope already covers `support-files/`. The common policy applies to every end-user project, so the rule does not go there (decision 5).
- No `.ps1` file changes, so no Windows run is needed.

Rules in `ai-customization.md`:

- Merge mode `direct`: applies.
- Docs-only definition: does not apply, because the change edits a policy and adds a test.
- Review cap of 3 rounds: applies; the scope is not `tests/` only.
- PowerShell and Windows checks: do not apply, because no end-user `.ps1` file changes; `win11` stays off.
- Checkpoint checker rule: applies at the implementation checkpoint.
- Required compliance (soc2, iso-27001): no data, access, or logging change.

Freshness check on `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`: changed (commits dated 2026-12-14, the `Last examined` date, touch mapped paths). The check is advisory. The map was used only as an index; every fact above comes from the live files.

Open questions: none.

Closing impact read on the draft (every file the Deltas change, read in full or by the reference search above): the validation doc lists each fixture by path (lines 35 to 55 of `docs/protocol-validation-system.md`), so delta 6 adds the new test; the codebase map line 27 already names the three end-user helpers and needs no change; no other live file names the README headings, the meta policy's section list, or the new test. The new test copies the format of `tests/test-state-file-budget.sh` and `tests/test-path-probe.sh`, and the new test file does not exist yet. There is no release, so no announcement sibling applies. Each acceptance criterion below can fail today. The read found no contradiction and no missed required update.

## Depth

Size S (set by the user), P3. Context plus acceptance criteria, no HLD or LLD. Plan review is required because the change edits a policy.

## Context

The ticket asks for a permanent rule so that a future helper cannot ship without macOS-safe Bash and a PowerShell 7 twin. The audit found no gap today, so the work is the rule, one classification in the README, one guard test, and the recorded audit.

## Decisions (ADR)

The seven grilling decisions are settled:

1. The deliverable is the rule, the decision record, and a pair test (no GNU flag search).
2. `support-files/README.md` gets two headings, "End-user helpers" and "Maintainer tools", and the test reads the script names under them.
3. "macOS compatible" means: runs on Bash 3.2, and uses only options that GNU and macOS (BSD) tools both support. A GNU-only tool needs a guarded fallback.
4. Evidence: one run of the three helpers in a `bash:3.2` container, recorded in the ticket. It proves Bash 3.2 only. The README says the helpers are not tested on macOS hardware. No permanent container test.
5. The rule lives in the meta policy only.
6. No release and no tag.
7. Severity P3 and Size S.

New ADR entry (required, because a protocol rule is added): "2026-12-14: End-user helper scripts need a Bash and a PowerShell 7 version, and maintainer tools stay Linux only". Terse Decision, Context, Consequences. Appended as the last heading and last `ADR-INDEX` line.

## Deltas

1. Audit: read `backup-ai.sh`, `sync-agents-md.sh`, and `path-probe.sh` in full and record each gap against decision 3 in the ticket. A gap that is a one-line fix is fixed with its test; any other gap becomes a new ticket. No gap is expected.
2. `ai/policies/ai-policy-meta.md`: add `## Helper Script Authoring` before `## References`, one sentence per bullet, imperative, with these rules:
   - Define an end-user helper as a `support-files/` script that syncs, backs up, or probes a user's project or the user's own directories.
   - Define a maintainer tool as a `support-files/` script that develops, validates, or publishes the protocol, meaning a validator, the index tool, or a slide tool.
   - Classify a script that the docs call a developer tool or a maintainer tool as a maintainer tool.
   - Run a maintainer tool on Linux only.
   - Give every end-user helper a `.sh` script and a `.ps1` script with the same base name.
   - Write each end-user `.sh` script to run on Bash 3.2, the Bash version that macOS ships.
   - Use in an end-user `.sh` script only the command options that both the GNU and the macOS (BSD) versions of the tool document.
   - Guard a tool that only GNU ships with a fallback that macOS supports, or stop with a clear error message when no fallback exists.
   - List every `support-files/` `.sh` script under "End-user helpers" or "Maintainer tools" in `support-files/README.md`.
3. `support-files/README.md`: add `## End-user helpers` and `## Maintainer tools` right after the intro as short lists of backticked script names (each end-user entry names its `.sh` and `.ps1`; `path-probe` is added). Add one line that the helpers target Bash 3.2 and tools GNU and macOS share, and are not tested on macOS hardware. The existing detailed sections stay as they are.
4. `tests/test-support-files-helper-classification.sh` (new, runs under `run-all.sh`, style of `tests/test-state-file-budget.sh`, takes an optional root path): read the backticked `.sh` and `.ps1` names under the two README headings and fail when a listed file does not exist, when a `support-files/*.sh` is under neither heading, or when an end-user `.sh` has no `.ps1`. It also runs two mutants in a temp copy (a deleted `.ps1`, and an extra unlisted `.sh`) and requires each to fail with its own message (the missing sibling name, or the unlisted script name), not only a non-zero exit.
5. `design-docs/protocol-decisions.md`: append the ADR heading and its `ADR-INDEX` line.
6. `docs/protocol-validation-system.md`: add one fixture bullet for the new test next to the existing fixture list.
7. Ticket: Severity P3, Size S; dated entries for the grilling, the plan, and the implementation, including the audit result and the container run.
8. Container run (approval already given): pull `bash:3.2` once and mount a temp copy of the repository read-only. Run `bash -n` on the three `.sh` files, then `path-probe.sh`, and real (not dry) runs of `backup-ai.sh` and `sync-agents-md.sh` against a temp fixture project, so the write paths (`tar_args+=`, `cp -a`, `mv`, `chmod`) execute under Bash 3.2. Add the dry runs. The image carries busybox tools, not macOS tools, so a failure that comes from a busybox option is recorded as a tool difference and not as a Bash 3.2 failure. Record the exit codes in the ticket. A real Bash 3.2 incompatibility gets a fix and a test, or a new ticket.

## Acceptance Criteria

1. The meta policy has a `## Helper Script Authoring` section with the rules listed in delta 2. Proved by `grep -c '^## Helper Script Authoring$' ai/policies/ai-policy-meta.md` returning 1 (it returns 0 today), the authoring validator on the changed policy, and the implementation review reading the rules.
2. The README has both headings and lists the three end-user helpers, including `path-probe`. Proved by `grep -c -E '^## (End-user helpers|Maintainer tools)$' support-files/README.md` returning 2 (0 today) and by criterion 3.
3. The new test passes on the repository and fails on both mutants. Proved by `bash tests/test-support-files-helper-classification.sh` (fails today because the headings are missing) and by the two mutant runs inside the script.
4. The ADR entry and its index line exist and the index is in sync. Proved by `grep -c '^## 2026-12-14: End-user helper scripts need' design-docs/protocol-decisions.md` returning 1 (0 today) and `bash tests/test-docs-links.sh`.
5. The audit and the container run are recorded in the ticket with exit codes. Proved by the implementation review reading the ticket entry; the exit codes come from the `bash:3.2` run in delta 8.
6. The validation doc names the new test. Proved by `grep -c 'test-support-files-helper-classification' docs/protocol-validation-system.md` returning 1 (0 today).
7. Nothing else regresses. Proved by `bash tests/run-all.sh`, `bash support-files/validate-protocol.sh`, and `markdownlint-cli2` on the changed Markdown files.

## Verification

- Run the new test alone while iterating, then the full suite and the validator once after the work converges.
- Run `support-files/validate-policy-authoring.sh` on `ai/policies/ai-policy-meta.md`.
- Results: the plan greps return 1, 2, 1, and 1 (they returned 0 before the work). The new test passes and fails against the old README; it has three mutants (a listed end-user `.sh` with no `.ps1`, an unlisted `.sh`, and a listed script that does not exist), and disabling each check in turn makes the run fail. `bash tests/run-all.sh` passes 34 of 34 (33 before), `support-files/validate-protocol.sh` passes 8 of 8, `validate-policy-authoring.sh` passes on the meta policy, `tests/test-docs-links.sh` passes, and `markdownlint-cli2` reports 0 issues. The `bash:3.2` container run and the audit are recorded in the ticket.

## Peer Review Log

Plan review required (the plan edits a policy). Round 1 of 3: CHANGES REQUESTED (review-71; 0 Critical, 3 Major, 3 Minor). Fixed: the container run now includes real backup and sync runs; the two helper classes are split by what a script operates on (the slide scripts work only on this repository's `docs/slides/`); the planned bullets are single-action with defined terms and a stated default; the count is seven maintainer tools; the freshness result is in Evidence; the mutants must fail with their own message. Round 2 of 3: CHANGES REQUESTED (review-72; 0 Critical, 1 Major). Round 1 findings were resolved. Fixed: the two classes are now defined by purpose, not by what a script operates on, because `index-protocol.sh` and the validators can run against a user's project; the docs already call them developer tools; the macOS gap for maintainer tools is stated in Risks. Round 3 of 3: APPROVED (review-73; 0 Critical, 0 Major, 2 Minor). Both Minor notes are fixed: a tie-break bullet was added to the meta policy rules, and Evidence records the search that found no other end-user script.

Implementation review: round 1 CHANGES REQUESTED (review-74; 1 Major, 1 Minor): the sibling mutant also tripped the listed-but-missing check, so the sibling check was unproven; fixed with a mutant that adds a listed `.sh` with no `.ps1`, and a third mutant for the listed-but-missing check. Round 2 APPROVED (review-75).

## Risks and Rollback

- The decision store is already over its 50 KB target (74 KB). The new entry adds about 1.5 KB; the trim ticket owns that overage.
- The container run proves Bash 3.2 syntax and behavior only, not macOS tools. The README says so.
- Not covered, for the user to decide: a user who runs a maintainer tool on macOS (for example `index-protocol.sh`, which needs Bash 4, or a validator on their own policy file). No failure has been reported, and the docs call these developer tools.
- The test classification depends on the README headings. A renamed heading fails the test, which is the intended signal.
- Rollback: revert the squash commit. No release, tag, or end-user script changes, so nothing ships to users.

## Close Sequence

- Repo: Simple-AI-Workflow, base ref `master`, merge mode `direct` (squash).
- Branch: `feature/cross-platform-helper-scripts-rule`, opened at implementation with the dirty `ai/` paths in place.
- Ticket: `ai/issues/open/cross-platform-helper-scripts-macos-and-powershell-parity.md`, moved to `closed/` with this plan attached.
- Release: none, no tag.
- Evidence: suite and validator results, the container run, and the implementation review.
- Windows VM: not used; `win11` stays off.
