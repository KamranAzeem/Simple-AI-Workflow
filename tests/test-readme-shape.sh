#!/bin/bash
# Mechanical README check: size cap, derived protocol counts, announcement links,
# absence of the retired inline migration table, prose hygiene, and local links.
# Usage: ./tests/test-readme-shape.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
README="$ROOT/README.md"

fail=0

pass() { printf 'PASS %s\n' "$1"; }

fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

present() {
    local file="$1" needle="$2" label="$3"
    if [ -f "$file" ] && grep -qF -- "$needle" "$file"; then
        pass "$label"
    else
        fail_case "$label"
    fi
}

absent() {
    local file="$1" needle="$2" label="$3"
    if [ -f "$file" ] && grep -qF -- "$needle" "$file"; then
        fail_case "$label"
    else
        pass "$label"
    fi
}

if [ ! -f "$README" ]; then
    echo "FAIL: README.md is missing."
    exit 1
fi

lines="$(wc -l < "$README")"
if [ "$lines" -le 250 ]; then
    pass "README is at most 250 lines ($lines)"
else
    fail_case "README is $lines lines; the cap is 250"
fi

absent "$README" "## Path migration in v7.7.0" "README omits the inline v7.7.0 migration table"
present "$README" "docs/announcements/v7.7.0.md" "README links the v7.7.0 migration announcement"
present "$README" "docs/setup.md" "README links docs/setup.md"
present "$README" "docs/announcements/v7.21.0.md" "README links the current announcement"
absent "$README" "—" "README has no em dashes"
for word in delve pivotal underscore testament tapestry showcase vibrant boasts meticulous intricate landscape foster garner interplay bolster; do
    absent "$README" "$word" "README drops the AI-tell word: $word"
done

policies="$(find "$ROOT/ai/policies" -maxdepth 1 -name '*.md' | wc -l)"
procedures="$(find "$ROOT/ai/procedures" -maxdepth 1 -name '*.md' | wc -l)"
triggers=0
for module in "$ROOT"/ai/policies/*.md "$ROOT"/ai/procedures/*.md; do
    count="$(awk '/^## Triggers/{on=1;next} /^## /{on=0} on && /^- /{c++} END{print c+0}' "$module")"
    triggers=$((triggers + count))
done

present "$README" "$policies policies" "README states the live policy count ($policies)"
present "$README" "$procedures procedures" "README states the live procedure count ($procedures)"
present "$README" "$triggers triggers" "README states the live trigger count ($triggers)"

while IFS= read -r link; do
    case "$link" in
        http*|mailto:*|'#'*) continue ;;
    esac
    target="${link%%#*}"
    [ -z "$target" ] && continue
    if [ -e "$ROOT/$target" ]; then
        pass "local link resolves: $target"
    else
        fail_case "local link missing: $target"
    fi
done < <(grep -oE '\]\([^)]+\)' "$README" | sed 's/^](//;s/)$//')

if [ "$fail" -ne 0 ]; then
    echo "FAILED: README mechanical fixture."
    exit 1
fi
echo "PASSED: README mechanical fixture (cap, counts, migration pointer, prose hygiene, links)."
exit 0
