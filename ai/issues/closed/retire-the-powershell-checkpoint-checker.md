Reported: 2026-12-13
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Retire the PowerShell 7 checkpoint checker, because it is development tooling

Description:

Problem: `tests/test-write-checkpoint-artifacts.ps1` is the PowerShell 7 copy of the Bash checkpoint checker. It only helps develop the protocol, and no end user runs it. The user's direction (2026-12-13): the Windows 11 VM and PowerShell are for end-user scripts only, and no development work needs Windows.

Goal: remove the PowerShell checker and every mention of it, and keep the Bash checker as the only checkpoint checker.

Scope to settle while grilling:

- Delete `tests/test-write-checkpoint-artifacts.ps1`.
- Remove its call from `tests/verify-powershell-scripts.ps1` (line 72 names it), which is an end-user script test, so the edit needs care.
- Remove the PowerShell mentions from `design-docs/specs/write-checkpoint-artifacts.md` (lines 17 and 55). That spec is protected, so the edit needs the user's approval.
- Move the 2026-12-10 ADR "Checkpoint artifact checker provides a PowerShell 7 equivalent for Windows 11" from `design-docs/protocol-decisions.md` to the archive, with its `ADR-INDEX` line, and add a short entry that records the retirement.
- Remove the mention from `docs/protocol-validation-system.md` (line 65).
- Remove the mention from the codebase skeleton map `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` (line 25).
- Leave the history lines in `ai/state/progress.md` and the daily diary as they are.

Already done: the two mentions in `ai-customization.md` (the Windows rule and the checkpoint rule) were removed on 2026-12-13.

Acceptance criteria:

- The PowerShell checker file is gone and nothing in the repository names it, apart from history lines.
- `bash tests/run-all.sh` and `bash support-files/validate-protocol.sh` pass.
- `tests/verify-powershell-scripts.ps1` still covers the end-user PowerShell scripts.

Related: `ai-customization.md`, `design-docs/protocol-decisions.md`, `design-docs/specs/write-checkpoint-artifacts.md`.

2026-12-14: Grilled. The user approved removing lines 17 and 55 from the protected spec, chose no release, and asked to fix the stale `CK-01` through `CK-07` range in `docs/protocol-validation-system.md` in this ticket.

2026-12-14: Plan written (size S, no release). Plan review was not required by the policy; the user asked for one. Round 1 CHANGES REQUESTED (review-67), round 2 CHANGES REQUESTED (review-68), round 3 APPROVED (review-69). Plan attached below.

2026-12-14: Implemented on `feature/retire-powershell-checkpoint-checker` (no release). Implementation review APPROVED in round 1 (review-70). `tests/verify-powershell-scripts.ps1` passed on `win11` against the fetched work commit: 85 PASS, 0 FAIL, 2 SKIP. Suite 33 of 33 and validator 8 of 8 on Linux.

## Implementation Plan

# Plan: Retire the PowerShell checkpoint checker

Max review rounds: 3

## Goal

The Bash checker `tests/test-write-checkpoint-artifacts.sh` is the only checkpoint checker. The PowerShell 7 copy `tests/test-write-checkpoint-artifacts.ps1` is deleted, and no live file names it. `tests/verify-powershell-scripts.ps1` keeps covering the end-user PowerShell scripts. `docs/protocol-validation-system.md` also loses its stale `CK-01` through `CK-07` range. Ticket: `ai/issues/open/retire-the-powershell-checkpoint-checker.md` (it moves to `in-progress/` at preflight; AI size estimate `S`, tests, a spec line, docs, one ADR; no policy or procedure text; no release).

## Evidence

Files read in full this session (line counts): the ticket (39 with the dated entries), `tests/verify-powershell-scripts.ps1` (442), `design-docs/specs/write-checkpoint-artifacts.md` (55), `docs/protocol-validation-system.md` (65), `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` (81), `ai-customization.md` (74), `ai-policy-issue-management.md` (216), `ai-policy-thinking-modes.md` (86), `ai-policy-codebase-examination.md` (171), `ai-policy-code-review.md` (185), and the 19 procedures. Read in part: `design-docs/protocol-decisions.md` lines 745 to 765 (the ADR to move), the archive tail, and `tests/test-write-checkpoint-artifacts.ps1` only by its header lines (it is deleted, not edited). The ticket's line numbers are stale: it says doc line 65 and map line 25, and the live lines are 56 and 28 and 55.

Reference search, live files, history excluded (announcements, closed tickets, diaries, review reports, the ADR archive, and the git-ignored `ai/artifacts/`, where `2026-12-10_21-00_six-hour-run-and-smb-analysis.md` names the file at lines 14 and 80):

