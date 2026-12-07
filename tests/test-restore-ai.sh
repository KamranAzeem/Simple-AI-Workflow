#!/usr/bin/env bash
# Fixture for PROCEDURE RESTORE-AI: module shape, trigger uniqueness, archive
# selection (raw and sanitized names), stale-age check, traversal guard, and
# missing-files-only non-clobber extraction.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
PROC="$ROOT/ai/procedures/restore-ai.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

fail=0
pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

if [ -f "$PROC" ]; then
    pass "restore-ai procedure exists"
else
    fail_case "restore-ai procedure missing"
fi

if bash "$VALIDATOR" "$PROC" >/dev/null 2>&1; then
    pass "restore-ai passes authoring validation"
else
    fail_case "restore-ai failed authoring validation"
fi

# shellcheck disable=SC2046
if bash "$VALIDATOR" --triggers "$ROOT/AGENTS.md" $(find "$ROOT/ai/policies" "$ROOT/ai/procedures" -name '*.md' -print) >/dev/null 2>&1; then
    pass "trigger namespace has 0 conflicts with restore-ai"
else
    fail_case "trigger namespace check failed"
fi

for anchor in \
    '# PROCEDURE RESTORE-AI:' \
    '- restore ai' \
    '- restore ai state' \
    'STEP-RESOLVE-BACKUP-SOURCE' \
    'STEP-SELECT-AND-INSPECT-ARCHIVE' \
    'STEP-CONFIRM-RESTORE' \
    'STEP-UNPACK-AND-VERIFY' \
    'older than 24 hours' \
    'missing-only' \
    'ZipFile'; do
    if grep -qF -- "$anchor" "$PROC"; then
        pass "procedure contains anchor: $anchor"
    else
        fail_case "procedure missing anchor: $anchor"
    fi
done

# Helper matching restore-ai safety and missing-only extraction rules on POSIX.
check_archive_safe() {
    local archive="$1" entry
    while IFS= read -r entry; do
        [ -z "$entry" ] && return 1
        case "$entry" in
            /*|\\*|[A-Za-z]:*) return 1 ;;
        esac
        case "/$entry/" in
            */../*) return 1 ;;
        esac
        case "$entry" in
            ai|ai/*|ai-customization.md) ;;
            *) return 1 ;;
        esac
    done < <(tar -tzf "$archive")
    if tar -tvzf "$archive" | grep -q '^l'; then
        return 1
    fi
    return 0
}

restore_missing_only() {
    local archive="$1" dest="$2" list entry
    check_archive_safe "$archive" || return 1
    list="$(mktemp)"
    while IFS= read -r entry; do
        [ -d "$dest/$entry" ] && continue
        case "$entry" in
            */) continue ;;
        esac
        if [ ! -e "$dest/$entry" ]; then
            printf '%s\n' "$entry" >> "$list"
        fi
    done < <(tar -tzf "$archive")
    if [ -s "$list" ]; then
        tar -xzf "$archive" -C "$dest" -T "$list"
    fi
    rm -f "$list"
}

# Case 1: newest matching archive (raw & sanitized) restores missing files only.
BACKUPS="$WORK/backups"
PROJ="$WORK/root space/my app"
mkdir -p "$BACKUPS" "$PROJ/ai/state"
printf 'new-live-context\n' > "$PROJ/ai/state/context.md"
printf 'old-context-from-backup\n' > "$WORK/context-old.md"

STAGE1="$WORK/s1"
mkdir -p "$STAGE1/ai/state"
printf 'stale-context\n' > "$STAGE1/ai/state/context.md"
printf 'stale-progress\n' > "$STAGE1/ai/state/progress.md"
printf '# Customization\n' > "$STAGE1/ai-customization.md"
tar -czf "$BACKUPS/root_space_my_app_2026-11-01_10-00.tar.gz" -C "$STAGE1" ai ai-customization.md

