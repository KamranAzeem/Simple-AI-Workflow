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
Planned at `ai/plans/powershell-7-equivalent-for-write-checkpoint-checker.md` (branch to open on implementation: `feature/powershell-checkpoint-checker`, no release/announcement).