- `tests/test-write-checkpoint-artifacts.ps1` is named by path in `tests/verify-powershell-scripts.ps1` (line 72), which then uses its variable `$checkpointPs1` (lines 74, 419, 424); it is named in `design-docs/specs/write-checkpoint-artifacts.md` (lines 17 and 55), `docs/protocol-validation-system.md` (line 56), `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` (lines 28 and 55), `design-docs/protocol-decisions.md` (the ADR at line 755 and its index line 148), and itself. No Bash test, `tests/run-all.sh`, or validator names it (`validate-protocol.sh` mentions only `path-probe.ps1` and `sync-agents-md.ps1`).
- State files name it as history or status: `ai/state/progress.md` line 89 (history, stays), `ai/state/context.md` line 30 ("the PowerShell 7 checker is being retired") and `ai/state/next-steps.md` line 34 (this ticket). The checkpoint updates these two, not the build.
- `docs/announcements/v7.23.0.md` line 11 says "Bash and PowerShell 7". It is a released announcement and stays as history.
- `.gitattributes` keeps `*.sh text eol=lf`. The `\r` stripping in the Bash checker also serves the Bash checker, so it stays.
- The spec lists nine rules, `CK-01` through `CK-09`. `docs/protocol-validation-system.md` line 56 says `CK-01` through `CK-07` and omits the 300-character diary-line rule and the no-copied-report-heading rule.

Windows: `virsh -c qemu:///system list --all` shows `win11` shut off. The user knowledge file `windows-win11-vm-powershell-testing.md` says how to start and reach it.

Map: `codebase-skeleton-map-simple-ai-workflow.md` is `Last examined: 2026-12-14`. The freshness check reports changed (commits today touch mapped paths), so the map is an index only.

Closing impact read on this draft: it found the doc range above (the user asked to fix it in this ticket), the spec line 55 (in the Deltas), and the two knowledge-map lines (28 and 55, in the Deltas). Each file the plan creates or deletes was checked: only the new ADR entry is created. Customization rules that apply: the 3-round cap, the checkpoint checker after the checkpoint, the meta policy's ADR rule, and the Windows rule (this change edits a PowerShell file, so a real run on `win11` is required). `## Docs-Only Changes` does not apply (tests, a spec, and an ADR change). The checker rule in `ai-customization.md` needs no change; the 2027-01-10 review stays.

## Depth

Context plus acceptance criteria (size `S`). No HLD or LLD. The change touches no `AGENTS.md`, policy, or procedure, is not `L` or `XL`, and is not architectural, so the policy does not require plan review. The user asked for one anyway; see the Peer Review Log.

## Context

The ticket scope was settled before this plan and is not reopened. On 2026-12-14 the user approved removing lines 17 and 55 from the protected spec (no rule changes) and chose no release. The user also asked on 2026-12-14 to fix the stale `CK-01` through `CK-07` range in `docs/protocol-validation-system.md` in this ticket. Not covered, for the user to decide: nothing now exercises the Bash checker under Windows. The 2026-12-13 direction says no development work needs Windows.

## Decisions (ADR)

- D1: Delete `tests/test-write-checkpoint-artifacts.ps1`.
- D2: In `tests/verify-powershell-scripts.ps1`, remove the `$checkpointPs1` variable, remove it from the required-files list and from the parse loop, and remove the `=== checkpoint-artifacts ps1 ===` block and its one check. Change nothing else in that file.
- D3: In the spec, delete line 17 and line 55 only. No `CK` rule, no ID, and no other text changes.
- D4: In `docs/protocol-validation-system.md` line 56, drop the PowerShell parenthetical and the `-Range` / `-Live` pair, and replace the range "`CK-01` through `CK-07`" with the plain list of what the spec rules check, with no range and no count, so it cannot go stale again. Add the two missing rules, using the phrases "appended diary line" (the 300-character limit) and "copied report heading".
- D5: In the codebase skeleton map, remove the PowerShell checker from the `tests/` line (line 28) and from the spec dependency line (line 55). These are small corrections and not a map refresh.
- D6: Move the 2026-12-10 ADR "Checkpoint artifact checker provides a PowerShell 7 equivalent for Windows 11" and its `ADR-INDEX` line from `design-docs/protocol-decisions.md` to the end of `design-docs/protocol-decisions-archive.md`, unchanged.
- D7: Add one ADR entry, headed "2026-12-14: The PowerShell 7 checkpoint checker is retired because development tooling runs on Linux only", as the last heading and the last `ADR-INDEX` line. It records the retirement, the spec edit, that the Bash checker is the only checker, and that it supersedes the archived entry of 2026-12-10, which it names by date only. It does not name the deleted file path.
- D8: No release: no tag, no announcement, no banner. Squash merge to `master`. The commit type is `chore`.
- D9: Final wording of the ADR and the doc line is set at implementation within these limits: terse Decision, Context, and Consequences prose, no file lists, no count tables, and no banned word.

