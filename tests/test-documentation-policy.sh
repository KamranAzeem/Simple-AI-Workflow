#!/bin/bash
# Structural fixture for ai-policy-documentation.md.
# Usage: ./tests/test-documentation-policy.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
POLICY="$ROOT/ai/policies/ai-policy-documentation.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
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

in_section() {
    local file="$1" heading="$2" text="$3" label="$4"
    if awk -v h="$heading" 'BEGIN { n = match(h, /[^#]/) - 1 } $0 == h { on = 1; next } on && /^#+ / { match($0, /^#+/); if (RLENGTH <= n) on = 0 } on' "$file" | grep -qF -- "$text"; then
        printf 'PASS %s\n' "$label"
    else
        printf 'FAIL %s\n' "$label"
        fail=1
    fi
}

present "$POLICY" "# 🚫 DO NOT MODIFY THIS FILE" "policy has DO NOT MODIFY guard"
present "$POLICY" "<!-- AI-ASSISTANT: READ-ONLY START -->" "policy has READ-ONLY START marker"
present "$POLICY" "<!-- AI-ASSISTANT: READ-ONLY END -->" "policy has READ-ONLY END marker"
present "$POLICY" "- Mode: trigger" "policy declares trigger mode"

for trigger in \
    "documentation standards" \
    "workload documentation" \
    "write a how-to" \
    "write a tutorial" \
    "write a runbook" \
    "reference documentation" \
    "write an explanation"; do
    in_section "$POLICY" "## Triggers" "- $trigger" "policy declares trigger: $trigger"
done

for section in \
    "## Scope" \
    "## Document Classification and Level Selection" \
    "## Workload Document Structure" \
    "## Short Guide Structure" \
    "## Evidence Rules" \
    "## References"; do
    present "$POLICY" "$section" "policy has section: $section"
done

for dtype in "tutorial" "how-to" "reference" "explanation"; do
    in_section "$POLICY" "## Document Classification and Level Selection" "\`$dtype\`" "classification includes Diataxis type: $dtype"
done

for pillar in "Reliability" "Security" "Cost Optimization" "Operational Excellence" "Performance Efficiency"; do
    in_section "$POLICY" "## Workload Document Structure" "\`$pillar\`" "workload structure includes pillar: $pillar"
done

for part in "Requirement" "Design decision" "Evidence" "Gap or risk"; do
    in_section "$POLICY" "## Workload Document Structure" "\`$part\`" "workload structure includes pillar part: $part"
done

for part in "Goal" "Prerequisites" "Steps" "Verify" "Undo" "Known problems"; do
    in_section "$POLICY" "## Short Guide Structure" "\`$part\`" "short guide includes part: $part"
done

in_section "$POLICY" "## Evidence Rules" "not verified" "evidence rules require not verified"
in_section "$POLICY" "## Scope" "ai-policy-design-docs.md" "scope states boundary with design-docs policy"
in_section "$POLICY" "## Scope" "ai-policy-knowledge.md" "scope states boundary with knowledge policy"

if grep -qE '^\|' "$POLICY"; then
    printf 'FAIL markdown table in ai-policy-documentation.md\n'
    fail=1
else
    printf 'PASS no markdown table in ai-policy-documentation.md\n'
fi

if bash "$VALIDATOR" "$POLICY" >/dev/null 2>&1; then
    printf 'PASS validate-policy-authoring.sh on documentation policy\n'
else
    printf 'FAIL validate-policy-authoring.sh on documentation policy\n'
    fail=1
fi

trigger_files="$(find "$ROOT/ai/policies" "$ROOT/ai/procedures" -name '*.md' -print)"
# shellcheck disable=SC2086
if bash "$VALIDATOR" --triggers "$ROOT/AGENTS.md" $trigger_files >/dev/null 2>&1; then
    printf 'PASS validate-policy-authoring.sh --triggers collision check\n'
else
    printf 'FAIL validate-policy-authoring.sh --triggers collision check\n'
    fail=1
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: documentation policy fixture."
    exit 1
fi
echo "PASSED: documentation policy fixture."
exit 0
