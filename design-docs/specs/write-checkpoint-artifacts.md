# Write-Checkpoint Artifacts Contract

## Contract

- Every transition between a base tree and an after tree of `ai/state/*.md` and `ai/daily-checkpoints/*.md` preserves mechanical invariants `CK-01` through `CK-09`.
- Both `PROCEDURE WRITE-CHECKPOINT` and `PROCEDURE REPAIR-STATE-FILES` write these files, so the invariants accept what both may do (BOM and CRLF normalization, header or title normalization, entry reordering, archiving, and item condensation) and reject what neither may do.
- Normalization drops a leading UTF-8 BOM, strips carriage returns, and removes trailing horizontal whitespace before comparison; character lengths count Unicode characters rather than UTF-8 bytes.
- An item line is a non-empty line strictly after the `<!-- STATE-FILE-HEADER: <type> END -->` marker that is not an ATX heading. A progress entry is an item line starting with `[YYYY-MM-DD]`.
- A state file counts as changed only when its item lines differ as a multiset, so a header-only or reorder-only repair counts as a no-op for `CK-06`.
- A waiver line in appended diary content (`Checkpoint checker accepted: CK-05 <state file name> | <item line>` or `Checkpoint checker accepted: CK-07 <state file name> | <token> | <item line>`) excuses one exact offending line in one state file (and one token for `CK-07`) when an item is genuinely `not condensable` or a non-metadata identifier collides with a commit hash.
- Out of scope (non-goals): canonical header and diary title checks (owned by `support-files/validate-protocol.sh`), prose quality, knowledge capture and updates, chat reports, same-day `progress.md` entry order, `next-steps.md` item order, unquoted or non-local hashes and branch/push text (`CK-07` checks backticked local commit hashes only), and LLM transcript properties such as not reading state files during recovery.
- Compound-window limit (`D10`): `--live` compares the working tree against `HEAD`, so a line added by one checkpoint and deleted by a second checkpoint before one commit escapes `CK-01`, and the second checkpoint's own diary heading is not required separately under `--expect-checkpoint`.

## Preconditions

- `tests/test-write-checkpoint-artifacts.sh` runs fixture tests by default, or checks a git transition via `--range BEFORE_REV AFTER_REV [DATE] [--expect-checkpoint]` or `--live [DATE] [--expect-checkpoint]`.
- `tests/test-write-checkpoint-artifacts.ps1` provides the PowerShell 7 equivalent (`-Range -BeforeRev <rev> -AfterRev <rev|WORKTREE> [-Date YYYY-MM-DD] [-ExpectCheckpoint]`, `-Live [-Date YYYY-MM-DD] [-ExpectCheckpoint]`, or `-Help`).
- `DATE` defaults to the date of the newest `ai/daily-checkpoints/YYYY-MM-DD.md` in the after tree.
- Both trees contain `ai/state/context.md`, `ai/state/progress.md`, and `ai/state/next-steps.md` with their canonical `END` markers; any existing checked diary file also carries its `END` marker (a diary absent from the base tree counts as empty).
- For a header-less base broken manually, recovery runs `repair state files`, commits that repair alone, then checkpoints and re-runs the check; `--range <revision> WORKTREE` inspects read-only against a header-bearing revision.

## Scenario

1. Build control and mutant fixture trees in a temporary directory, extracting canonical headers from `ai/policies/ai-policy-common.md`, plus a temporary git repository for range, live, and `CK-07` commit-resolution checks.
2. Run the checker on the control trees (`AC1`) and assert exit `0`.
3. Run the checker on the known-bad mutants (`AC2`) and assert exit `1` with the matching `FAIL CK-NN` line.
4. Compare the `CK-NN` ID set in this file's `## Failure Modes` section against the checker's implemented ID set (`AC3`).
5. Exercise `--live`, `--range`, `--expect-checkpoint`, no-op transitions, midnight-boundary multi-diary selection, and exit `2` error cases in the temporary git repository (`AC4`).

## Asserted Artifacts

- Control trees exit `0`, and unchanged trees without `--expect-checkpoint` emit `PASS: no checkpoint transition`.
- Each mutant exits `1` with `FAIL CK-NN <file>: <reason>`.
- Unusable inputs (non-git directory, invalid revision, missing state file, or missing header `END` marker in a state file or existing checked diary) exit `2` with an explicit recovery message.
- Spec-consistency check passes against `design-docs/specs/write-checkpoint-artifacts.md` and fails when an ID is missing or added.

## Failure Modes

- `CK-01`: every before `progress.md` item line absent from the after file must appear verbatim (or prefixed by a single Markdown bullet `-` or `*` followed by whitespace) in the content appended to changed diaries in this transition (counted as a multiset). Message: `FAIL CK-01 ai/state/progress.md: removed entry missing from appended diary`.
- `CK-02`: `progress.md` entry dates must not decrease from top to bottom. Message: `FAIL CK-02 ai/state/progress.md: entry dates out of chronological order`.
- `CK-03`: no `progress.md` entry may be dated more than 14 days before `DATE`. Message: `FAIL CK-03 ai/state/progress.md: entry older than 14 days`.
- `CK-04`: no item line in the after `next-steps.md` may be a ticked item (`- [x]` or `- [X]`) or a struck-through item (`~~...~~`). Message: `FAIL CK-04 ai/state/next-steps.md: completed or struck-through item present`.
- `CK-05`: no new item line in `context.md`, `progress.md`, or `next-steps.md` may exceed 300 characters unless byte-equal to a before line or waived in appended diary content. Message: `FAIL CK-05 ai/state/<file>: new item line exceeds 300 characters`.
- `CK-06`: for each changed diary, the normalized before content from its first `##` heading onward must be a prefix of the normalized after content from its first `##` heading onward; when any state file changed, at least one changed diary must gain a `##` heading; with `--expect-checkpoint`, `ai/daily-checkpoints/<DATE>.md` must itself gain a `##` heading. Message: `FAIL CK-06 <diary-or-state>: <reason>`.
- `CK-07`: no new item line in `context.md`, `progress.md`, or `next-steps.md` may contain a backticked 7-to-40-character hex token that resolves to a commit in the repository unless waived in appended diary content. Message: `FAIL CK-07 ai/state/<file>: backticked commit hash present`.
- `CK-08`: no line in the content appended to a changed diary may exceed 300 characters, except a waiver line and any line under a `##` or `###` heading that starts with `Archived progress entries` or `Condensed originals`. Message: `FAIL CK-08 ai/daily-checkpoints/<date>.md: appended line exceeds 300 characters`.
- `CK-09`: no appended heading of level two or deeper may start with `Current position`, `Next steps`, or `Transaction log`, because the checkpoint report stays in chat. Message: `FAIL CK-09 ai/daily-checkpoints/<date>.md: appended section has a report heading`.

## Source Anchor

- `ai/procedures/write-checkpoint.md` (`STEP-ATOMIC-WRITE`, `STEP-SEQUENTIAL-WRITE-ORDER`, `STEP-DAILY-CHECKPOINT-FILE`, `STEP-STATE-FILE-TRIMMING`).
- `ai/procedures/repair-state-files.md` (`STEP-REPAIR-STATE`).
- `ai/policies/ai-policy-common.md` (`## State File Ownership Protocol`, `### Canonical State-File Headers`).
- `tests/test-write-checkpoint-artifacts.sh`.
- `tests/test-write-checkpoint-artifacts.ps1`.
