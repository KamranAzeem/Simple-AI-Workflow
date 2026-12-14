#!/bin/bash
# Dev-time fixture for the thinking-modes plug-in boundary and loads.
# Usage: ./tests/test-thinking-modes-policy.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
COMMON="$ROOT/ai/policies/ai-policy-common.md"
MODES="$ROOT/ai/policies/ai-policy-thinking-modes.md"
MANAGE="$ROOT/ai/procedures/manage-issues.md"
IMPLEMENT="$ROOT/ai/procedures/implement-plan.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
COMMON_SHAPE="$ROOT/tests/test-common-prose-shape.sh"
fail=0

present() {
    local file="$1" text="$2" label="$3"
    if grep -qF -- "$text" "$file" 2>/dev/null; then
        printf 'PASS %s\n' "$label"
    else
        printf 'FAIL %s\n' "$label"
        fail=1
    fi
}

absent() {
    local file="$1" text="$2" label="$3"
    if grep -qF -- "$text" "$file" 2>/dev/null; then
        printf 'FAIL %s\n' "$label"
        fail=1
    else
        printf 'PASS %s\n' "$label"
    fi
}

in_section() {
    local file="$1" heading="$2" text="$3" label="$4"
    if awk -v h="$heading" 'BEGIN { n = match(h, /[^#]/) - 1 } $0 == h { on = 1; next } on && /^#+ / { match($0, /^#+/); if (RLENGTH <= n) on = 0 } on' "$file" | grep -qF -- "$text"; then
        printf 'PASS %s\n' "$label"
    else
        printf 'FAIL %s\n' "$label"
        fail=1
    fi
}

present "$COMMON" "## Thinking Modes" "common has the thinking-modes invariant"
absent "$COMMON" "## Grilling" "common no longer holds the grilling mode"
absent "$COMMON" "## Brainstorming" "common no longer holds the brainstorming mode"
absent "$COMMON" "ai-policy-thinking-modes.md" "common names no thinking-modes policy file"
present "$COMMON" "the thinking-modes contract" "the Pre-Work Gate points at the contract"
present "$MODES" "- grill me" "plug-in declares the grilling trigger"
present "$MODES" "- brainstorm" "plug-in declares the brainstorming trigger"
present "$MODES" "- Mode: trigger" "plug-in declares the trigger mode"
present "$MODES" "## Grilling" "plug-in holds the grilling mode"
present "$MODES" "## Brainstorming" "plug-in holds the brainstorming mode"
in_section "$MODES" "## Grilling" "ai-policy-codebase-examination.md" "grilling loads the examination policy"
in_section "$MODES" "## Grilling" "Evidence Read" "grilling runs the evidence read"
present "$MANAGE" "ai-policy-thinking-modes.md" "manage-issues loads the plug-in"
present "$IMPLEMENT" "ai-policy-thinking-modes.md" "implement-plan loads the plug-in"

present "$COMMON" "interactive mode" "common thinking-modes guard names interactive mode"
present "$COMMON" "autonomous execution" "common thinking-modes guard names autonomous execution"
present "$COMMON" "never fabricate user decisions" "common thinking-modes guard bans fabricating decisions"

for anchor in \
    '## Interactive Mode Guard' \
    'Autopilot' \
    'Allow-All' \
    'never mark a decision settled on the user'\''s behalf' \
    '## Contradiction Resolution' \
    'side by side' \
    'Re-ask' \
    'zero conflicts' \
    'problem framing' \
    'option dimensions' \
    'assumption check' \
    'clustering' \
    'shortlist'; do
    present "$MODES" "$anchor" "thinking-modes policy contains: $anchor"
done

if grep -qE '^\|' "$MODES"; then
    printf 'FAIL markdown table found in ai-policy-thinking-modes.md\n'
    fail=1
else
    printf 'PASS no markdown table in ai-policy-thinking-modes.md\n'
fi

if bash "$VALIDATOR" "$MODES" >/dev/null 2>&1; then
    printf 'PASS thinking-modes policy passes authoring validation\n'
else
    printf 'FAIL thinking-modes policy failed authoring validation\n'
    fail=1
fi

if bash "$COMMON_SHAPE" "$COMMON" >/dev/null 2>&1; then
    printf 'PASS common policy preserves prose shape\n'
else
    printf 'FAIL common policy failed prose shape\n'
    fail=1
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: thinking-modes plug-in fixture."
    exit 1
fi
echo "PASSED: thinking-modes plug-in fixture."
exit 0
