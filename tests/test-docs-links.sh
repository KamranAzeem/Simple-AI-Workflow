#!/bin/bash
# Docs hygiene fixture: local markdown links resolve in README.md and docs/, and the
# ADR index mirrors the dated headings. Nothing else about the docs is pinned.
# Usage: ./tests/test-docs-links.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DECISIONS="$ROOT/design-docs/protocol-decisions.md"
ARCHIVE="$ROOT/design-docs/protocol-decisions-archive.md"

fail=0

pass() { printf 'PASS %s\n' "$1"; }

fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

adr_headings="$(grep -E '^## [0-9]{4}-[0-9]{2}-[0-9]{2}:' "$DECISIONS")"
adr_index="$(awk '/<!-- ADR-INDEX:START -->/{f=1;next}/<!-- ADR-INDEX:END -->/{f=0}f' "$DECISIONS")"
adr_expected="$(printf '%s\n' "$adr_headings" | sed 's/^## /- /')"
if [ -n "$adr_headings" ] && [ "$adr_index" = "$adr_expected" ]; then
    pass "ADR index mirrors the dated headings"
else
    fail_case "ADR index is stale or incomplete"
    printf '%s\n' "$adr_expected" | diff - <(printf '%s\n' "$adr_index") | sed -n '1,8p'
fi
adr_dups="$(printf '%s\n' "$adr_headings" | sort | uniq -d)"
if [ -z "$adr_dups" ]; then
    pass "ADR store has no duplicate dated headings"
else
    fail_case "ADR store has duplicate dated headings"
    printf '%s\n' "$adr_dups"
fi
archive_headings="$(grep -E '^## [0-9]{4}-[0-9]{2}-[0-9]{2}:' "$ARCHIVE" || true)"
if [ -f "$ARCHIVE" ] && [ -n "$archive_headings" ]; then
    pass "ADR archive exists and has dated entries"
else
    fail_case "ADR archive missing or empty"
fi
archive_dups="$(printf '%s\n' "$archive_headings" | sort | uniq -d)"
if [ -z "$archive_dups" ]; then
    pass "ADR archive has no duplicate dated headings"
else
    fail_case "ADR archive has duplicate dated headings"
    printf '%s\n' "$archive_dups"
fi

while IFS= read -r -d '' md; do
    while IFS= read -r link; do
        case "$link" in
            http*|mailto:*|'#'*) continue ;;
        esac
        target="${link%%#*}"
        [ -z "$target" ] && continue
        if [ -e "$(dirname "$md")/$target" ]; then
            pass "doc link resolves: ${md#"$ROOT"/} -> $target"
        else
            fail_case "broken doc link: ${md#"$ROOT"/} -> $target"
        fi
    done < <(awk '/^```/{f=!f;next}!f{print}' "$md" | grep -oE '\]\([^)]+\)' | sed 's/^](//;s/)$//' || true)
done < <(find "$ROOT/README.md" "$ROOT/docs" -type f -name '*.md' -print0)

if [ "$fail" -ne 0 ]; then
    echo "FAILED: docs links fixture."
    exit 1
fi
echo "PASSED: docs links fixture (local links, ADR index sync)."
exit 0
