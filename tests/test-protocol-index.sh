#!/bin/bash
# Dev-time check of the optional protocol index helper.
# The boot builds its index with built-in tools; this helper is a maintainer tool.
# Two runs: the real repository must index cleanly, and a duplicate trigger must be caught.
# Usage: ./tests/test-protocol-index.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
HELPER="$ROOT/support-files/index-protocol.sh"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
fail=0

pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

write_policy() {
    local path="$1" title="$2" trigger="$3"
    {
        printf '# DO NOT MODIFY THIS FILE\n\n'
        printf 'Fixture.\n\n'
        printf '<!-- AI-ASSISTANT: READ-ONLY START -->\n\n'
        printf '# AI Policy: %s\n\n' "$title"
        printf 'Govern the fixture.\n\n'
        printf '## Triggers\n\n- %s\n\n' "$trigger"
        printf '## Scope\n\n- Fixture.\n\n'
        printf '## Rules\n\n- Follow the fixture.\n\n'
        printf '## References\n\n- Fixture.\n\n'
        printf '<!-- AI-ASSISTANT: READ-ONLY END -->\n'
    } > "$path"
}

# The real repository indexes with no errors and no conflicts.
out="$(cd "$ROOT" && bash "$HELPER" 2>&1)"
summary="$(printf '%s\n' "$out" | grep '^summary|' | tail -1)"
if printf '%s\n' "$summary" | grep -qF 'errors=0' && printf '%s\n' "$summary" | grep -qF 'conflicts=0'; then
    pass "the real repository reports errors=0 and conflicts=0"
else
    fail_case "the real repository summary is wrong: $summary"
fi

# Two project policies that share a trigger are reported as duplicates.
PROJECT="$WORK/duplicate"
mkdir -p "$PROJECT/ai/policies"
write_policy "$PROJECT/ai/policies/ai-policy-first.md" "First" "shared fixture trigger"
write_policy "$PROJECT/ai/policies/ai-policy-second.md" "Second" "shared fixture trigger"
out="$(cd "$PROJECT" && bash "$HELPER" 2>&1)"
if printf '%s\n' "$out" | grep -qF 'conflict=duplicate:' && printf '%s\n' "$out" | grep -qF 'conflicts=1'; then
    pass "a duplicate trigger is reported"
else
    fail_case "a duplicate trigger was not reported"
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: protocol index check."
    exit 1
fi
echo "PASSED: protocol index check."
exit 0
