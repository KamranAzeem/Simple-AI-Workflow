Reported: 2026-12-03
Reporter: Kamran Azeem
IssueType: Defect/Bugfix
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: path-probe.ps1 returns incorrect status for missing paths and times out on existing paths

Description:

`support-files/path-probe.ps1` violates its documented exit contract on the Windows VM.

Verified VM evidence:

- `win11` is a clean Windows 11 VM at the current workflow baseline.
- Under PowerShell 7.7.0, an existing directory exits 0, but a missing directory also exits 0.
- Under Windows PowerShell 5.1, the same existing directory exits 124 at the default 3-second timeout.
- With `PATH_PROBE_TIMEOUT=10`, Windows PowerShell 5.1 completes, but the missing directory still exits 0.
- The job error from `Get-ChildItem` is suppressed by `Receive-Job -ErrorAction SilentlyContinue`, and the script exits 0 without checking the completed job's failure state.
- This is separate from GitHub #14 and the `sync-agents-md.ps1` parser defect.

Expected:

- Existing readable directory: exit 0.
- Missing or unreadable directory: exit 1.
- A job that exceeds the configured timeout: exit 124.

---
2026-12-04
Planned at `ai/plans/powershell-path-probe-returns-wrong-status.md` (depth: Context plus acceptance criteria, S, target release `v7.12.5`). Verified live `win11` baseline at `2df2d6e`: missing directory exits `0` on both `pwsh` 7.7.0 and `powershell` 5.1.26100.7920; `[PowerShell]::Create()` runspace prototype verified `0`/`1`/`124` in both shells. Plan peer review APPROVED (Round 2, `ai/code-review-reports/2026-12-04_17-55_review-224.md`).
