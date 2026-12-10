Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Feature
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Add PowerShell 7 equivalent of tests/test-write-checkpoint-artifacts.sh for Windows 11 use without release

Description:

Goal: add a PowerShell 7 equivalent (`tests/test-write-checkpoint-artifacts.ps1`) of `tests/test-write-checkpoint-artifacts.sh` so the `WRITE-CHECKPOINT` artifact checker runs natively in PowerShell 7 on a Windows 11 office PC as well as in Bash.

Constraints:

- No release and no user-facing announcement (`vX.Y.Z`) yet; keep the checker personal/dev-only until the 2027-01-10 review decides broader rollout.
- Maintain parity with `design-docs/specs/write-checkpoint-artifacts.md` (`CK-01` through `CK-07`, waivers, spec-ID consistency check, `--range`, `--live`, `--expect-checkpoint`, exit codes `0`/`1`/`2`, CRLF and UTF-8 character-length normalization, global bipartite `CK-01` matching, and NUL-safe / non-ASCII git path handling).
- Update `ai-customization.md` in this repository with the PowerShell 7 command option alongside the Bash command, and add `tests/test-write-checkpoint-artifacts.ps1` execution to `tests/verify-powershell-scripts.ps1` (or equivalent real `win11` verification).
- Also verify `tests/test-write-checkpoint-artifacts.sh` on `win11` Git Bash under `core.autocrlf=true` (left `not verified` in `323a905`).

Acceptance criteria (to refine during planning):

- `pwsh -NoProfile -File tests/test-write-checkpoint-artifacts.ps1` passes all control, mutant, spec-consistency, and `--live`/`--range` tests on `win11`.
- `--live --expect-checkpoint` and `--range` work identically under PowerShell 7 on `win11` (`core.autocrlf=true`).
- `tests/test-write-checkpoint-artifacts.sh` also passes under Git Bash on `win11`.
- No release tag or public announcement is created, and `tests/run-all.sh` plus `validate-protocol.sh` stay green on Linux.

Related: `tests/test-write-checkpoint-artifacts.sh`, `design-docs/specs/write-checkpoint-artifacts.md`, `ai-customization.md`, `tests/verify-powershell-scripts.ps1`.

---
2026-12-10
Plan attached below. Implemented on `feature/powershell-checkpoint-checker` with no release and no announcement: added `tests/test-write-checkpoint-artifacts.ps1` (104/104 self-tests, `-Live`, `-Range`, `-Help`, strict UTF-8, case/directory/env isolation), updated `.gitattributes` (`*.sh text eol=lf`), updated `tests/test-write-checkpoint-artifacts.sh` (CRLF spec/policy header stripping), updated `tests/verify-powershell-scripts.ps1` (`Read-Output` null-safety, script-wide `$PSNativeCommandUseErrorActionPreference` guard, parsing and running the new `.ps1` checker), updated `ai-customization.md`, `design-docs/specs/write-checkpoint-artifacts.md`, `docs/protocol-validation-system.md`, `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`, and `design-docs/protocol-decisions.md`. Verified on `win11` in a fresh `git -c core.autocrlf=true` clone (`verify-powershell-scripts.ps1` `104/104`, negative verifier `NEG_RC=1`, `-Live`, Git Bash `test-write-checkpoint-artifacts.sh` `61/61`) and on Linux (`42/42`, `validate-protocol.sh` `8/8`, `audit-slides.sh` `93/0`, `shellcheck` `0`, `markdownlint-cli2` `0`, and `ai/code-review-reports/2026-12-10_16-30_review-35.md` **APPROVED**).

## Implementation Plan

```markdown
# Plan: PowerShell 7 equivalent for WRITE-CHECKPOINT artifact checker (no release)

## Goal

- Deliver `tests/test-write-checkpoint-artifacts.ps1`, a PowerShell 7 equivalent of `tests/test-write-checkpoint-artifacts.sh`, enforcing the exact `CK-01` through `CK-07` contract from `design-docs/specs/write-checkpoint-artifacts.md` natively on Windows 11.
- Update `ai-customization.md` (`### Rule: WRITE-CHECKPOINT artifacts are checked mechanically`) with the PowerShell 7 invocation alongside the Bash command, and add `tests/test-write-checkpoint-artifacts.ps1` parse validation to `tests/verify-powershell-scripts.ps1`.
- Verify both `tests/test-write-checkpoint-artifacts.ps1` (under `pwsh` 7) and `tests/test-write-checkpoint-artifacts.sh` (under Git Bash) on the running `win11` VM in a `core.autocrlf=true` checkout, with **no release and no announcement**.

