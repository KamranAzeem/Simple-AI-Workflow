#!/bin/bash
# Dev-time fixture for ai-policy-refactoring-and-upgrading.md: authoring shape,
# trigger uniqueness, Mode: trigger loading, workflow rules, standalone isolation,
# validator floor, and negative-shape checks.
# Usage: ./tests/test-refactoring-and-upgrading-policy.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
POLICY="$ROOT/ai/policies/ai-policy-refactoring-and-upgrading.md"
CODING_BASELINE="$ROOT/ai/policies/ai-policy-coding-baseline.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
MAIN_VALIDATOR="$ROOT/support-files/validate-protocol.sh"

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

if [ -f "$POLICY" ]; then
    pass "policy file exists"
    if [ "$(sed -n '1p' "$POLICY")" = "# 🚫 DO NOT MODIFY THIS FILE" ]; then
        pass "guard header is line 1"
    else
        fail_case "guard header is line 1"
    fi
else
    fail_case "policy file exists"
fi

present "$POLICY" "<!-- AI-ASSISTANT: READ-ONLY START -->" "READ-ONLY START marker"
present "$POLICY" "<!-- AI-ASSISTANT: READ-ONLY END -->" "READ-ONLY END marker"
present "$POLICY" "# AI Policy: Refactoring and Upgrading" "policy title"
present "$POLICY" "## Triggers" "Triggers section"
for trig in "- refactor" "- refactoring" "- upgrade" "- upgrading"; do
    present "$POLICY" "$trig" "trigger $trig"
done
present "$POLICY" "## Loading" "Loading section"
present "$POLICY" "- Mode: trigger" "Mode: trigger"
present "$POLICY" "## Scope" "Scope section"
present "$POLICY" "## Goal Selection" "Goal Selection section"
present "$POLICY" "## Upgrade Before Refactor" "Upgrade Before Refactor section"
present "$POLICY" "## Legacy Code Guards" "Legacy Code Guards section"
present "$POLICY" "## Incremental Refactoring" "Incremental Refactoring section"
present "$POLICY" "## Verification and Review" "Verification and Review section"
present "$POLICY" "## References" "References section"

# --- rule-level behavioral anchors ---
present "$POLICY" "Identify the goal" "identifies goal before editing"
present "$POLICY" "Reject an unrequested rewrite" "rejects unrequested rewrite"
present "$POLICY" "test baseline" "requires test baseline"
present "$POLICY" "Complete the platform, language, or dependency upgrade" "enforces upgrade before refactor"
present "$POLICY" "Never mix upgrade edits and structural refactors" "forbids mixing upgrade and refactor"
present "$POLICY" "global-state" "guards legacy global-state coupling"
present "$POLICY" "characterization tests" "requires characterization tests when coverage is missing"
present "$POLICY" "ai-policy-codebase-examination.md" "conditionally loads codebase examination"
present "$POLICY" "one behavior-preserving change per step" "enforces incremental steps"
present "$POLICY" "Boy Scout Rule" "scopes Boy Scout cleanups"
present "$POLICY" "ai-policy-code-review.md" "references blocking review gate"
present "$POLICY" "protocol-repo updates" "excludes non-code upgrades in Scope"

# --- standalone plugin isolation ---
absent "$CODING_BASELINE" "ai-policy-refactoring-and-upgrading.md" "coding-baseline stays decoupled from new plugin"

# --- authoring validator and full namespace ---
if [ -f "$POLICY" ] && bash "$VALIDATOR" "$POLICY" >/dev/null 2>&1; then
    pass "authoring validator accepts policy"
else
    fail_case "authoring validator accepts policy"
fi

if bash "$VALIDATOR" --triggers "$ROOT/AGENTS.md" "$ROOT"/ai/policies/*.md "$ROOT"/ai/procedures/*.md >/dev/null 2>&1; then
    pass "full trigger namespace passes with zero conflicts"
else
    fail_case "full trigger namespace passes with zero conflicts"
fi

index_out="$(bash "$VALIDATOR" --index "$ROOT"/ai/policies/ai-policy-*.md "$ROOT"/ai/procedures/*.md 2>&1 || true)"
if printf '%s\n' "$index_out" | grep -qE '^policy\|workflow\|refactoring-and-upgrading\|.*\|mode=trigger\|.*\|effective=yes\|conflict=none$'; then
    pass "index reports refactoring-and-upgrading as mode=trigger workflow"
else
    fail_case "index reports refactoring-and-upgrading as mode=trigger workflow"
fi

summary="$(printf '%s\n' "$index_out" | grep '^summary|' | tail -1)"
for field in "modules=47" "policies=28" "procedures=19" "triggers=70" "conflicts=0" "errors=0"; do
    if printf '%s\n' "$summary" | grep -qF "$field"; then
        pass "index summary reports $field"
    else
        fail_case "index summary reports $field ($summary)"
    fi
done

# --- main validator anchors ---
present "$MAIN_VALIDATOR" "POLICY_FLOOR=28" "validate-protocol floor is 28"
present "$MAIN_VALIDATOR" "# AI Policy: Refactoring and Upgrading" "validate-protocol checks policy title"
present "$MAIN_VALIDATOR" "## Upgrade Before Refactor" "validate-protocol checks Upgrade Before Refactor"
present "$MAIN_VALIDATOR" "## Goal Selection" "validate-protocol checks Goal Selection"

# --- negative fixtures ---
WORK="$(mktemp -d)"
# shellcheck disable=SC2329
cleanup() { rm -rf "$WORK"; }
trap cleanup EXIT

if [ -f "$POLICY" ]; then
    mkdir -p "$WORK/ai/policies"
    broken_mode="$WORK/ai/policies/ai-policy-refactoring-and-upgrading.md"
    grep -v '^- Mode: trigger$' "$POLICY" > "$broken_mode"
    if bash "$VALIDATOR" "$broken_mode" >/dev/null 2>&1; then
        fail_case "authoring validator rejects missing Mode line"
    else
        pass "authoring validator rejects missing Mode line"
    fi

    broken_trig="$WORK/ai/policies/ai-policy-refactoring-and-upgrading.md"
    awk '/^## Triggers$/{skip=1;next} /^## Loading$/{skip=0} !skip{print}' "$POLICY" > "$broken_trig"
    if bash "$VALIDATOR" "$broken_trig" >/dev/null 2>&1; then
        fail_case "authoring validator rejects trigger mode without Triggers"
    else
        pass "authoring validator rejects trigger mode without Triggers"
    fi
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: refactoring and upgrading policy fixture."
    exit 1
fi
echo "PASSED: refactoring and upgrading policy fixture (shape, triggers, Mode: trigger, rules, isolation, validator)."
exit 0
