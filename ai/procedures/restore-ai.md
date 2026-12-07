# PROCEDURE RESTORE-AI: Restore project AI state from the latest backup archive

## Triggers

- restore ai
- restore ai state

1. **STEP-RESOLVE-BACKUP-SOURCE**: Resolve `[User AI Backups Directory]` (`**User AI Directory**` from `ai-customization.md`, default `[HOME]/.ai/`, plus `backups/`).
    - Run the shared bounded path probe (`bash support-files/path-probe.sh` on POSIX/Git Bash, or `support-files/path-probe.ps1` on Windows PowerShell) against `[User AI Backups Directory]`. If unreachable or missing, report the path and stop.
    - Derive both the raw `<parent>_<project>` prefix and the sanitized `<safe-parent>_<safe-project>` prefix (replacing characters outside `A-Za-z0-9._-` with `_`) for the current working directory.
2. **STEP-SELECT-AND-INSPECT-ARCHIVE**: Search `[User AI Backups Directory]` (non-recursive, regular files only, skip symlinks) for archives matching `<prefix>_YYYY-MM-DD_HH-MM.tar.gz` or `<prefix>_YYYY-MM-DD_HH-MM.zip` under either prefix.
    - Sort matches newest-first by the filename timestamp `YYYY-MM-DD_HH-MM` (using file modification time as tiebreaker). If no matching archive exists, report it and stop.
    - Compare the selected archive's timestamp and modification time against the current time and against the newest existing files in `ai/daily-checkpoints/` and `ai/state/`. If the backup is older than 24 hours or older than existing workspace files, warn the user explicitly how old the backup is and which newer workspace files exist.
    - Inspect all entries read-only before extracting:
        - **Linux/Git Bash (`.tar.gz`)**: `tar -tzf "$ARCHIVE"` (and check `tar -tvzf "$ARCHIVE"` for symlinks).
        - **Windows/PowerShell (`.tar.gz`)**: `tar.exe -tzf $Archive`.
        - **Windows/PowerShell (`.zip`)**: open with `Add-Type -AssemblyName System.IO.Compression.FileSystem; $zip = [System.IO.Compression.ZipFile]::OpenRead($Archive)` and list non-directory `FullName` entries normalized with `/` inside a `try { ... } finally { $zip.Dispose() }` block.
    - Reject and abort if any archive entry is empty, starts with `/`, `\`, or a Windows drive letter (`X:`), contains `..` as a path segment, escapes the project root via symlink, or sits outside `ai/` and `ai-customization.md`.
    - Partition valid file entries into `missing` (absent in the project root) and `already exists` (present in the project root).
3. **STEP-CONFIRM-RESTORE**: Present the selected archive path, timestamp, any age warning, the list of missing files to restore, and the list of existing files that will be left untouched.
    - Warn the user about restore implications: default `missing-only` mode restores deleted files without touching existing (including potentially corrupted) files, whereas opting into `overwrite` mode replaces newer workspace files with the older archive snapshot.
    - If zero files are missing and the user did not request overwrite mode, report that no archived files are missing and ask whether to cancel or run an overwrite restore.
    - Wait for explicit human approval before extracting.
4. **STEP-UNPACK-AND-VERIFY**: Extract only the approved set into the current project root:
    - **Default (`missing-only`)**: write the missing entry paths (one per line, UTF-8 without BOM) to a temporary file and extract only those paths:
        - **Linux/Git Bash (`.tar.gz`)**: `tar -xzf "$ARCHIVE" -C . -T "$MISSING_LIST"` (then remove `"$MISSING_LIST"`).
        - **Windows/PowerShell (`.tar.gz`)**: `tar.exe -xzf $Archive -C . -T $MissingList` (then remove `$MissingList`).
        - **Windows/PowerShell (`.zip`)**: open with `[System.IO.Compression.ZipFile]::OpenRead($Archive)`, verify each resolved destination path stays inside `(Get-Location).Path`, create missing parent directories, and extract only missing file entries via `[System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $dest, $false)`.
    - **Overwrite (only when explicitly approved)**: extract all entries over existing files (`tar -xzf "$ARCHIVE" -C .`, `tar.exe -xzf $Archive -C .`, or `Expand-Archive -LiteralPath $Archive -DestinationPath . -Force`).
    - Verify restored `ai-customization.md` and `ai/state/{context,progress,next-steps}.md` canonical headers and `ai/daily-checkpoints/`, and report the restored file list and any health warnings.
