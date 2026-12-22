#!/bin/bash
# Structural and behavioral fixture for the standalone housekeeping plug-in.
# Usage: ./tests/test-housekeeping-policy.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
POLICY="$ROOT/ai/policies/ai-policy-housekeeping.md"
PROC="$ROOT/ai/procedures/housekeeping.md"
CHECKPOINT="$ROOT/ai/procedures/write-checkpoint.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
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

in_order() {
    local file="$1" label="$2" prev=0 cur token
    shift 2
    for token in "$@"; do
        cur="$(grep -nE -m1 "^[0-9]+\. \*\*${token}\*\*" "$file" | cut -d: -f1)"
        if [ -z "$cur" ] || [ "$cur" -le "$prev" ]; then
            printf 'FAIL %s (%s)\n' "$label" "$token"
            fail=1
            return
        fi
        prev="$cur"
    done
    printf 'PASS %s\n' "$label"
}

if bash "$VALIDATOR" "$POLICY" "$PROC" >/dev/null 2>&1; then
    printf 'PASS housekeeping policy and procedure pass authoring validation\n'
else
    printf 'FAIL housekeeping policy and procedure failed authoring validation\n'
    fail=1
fi

present "$POLICY" "- Mode: trigger" "policy declares trigger mode"
present "$POLICY" "- housekeeping standards" "policy declares housekeeping standards trigger"
present "$PROC" "- run housekeeping" "procedure declares run housekeeping trigger"
present "$PROC" "- run full cleanup" "procedure declares run full cleanup trigger"
present "$PROC" "- clean up ai directory" "procedure declares clean up ai directory trigger"

for mod in "$POLICY" "$PROC"; do
    base="$(basename "$mod")"
    for excl in "ai/state/" "ai/knowledge/" "ai/secrets/" "ai/policies/" "ai/procedures/" "ai/skills/"; do
        present "$mod" "$excl" "$base excludes $excl"
    done
    present "$mod" "ai/daily-checkpoints/" "$base protects daily-checkpoints"
    present "$mod" "ai/shared/coordination.md" "$base protects coordination.md"
    present "$mod" "ai/issues/closed/" "$base warns on issues/closed/"
    present "$mod" "Housekeeping Age Days" "$base names Housekeeping Age Days key"
    present "$mod" "30" "$base states 30-day default"
    for cat in "outdated" "consumed" "implemented" "superseded" "wrong" "garbage"; do
        present "$mod" "$cat" "$base covers usefulness category: $cat"
    done
    present "$mod" "not verified" "$base handles unchecked sources with not verified"
    present "$mod" "off-focus" "$base warns to run during off-focus time"
    present "$mod" "lower-cost model" "$base recommends a lower-cost model"
done

in_order "$PROC" "report and approval precede deletion" \
    "STEP-LOAD-HOUSEKEEPING-POLICY" \
    "STEP-WARN-COST" \
    "STEP-RESOLVE-HOUSEKEEPING-SCOPE" \
    "STEP-ANALYZE-AI-FILES" \
    "STEP-REPORT-CANDIDATES" \
    "STEP-APPROVE-AND-DELETE" \
    "STEP-LOG-CLEANUP"

present "$PROC" "backup ai" "procedure offers backup ai before deletion"
present "$CHECKPOINT" "PROCEDURE HOUSEKEEPING" "write-checkpoint points to PROCEDURE HOUSEKEEPING"

# Behavioral fixture: non-default Housekeeping Age Days override vs 30-day default.
resolve_age() {
    local cfg="$1" val
    val="$(grep -E '^\*\*Housekeeping Age Days\*\*:[[:space:]]*[0-9]+' "$cfg" 2>/dev/null | sed -E 's/.*:[[:space:]]*([0-9]+).*/\1/' | head -1)"
    printf '%s' "${val:-30}"
}

printf '## AI Workflow Configuration\n' > "$WORK/default.md"
printf '## AI Workflow Configuration\n**Housekeeping Age Days**: 14\n' > "$WORK/override.md"
[ "$(resolve_age "$WORK/default.md")" = "30" ] && printf 'PASS default age resolves to 30\n' || { printf 'FAIL default age did not resolve to 30\n'; fail=1; }
[ "$(resolve_age "$WORK/override.md")" = "14" ] && printf 'PASS non-default override resolves to 14\n' || { printf 'FAIL non-default override did not resolve to 14\n'; fail=1; }

if [ "$fail" -ne 0 ]; then
    echo "FAILED: housekeeping policy fixture."
    exit 1
fi
echo "PASSED: housekeeping policy fixture."
exit 0