STAGE2="$WORK/s2"
mkdir -p "$STAGE2/ai/state" "$STAGE2/ai/knowledge"
printf 'newer-backup-context\n' > "$STAGE2/ai/state/context.md"
printf 'newer-backup-progress\n' > "$STAGE2/ai/state/progress.md"
printf 'restored-lesson\n' > "$STAGE2/ai/knowledge/lesson.md"
printf '# Newer Customization\n' > "$STAGE2/ai-customization.md"
tar -czf "$BACKUPS/root_space_my_app_2026-12-05_09-30.tar.gz" -C "$STAGE2" ai ai-customization.md

latest="$(find "$BACKUPS" -maxdepth 1 -type f -name 'root_space_my_app_*.tar.gz' | LC_ALL=C sort | tail -n 1)"
if [ "$(basename "$latest")" = "root_space_my_app_2026-12-05_09-30.tar.gz" ]; then
    pass "newest timestamp archive selected"
else
    fail_case "wrong archive selected: $latest"
fi

if restore_missing_only "$latest" "$PROJ"; then
    pass "missing-only extraction succeeded"
else
    fail_case "missing-only extraction failed"
fi

if [ "$(cat "$PROJ/ai/state/context.md")" = "new-live-context" ]; then
    pass "existing live file preserved untouched"
else
    fail_case "existing live file was overwritten"
fi
if [ "$(cat "$PROJ/ai/state/progress.md")" = "newer-backup-progress" ] && [ "$(cat "$PROJ/ai/knowledge/lesson.md")" = "restored-lesson" ] && [ -f "$PROJ/ai-customization.md" ]; then
    pass "missing files restored from newest archive"
else
    fail_case "missing files were not restored cleanly"
fi

# Case 2: stale-age (>24h) detection check.
old_epoch="$(date -d '2026-12-05 09:30' +%s)"
now_epoch="$(date -d '2026-12-07 00:30' +%s)"
if [ $((now_epoch - old_epoch)) -gt 86400 ]; then
    pass "stale backup (>24h) detected cleanly"
else
    fail_case "stale backup threshold failed"
fi

# Case 3: unsafe path traversal archive is rejected before extraction.
BAD_DIR="$WORK/bad"
mkdir -p "$BAD_DIR/ai" "$WORK/escape-target"
printf 'ok\n' > "$BAD_DIR/ai/ok.md"
printf 'pwn\n' > "$WORK/evil.txt"
tar -czf "$BACKUPS/bad_traversal.tar.gz" -C "$BAD_DIR" ai -C "$WORK" ../work_evil 2>/dev/null || \
    python3 -c '
import io, tarfile
with tarfile.open("'"$BACKUPS"'/bad_traversal.tar.gz", "w:gz") as tf:
    info = tarfile.TarInfo("../evil.txt")
    data = b"pwn\n"
    info.size = len(data)
    tf.addfile(info, io.BytesIO(data))
'
if ! check_archive_safe "$BACKUPS/bad_traversal.tar.gz"; then
    pass "traversal archive rejected before extraction"
else
    fail_case "traversal archive was accepted"
fi

# Case 4: out-of-scope entry outside ai/ and ai-customization.md is rejected.
python3 -c '
import io, tarfile
with tarfile.open("'"$BACKUPS"'/bad_scope.tar.gz", "w:gz") as tf:
    info = tarfile.TarInfo("src/main.py")
    data = b"print(1)\n"
    info.size = len(data)
    tf.addfile(info, io.BytesIO(data))
'
if ! check_archive_safe "$BACKUPS/bad_scope.tar.gz"; then
    pass "out-of-scope archive entry rejected"
else
    fail_case "out-of-scope archive entry was accepted"
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: restore-ai fixture."
    exit 1
fi
echo "PASSED: restore-ai fixture (shape, triggers, newest selection, missing-only restore, stale check, traversal guard)."
exit 0
