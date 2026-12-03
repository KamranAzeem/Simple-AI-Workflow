Reported: 2026-12-03
Reporter: Kamran Azeem
IssueType: Defect/Bugfix
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: test-sync-init.sh aborts on the dangling-symlink fixture in Git Bash for Windows

Description:

The full `tests/test-sync-init.sh` run reaches the dangling `AGENTS.md` fixture and aborts before the later PowerShell guard.

Verified VM evidence:

- Git Bash 5.3.15 runs the script from the `win11` clone.
- `ln -s missing <work>/symlink-agents/AGENTS.md` fails with `No such file or directory` even though the destination parent exists.
- A direct smoke test reproduces the same `ln` behavior.
- The failure is unrelated to `sync-agents-md.ps1` and the #14 parser fix.

Expected:

- The test handles platforms where a dangling symlink cannot be created.
- Linux behavior remains covered.
- A Windows skip or equivalent positive check is visible and does not hide later tests.