## Deltas

- Deleted (D1): `tests/test-write-checkpoint-artifacts.ps1`.
- Edited (D2): `tests/verify-powershell-scripts.ps1`.
- Edited (D3): `design-docs/specs/write-checkpoint-artifacts.md`.
- Edited (D4): `docs/protocol-validation-system.md`.
- Edited (D5): `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`.
- Edited (D6, D7): `design-docs/protocol-decisions.md` and `design-docs/protocol-decisions-archive.md`.
- Order: start `win11` once and keep it running until the push. Delete the checker and edit `verify-powershell-scripts.ps1`. Edit the spec, the doc, and the map. Move and add the ADRs. Run the Linux checks. Commit the work on the branch, because the guest only receives committed code. Fetch that branch into the guest clone, run `verify-powershell-scripts.ps1` there, and record the fetched commit hash. Then run the implementation review. When a review fix changes the PowerShell file again, commit it and run the Windows check again.

## Acceptance Criteria

- AC1 (checker gone, no live mention): `test -e tests/test-write-checkpoint-artifacts.ps1` fails, and `git grep -n 'test-write-checkpoint-artifacts\.ps1' -- . ':!ai/daily-checkpoints' ':!ai/code-review-reports' ':!ai/issues/open' ':!ai/issues/in-progress' ':!ai/issues/closed' ':!ai/plans' ':!docs/announcements' ':!design-docs/protocol-decisions-archive.md' ':!ai/state/progress.md'` prints nothing. Proved by those commands, which print lines today and so fail while a mention remains. Each excluded path is history or a work record (diaries, review reports, the ticket wherever it sits, the plan, released announcements, the ADR archive, the progress history), and the build edits no other path that names the file. `git grep` reads only tracked files, so ignored history such as `ai/artifacts/` cannot trip it. After the checkpoint, `grep -nE 'being retired|retirement is ticketed' ai/state/context.md` prints nothing, and `grep -c 'retire-the-powershell' ai/state/next-steps.md` prints `0` (the checkpoint deletes the finished item and does not mark it done), so no state file still calls the retirement pending.
- AC2 (no PowerShell checker wording left): `grep -rIniE 'powershell[^.]{0,40}(checker|equivalent|copy)|(checker|checkpoint)[^.]{0,40}powershell' design-docs/specs docs/protocol-validation-system.md ai/knowledge tests` prints nothing. Proved by that command, which matches the spec, the doc, and the map today.
- AC3 (Bash checker and suite intact): `bash tests/test-write-checkpoint-artifacts.sh` passes (its spec-consistency check still sees the same `CK` IDs), `bash tests/run-all.sh` passes, and `bash support-files/validate-protocol.sh` passes. Proved by those commands.
- AC4 (end-user PowerShell coverage kept): on `win11`, against the branch commit fetched into the guest clone, `pwsh -NoProfile -ExecutionPolicy Bypass -File .\tests\verify-powershell-scripts.ps1` exits 0 and prints `ALL CHECKS PASSED`, with its `sync`, `init`, `backup`, and `path-probe` sections still printing `PASS` lines. Proved by that run. The fetched commit hash is recorded in the evidence, and the absence of the `checkpoint-artifacts` section in the output proves the guest ran the new text and not a stale clone, because the section names printed on the guest match `grep -n '^Write-Host "===' tests/verify-powershell-scripts.ps1` on the committed file (17 sections after D2, 18 today), and the section count is recorded next to the commit hash. A leftover use of `$checkpointPs1` or a leftover required-files entry also fails the run (strict mode, missing file). Without a real Windows result, no Windows claim is made.
- AC5 (spec edit is only the two lines): `git diff --numstat master -- design-docs/specs/write-checkpoint-artifacts.md` prints `0` added and `2` removed, and `grep -c '^- .CK-0' design-docs/specs/write-checkpoint-artifacts.md` prints the same number as before the edit (9 today). Proved by those commands.
- AC6 (ADRs): each of these holds. `grep -c '^## 2026-12-10: Checkpoint artifact checker provides a PowerShell 7 equivalent' design-docs/protocol-decisions-archive.md` prints `1`. `grep -c 'Checkpoint artifact checker provides a PowerShell 7 equivalent' design-docs/protocol-decisions.md` prints `0` (heading and index line both gone, and the new entry names the old one only by date). `grep -cE '^(##|-) 2026-12-14: The PowerShell 7 checkpoint checker is retired because development tooling runs on Linux only$' design-docs/protocol-decisions.md` prints `2` (the heading and its index line; `0` today), and `grep '^## 20' design-docs/protocol-decisions.md | tail -1` prints that heading, so it is the last one. `bash tests/test-docs-links.sh` passes (it fails on a stale index or a duplicate heading in either file). Proved by those commands. The content is judged by the implementation review against D7.
- AC7 (doc range fixed): `grep -n 'CK-01. through' docs/protocol-validation-system.md` prints nothing, `grep -c 'appended diary line' docs/protocol-validation-system.md` and `grep -c 'copied report heading' docs/protocol-validation-system.md` each print `1`, and `markdownlint-cli2` reports 0 issues on the changed markdown files. Proved by those commands. The old line matches the first grep today.