## Evidence

- Sources read in full: `ai/issues/open/powershell-7-equivalent-for-write-checkpoint-checker.md`; `design-docs/specs/write-checkpoint-artifacts.md`; `tests/test-write-checkpoint-artifacts.sh` (1,320 lines); `tests/verify-powershell-scripts.ps1` (430 lines); `ai-customization.md`; `docs/protocol-validation-system.md`; `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`; `design-docs/protocol-decisions.md`; `ai/knowledge/release-practices.md`; `/home/kamran/.ai/knowledge/powershell-syntax-and-operator-pitfalls.md`; `/home/kamran/.ai/knowledge/windows-win11-vm-powershell-testing.md`.
- Duplicate and blocker check: `Blocked by` is empty; 0 upstream open issues (`gh issue list`); 6 local open tickets, none duplicating a PowerShell 7 checkpoint checker.
- Suite and count impact: `tests/run-all.sh` and `tests/test-docs-audit.sh` enumerate `tests/test-*.sh` only (`42` scripts), so adding `tests/test-write-checkpoint-artifacts.ps1` does not alter `42 tests` in `docs/simple-ai-workflow-slides.md`.
- Windows VM state: `win11` is started (`running`, IP `192.168.122.171`, `pwsh` 7.x and Git Bash 5.3.15 installed per User Knowledge; `pwsh` is absent on the Fedora host).
- PowerShell portability constraints verified in `/home/kamran/.ai/knowledge/powershell-syntax-and-operator-pitfalls.md`: brace variables before colons (`"${rev}:path"`), use ordinal/case-sensitive operators (`-ceq`, `-cmatch`, `StringComparer.Ordinal`), and parse every `.ps1` file via `[System.Management.Automation.Language.Parser]::ParseFile`.
- Parity and CRLF inspection of `tests/test-write-checkpoint-artifacts.sh` and `.gitattributes`:
  - Exact Bash test case counts: `18` `AC1` controls (`17` `run_pass_case` + `1` no-op), `25` `AC2` assertions (`24` `run_mutant_case` + `1` combined empty-before-context `CK-05`+`CK-07`), `3` `AC3` checks, and `13` `AC4` CLI/git checks = `59` total.
  - `.gitattributes` sets `* text=auto`, so a `core.autocrlf=true` Windows checkout writes CRLF (`\r\n`) to `.md` files (`design-docs/specs/write-checkpoint-artifacts.md`, `ai/policies/ai-policy-common.md`) and `.sh` scripts unless excluded. In `tests/test-write-checkpoint-artifacts.sh`, `extract_spec_ids` (`:20`) and `extract_header` (`:731`) match raw LF lines without stripping `\r`.
  - `tests/test-write-checkpoint-artifacts.sh:413` uses integer `days_from_civil(y, m, d)` arithmetic (which handles any `[YYYY-MM-DD]` token deterministically without calendar-validity throws), and counts non-continuation UTF-8 bytes (Unicode scalar count, matching `.EnumerateRunes()` in .NET rather than UTF-16 `.Length`).
  - `tests/verify-powershell-scripts.ps1:25,421` sets `Set-StrictMode -Version Latest`, `$ErrorActionPreference = 'Stop'`, and reports pass/fail via `$script:failures`.

## Depth

Ticket size `M`; risk low (dev-only test script, no end-user policy or runtime change, no release). Context plus Acceptance Criteria follow.

## Context

- The Bash checker (`tests/test-write-checkpoint-artifacts.sh`) landed in `323a905`, leaving Windows Git Bash `core.autocrlf=true` unverified because `win11` was shut off, and leaving PowerShell-only Windows 11 office environments without a native checker.
- The user keeps the checker personal/dev-only for now (`no release`, `no announcement`) until the `2027-01-10` review decides broader rollout.
- Per `ai-customization.md` and `/home/kamran/.ai/knowledge/windows-win11-vm-powershell-testing.md`, `win11` stays running until the work is delivered and pushed to `origin/master`.

## Decisions (ADR)