## Verification

- Before the first edit: `bash tests/run-all.sh` and `bash support-files/validate-protocol.sh` on the clean tree, and `grep -c '^- .CK-0' design-docs/specs/write-checkpoint-artifacts.md`.
- After the build: the AC1 (first part), AC2, AC3, and AC5 to AC7 commands once, then the Windows run for AC4. After the checkpoint, run the second part of AC1.
- Run the checkpoint checker (`bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`) after the checkpoint.
- Run the validator once after the merge.
- Result, Linux: AC1 (first part), AC2, and AC5 to AC7 passed. AC3 passed: `bash tests/run-all.sh` 33 of 33 in 47 s (47 s before the edits as well) and the validator 8 of 8.
- Result, Windows (AC4): passed on `win11` against the fetched commit `6f1a07f`: 85 PASS, 0 FAIL, 2 SKIP, `ALL CHECKS PASSED`, 17 section headers (the committed file has 17), and no checkpoint-artifacts section.

## Peer Review Log

- Plan review is not required by the policy (no `AGENTS.md`, policy, or procedure change, size `S`, not architectural). The user asked for one on 2026-12-14, and the 3-round cap applies.
- Plan review, round 1 of 3: CHANGES REQUESTED (review-67; 0 Critical, 2 Major, 9 Minor, 3 Suggestions). Major 1: AC1 hit an ignored history file in `ai/artifacts/`, fixed by `git grep` and the history note in the Evidence. Major 2: the guest only gets committed code, fixed by a branch commit, the fetch, and the recorded commit hash in the Order and AC4. All Minor notes and the three Suggestions are applied (AC4 wording, AC5 against `master`, AC6 and AC7 as commands, the line counts, the ticket path, the state-file grep, the terminal gate and remote in the Close Sequence, and the supersede line in D7).
- Plan review, round 2 of 3: CHANGES REQUESTED (review-68; 0 Critical, 1 Major, 4 Minor, 2 Suggestions). Review-67 Major 2 and its other notes are resolved. Major: AC1 did not exclude the ticket's `in-progress/` location, fixed by excluding all three ticket directories. Minor notes applied: the Evidence wording for line 72 versus the variable, AC6 as counting commands with a failing baseline, the state-file check reworded to `being retired` and the ticket slug, and the Depth clause. Both Suggestions are applied.
- Plan review, round 3 of 3: APPROVED (review-69; 0 Critical, 0 Major, 2 Minor, 1 Suggestion). The review-68 Major and all its notes are resolved. The two Minor notes and the Suggestion are applied (the `retirement is ticketed` line in the state-file check, the item deleted and not marked done, and the 17-section count in AC4). The plan is ready to implement.
- Implementation review, round 1 of 3: APPROVED (review-70; 0 Critical, 0 Major, 2 Minor, 2 Suggestions). Both Minor notes stay as they are: the 74 KB size of the decision store predates this change, and the squash commit message is wrapped at the merge.

## Risks and Rollback

- Rollback: revert the squash commit. No data or schema changes.
- Loss of protection by decision: the Windows copy of the checker had its own parse and run coverage. It leaves with the copy. The user accepted this on 2026-12-13.
- Risk: the Windows run cannot start. Then the PowerShell edit stays unverified, I report it, and I make no Windows claim.
- Risk: the VM start needs about 8 GiB of the host's 15 GiB of RAM. The VM stays running until the push, as the Windows rule requires.
- Another ticket's waiting file under `ai/` lands in this commit. The carry rule accepts this.

## Close Sequence

- Repo: this repository (`Simple-AI-Workflow`).
- Base ref: `master`.
- Branch: `feature/retire-powershell-checkpoint-checker`, opened with the dirty `ai/` paths in place. No baseline commit.
- Merge mode: `direct` (`## Merge Policy`): squash merge, delete the branch, push to `origin`. The branch may carry several commits (the work commit before the Windows run, then review fixes and the close commit); one squash commit reaches `master`.
- Ticket: `ai/issues/open/retire-the-powershell-checkpoint-checker.md`, moved to `in-progress/` at preflight and to `closed/` in the branch commit with this plan attached.
- Release: none. No tag, no announcement, no banner.
- Evidence: the AC commands, the validator result, the Windows run output with the fetched commit hash, the checkpoint checker, the implementation review report, the terminal gate result (branch at least one commit ahead of `master`, clean tree), and the post-merge validator run.