- D1 CLI interface: `tests/test-write-checkpoint-artifacts.ps1` uses `[CmdletBinding(PositionalBinding=$false)]` and accepts named parameters `[switch]$Range`, `[string]$BeforeRev`, `[string]$AfterRev`, `[switch]$Live`, `[string]$Date`, `[switch]$ExpectCheckpoint`, `[switch]$Help` (with `ValueFromRemainingArguments` catching any positional token, so `-Range HEAD~1 HEAD` is rejected with exit `2` and `-Range` always requires `-BeforeRev <rev> -AfterRev <rev>`). Only a zero-parameter invocation (`$PSBoundParameters.Count -eq 0` and no remaining args) runs the self-test suite. `-Help` prints usage and exits `0` without running tests; combining `-Range` and `-Live`, omitting `-BeforeRev`/`-AfterRev` with `-Range`, passing orphaned `-Date`, `-BeforeRev`, `-AfterRev`, or `-ExpectCheckpoint` without `-Range` or `-Live`, or passing unknown/positional arguments prints an error/usage to stderr and exits `2`.
- D2 Exact contract parity: enforce all seven invariants `CK-01` through `CK-07`, normalization (BOM, CR, trailing whitespace), Unicode scalar 300-character limit via `.EnumerateRunes()` (matching Bash's UTF-8 non-continuation-byte count in `tests/test-write-checkpoint-artifacts.sh:472`), `Get-DaysFromCivil` integer calendar math (matching `tests/test-write-checkpoint-artifacts.sh:413` identically on all `[YYYY-MM-DD]` tokens including calendar edge inputs such as `[2026-02-30]`), Kuhn's bipartite matching with ordinal string comparison (`-ceq`) for `CK-01`, `CK-05`/`CK-07` diary waivers, dynamic `AC3` spec-ID consistency checking against `design-docs/specs/write-checkpoint-artifacts.md`, NUL-delimited `-c core.quotePath=false` git reads, and exit codes `0`/`1`/`2`.
- D3 Encoding and CRLF strategy:
  - Read and write scratch fixture files using `[System.Text.UTF8Encoding]::new($false)`, capture git stdout via `[System.Diagnostics.Process]` with UTF-8 `StandardOutputEncoding` (setting `$PSNativeCommandUseErrorActionPreference = $false` so expected non-zero native `git` exits such as missing paths or `disambiguate` misses never throw terminating `NativeCommandError` under `$ErrorActionPreference = 'Stop'`), and strip `\r` in `Get-SpecIds` and `Get-CanonicalHeader`.
  - For Windows Git Bash (`core.autocrlf=true`) compatibility on `.md` inputs and `.sh` scripts: update `tests/test-write-checkpoint-artifacts.sh` `extract_spec_ids` and `extract_header` to strip trailing `\r` (`sub(/\r$/, "")`) with new CRLF-spec/policy fixtures (approved as part of the plan/implement request per `D12` in `ai-customization.md`), and add `*.sh text eol=lf` to `.gitattributes` if the live `win11` `core.autocrlf=true` test shows Git Bash rejects CRLF `.sh` line endings (preserving existing `tests/run-all.sh` and `sync-agents-md` behavior).
- D4 Validation integration: extend `tests/verify-powershell-scripts.ps1` by resolving `Join-Path (Join-Path $WorkflowDir 'tests') 'test-write-checkpoint-artifacts.ps1'`, adding it to the parser loop, setting `$PSNativeCommandUseErrorActionPreference = $false` at script scope in `verify-powershell-scripts.ps1` (restoring the caller's value on exit) so all expected non-zero native calls (including `path-probe.ps1` and `& $realPwsh -NoProfile -ExecutionPolicy Bypass -File $checkpointPs1`) never throw `NativeCommandError` under a caller's `$true` preference, capturing `$cpRc = $LASTEXITCODE`, and calling `Check 'checkpoint-artifacts ps1 exits 0' ($cpRc -eq 0)` so a failure records in `$script:failures` and exits `1` cleanly with a `FAILED:` summary. Keep `tests/run-all.sh` Bash-only on Linux (`pwsh` absent).
- D5 Documentation and ADR: update `ai-customization.md` (add the `pwsh` command next to the Bash command in `### Rule: WRITE-CHECKPOINT artifacts are checked mechanically`), `design-docs/specs/write-checkpoint-artifacts.md` (`## Preconditions` and `## Source Anchor`), `docs/protocol-validation-system.md` (mention the `.ps1` counterpart), `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`, and add one terse ADR entry plus `ADR-INDEX` line to `design-docs/protocol-decisions.md` (required by `ai-policy-meta.md` for a new script interface).
- D6 Release: none, and no announcement (`vX.Y.Z`), per explicit user instruction.

## Deltas

- Create `tests/test-write-checkpoint-artifacts.ps1` implementing `Invoke-CheckpointTransition`, `Invoke-GitMode`, spec-ID consistency verification, and the full 68-case self-test suite:
  - `21` `AC1` controls: all `18` Bash controls (including CRLF/trailing whitespace, BOM, `300` multibyte `é`, waivers, bulleted and overlapping archives) plus `300`-rune non-BMP (`U+1F600`, `600` UTF-16 code units) control, CRLF spec/policy header extraction control, and `[2026-02-30]` calendar-arithmetic parity control.
  - `26` `AC2` assertions: all `25` Bash assertions (including combined empty-before-context `CK-05`+`CK-07`, numeric-string `1` vs `01`, and empty progress) plus `301`-rune non-BMP mutant failing `CK-05`.
  - `3` `AC3` spec/script drift checks (live spec pass, mismatched spec reject, drifted `.ps1` script reject).
  - `18` `AC4` CLI/git checks: all `13` Bash CLI checks (`-Live`, `-Range`, `-ExpectCheckpoint`, legacy/spaced/non-ASCII/renamed diaries, headerless diary exit `2`, headerless base exit `2`, outside-git exit `2`, midnight boundary) plus `-Help` exit `0`, orphaned `-ExpectCheckpoint` exit `2`, `-Range`+`-Live` conflict exit `2`, positional `-Range HEAD~1 HEAD` exit `2`, and unknown argument exit `2`.
- Edit `tests/test-write-checkpoint-artifacts.sh` (and `.gitattributes` with `*.sh text eol=lf` if required by `win11` `core.autocrlf=true` Git Bash run): strip `\r` in `extract_spec_ids` and `extract_header`, adding CRLF-spec and CRLF-policy fixture checks (and matching non-BMP cases if keeping parity).
- Edit `tests/verify-powershell-scripts.ps1`: resolve `tests/test-write-checkpoint-artifacts.ps1` via `$WorkflowDir`, include it in the parser loop, run it via `$realPwsh`, capture `$LASTEXITCODE`, and register its pass/fail inside `$script:failures`.
- Edit `ai-customization.md`: add the `pwsh -NoProfile -File tests/test-write-checkpoint-artifacts.ps1 -Live -ExpectCheckpoint` command option to `### Rule: WRITE-CHECKPOINT artifacts are checked mechanically`.
- Edit `design-docs/specs/write-checkpoint-artifacts.md`: note `tests/test-write-checkpoint-artifacts.ps1` in `## Preconditions` and `## Source Anchor` (leaving `## Failure Modes` `CK-01`..`CK-07` IDs unchanged).
- Edit `docs/protocol-validation-system.md` and `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`: reference `tests/test-write-checkpoint-artifacts.ps1` beside `tests/test-write-checkpoint-artifacts.sh`.
- Edit `design-docs/protocol-decisions.md`: add one terse ADR entry and matching `ADR-INDEX` line for the PowerShell 7 checkpoint-checker script interface.

## Acceptance Criteria

- AC1: PowerShell 7 fixture parity. Assertion: `pwsh -NoProfile -ExecutionPolicy Bypass -File tests/test-write-checkpoint-artifacts.ps1` on `win11` exits `0` with all 68 control (`21`), mutant (`26`), spec-consistency (`3`), and CLI `-Help`/`-Live`/`-Range`/positional/invalid-arg (`18`) cases passing (`0` failed), including 300/301 non-BMP rune and `[2026-02-30]` parity cases.
- AC2: PowerShell 7 live/range execution under `core.autocrlf=true`. Assertion: in a `core.autocrlf=true` clone on `win11`, `pwsh -NoProfile -File tests/test-write-checkpoint-artifacts.ps1 -Live` reports `PASS: no checkpoint transition` (exit `0`) when clean, `-Live -ExpectCheckpoint` exits `1` when clean and `0` on a valid uncommitted checkpoint, and `-Range -BeforeRev HEAD~1 -AfterRev HEAD` passes/fails identically to the Bash checker.
- AC3: Bash checker verified on Windows Git Bash under `core.autocrlf=true`. Assertion: `"C:\Program Files\Git\bin\bash.exe" tests/test-write-checkpoint-artifacts.sh` (including CRLF spec/policy fixture checks) and `--live` run cleanly inside the `core.autocrlf=true` clone on `win11` and exit `0`.
- AC4: PowerShell parse and regression suite pass on `win11`. Assertion: `pwsh -NoProfile -ExecutionPolicy Bypass -File tests/verify-powershell-scripts.ps1` exits `0` with `ALL CHECKS PASSED`, including parser validation of `tests/test-write-checkpoint-artifacts.ps1` and checking its exit code inside `$script:failures` (verified also under `$PSNativeCommandUseErrorActionPreference = $true` by testing that a simulated child failure records into `$script:failures`, prints `FAILED:`, and exits `1` rather than throwing `NativeCommandError`).
- AC5: Linux gates and docs checks stay green. Assertion: `bash tests/run-all.sh` (`42/42`), `bash support-files/validate-protocol.sh` (`8/8`), `bash support-files/audit-slides.sh` (`93/0`), `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint` (on the branch checkpoint), `shellcheck -S warning` (on any modified `.sh`), and `markdownlint-cli2` over all changed markdown files report `0` errors.
- AC6: Customization and docs updates exist without a release. Assertion: `git tag` and `docs/announcements/` have no new release tag or announcement, `ai-customization.md` names both `.sh --live --expect-checkpoint` and `.ps1 -Live -ExpectCheckpoint`, and the ticket closes to `ai/issues/closed/` with the plan attached.

## Verification

- Red first: write the `tests/test-write-checkpoint-artifacts.ps1` test harness first with the `CK-01`..`CK-07` checks stubbed, run it on `win11` via WinRM to confirm red-first mutant failures, then implement all checks until all 68 cases pass on `win11`.
- Run `tests/test-write-checkpoint-artifacts.sh` (Git Bash) and `tests/verify-powershell-scripts.ps1` (`pwsh` 7, including under `$PSNativeCommandUseErrorActionPreference = $true`) in a `core.autocrlf=true` checkout on `win11`, plus a live git transition test (`-Range -BeforeRev ... -AfterRev ...` and `-Live`) on `win11` and a full negative verifier check under `$PSNativeCommandUseErrorActionPreference = $true` confirming child failure prints `FAILED:` and exits `1`.
- On Linux: run `bash tests/run-all.sh`, `bash support-files/validate-protocol.sh`, `bash support-files/audit-slides.sh`, `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`, `shellcheck -S warning` on `tests/test-write-checkpoint-artifacts.sh`, and `markdownlint-cli2` on all changed `.md` files.
- Run implementation peer review (`STEP-REVIEW`) until `APPROVED`, close the ticket, checkpoint, commit, squash-merge, push `origin/master`, and only after pushing shut down `win11`.

## Peer Review Log

- Round 1, `ai/code-review-reports/2026-12-10_13-37_review-31.md`: CHANGES REQUESTED (0 Critical, 7 Major, 2 Minor). Fixed in this revision: added explicit Windows CRLF strategy (`sub(/\r$/, "")` in Bash `extract_spec_ids`/`extract_header` with `D12` note, plus `.gitattributes` fallback check on `win11`); enumerated exact baseline path list and clean-tree verification in `Close Sequence`; specified `-Help` exit `0` and invalid CLI combination exit `2` rules (`D1`); fixed exact case counts (`18+25+3+13=59` baseline plus `8` new cases = `67`); wired `tests/test-write-checkpoint-artifacts.ps1` exit code into `verify-powershell-scripts.ps1` `$script:failures` with `$PSNativeCommandUseErrorActionPreference = $false`; added 300/301 non-BMP rune control and mutant cases; switched `CK-03` from `DateTime.ParseExact` to `Get-DaysFromCivil` integer math matching Bash parity; fixed User Knowledge citation attribution in `Evidence`; documented `AC3` ID-only drift limitation in `Risks`.
- Round 2, `ai/code-review-reports/2026-12-10_13-40_review-32.md`: CHANGES REQUESTED (0 Critical, 2 Major, 1 Minor). Fixed in this revision: aligned `AC2` and Verification to named `-Range -BeforeRev ... -AfterRev ...` matching `D1` (rejecting positional tokens with exit `2`); moved `$PSNativeCommandUseErrorActionPreference = $false` `try`/`finally` guard into `tests/verify-powershell-scripts.ps1` (`D4`) and updated `AC4`/Verification to test child failure under `$PSNativeCommandUseErrorActionPreference = $true`; added `tests/test-write-checkpoint-artifacts.sh` and `.gitattributes` (if modified) to Rollback.
- Round 3, `ai/code-review-reports/2026-12-10_13-42_review-33.md`: CHANGES REQUESTED (0 Critical, 2 Major). Fixed in this revision: added `[CmdletBinding(PositionalBinding=$false)]` to `D1` with an explicit `-Range HEAD~1 HEAD` exit-`2` check (`68` total cases: `21+26+3+18`); set `$PSNativeCommandUseErrorActionPreference = $false` at script scope in `tests/verify-powershell-scripts.ps1` (`D4`) covering all expected non-zero native calls including `path-probe.ps1` and testing the full verifier under `$PSNativeCommandUseErrorActionPreference = $true`.
- Round 4, `ai/code-review-reports/2026-12-10_13-43_review-34.md`: **APPROVED** (0 Critical, 0 Major, 0 Minor). Ready to implement.

## Risks and Rollback

- WinRM / encoding drift: Windows console defaults to non-UTF-8 encodings; mitigated by explicit UTF-8 `ProcessStartInfo` stdout capture and BOM-free `UTF8Encoding($false)` file I/O, verified live on `win11`.
- Dual-implementation drift: future edits to `CK-01`..`CK-07` must update both `.sh` and `.ps1`. Note that matching `CK-NN` IDs (`AC3`) detects ID additions or removals only, not behavioral drift between `.sh` and `.ps1`; parity rests on executing the full shared fixture/mutant matrix in both scripts plus `ai-customization.md` rules until the `2027-01-10` review.
- `win11` password prompt: `windows-win11-vm-powershell-testing.md` notes WinRM requires the guest password interactively (never stored in files); if WinRM auth cannot complete unattended, pause and ask the user rather than guessing or faking Windows results.
- Rollback: delete `tests/test-write-checkpoint-artifacts.ps1` and revert edits in `tests/verify-powershell-scripts.ps1`, `tests/test-write-checkpoint-artifacts.sh`, `.gitattributes` (if changed), `ai-customization.md`, `design-docs/specs/write-checkpoint-artifacts.md`, `docs/protocol-validation-system.md`, `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`, and `design-docs/protocol-decisions.md`.

## Close Sequence

- Repo: `KamranAzeem/Simple-AI-Workflow`, local clone at the project root.
- Base ref: `master`. Merge mode: `direct` (squash), from `## Merge Policy` in `ai-customization.md`.
- Baseline: lint `ai/plans/powershell-7-equivalent-for-write-checkpoint-checker.md` and `ai/issues/open/powershell-7-equivalent-for-write-checkpoint-checker.md`, verify `git status --short` matches that exact two-file path list (any prior checkpoint must already be committed), commit them as `chore(plans): record approved PowerShell 7 checkpoint-checker plan`, and verify `git status --short` is clean before opening the branch.
- Branch to create at implementation: `feature/powershell-checkpoint-checker`.
- Ticket: move `ai/issues/open/powershell-7-equivalent-for-write-checkpoint-checker.md` to `ai/issues/in-progress/` on branch open; at close attach this plan under `## Implementation Plan`, replace the active link with `Plan attached below.`, move to `ai/issues/closed/powershell-7-equivalent-for-write-checkpoint-checker.md`, and delete this plan file in the branch commit.
- Release: none (explicit user constraint: no release tag, no announcement). Record the change in squash commit `feature(tests): add PowerShell 7 checkpoint-artifacts checker` and in the checkpoint.
- Evidence before merge: `tests/test-write-checkpoint-artifacts.ps1` 68/68 on `win11`, `tests/test-write-checkpoint-artifacts.sh` passing under Git Bash on `win11` (`core.autocrlf=true`), `tests/verify-powershell-scripts.ps1` passing on `win11`, `tests/run-all.sh` 42/42, `validate-protocol.sh` 8/8, `audit-slides.sh` 93/0, `shellcheck -S warning` 0, `markdownlint-cli2` 0, `tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint` passing, and an `APPROVED` implementation review.
- Terminal gate: confirm branch `>= 1` commit ahead of `master` and tree clean, squash-merge to `master`, delete the branch, push `origin/master`, make no post-merge commit, and shut down `win11` only after `origin/master` push succeeds.
```
