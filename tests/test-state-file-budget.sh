#!/bin/bash
set -u

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
COMMON="$ROOT/ai/policies/ai-policy-common.md"
VALIDATOR="$ROOT/support-files/validate-protocol.sh"
LOAD="$ROOT/ai/procedures/load-context.md"
CHECKPOINT="$ROOT/ai/procedures/write-checkpoint.md"
REPAIR="$ROOT/ai/procedures/repair-state-files.md"
fail=0

pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

present() {
    local file="$1" needle="$2" label="$3"
    if grep -qF -- "$needle" "$file"; then
        pass "$label"
    else
        fail_case "$label is missing"
    fi
}

present "$COMMON" "30,720" "the shared budget in the common policy"

present "$VALIDATOR" "30720" "the validator shared budget"

present "$LOAD" "30,720" "the load shared budget"
present "$CHECKPOINT" "not condensable" "the checkpoint not-condensable outcome"
present "$CHECKPOINT" "30,720" "the checkpoint shared budget"
present "$REPAIR" "not condensable" "the repair not-condensable outcome"
present "$REPAIR" "30,720" "the repair shared budget"
present "$CHECKPOINT" "Archived progress entries (>14 days)" "the checkpoint batch archive heading"
present "$REPAIR" "Archived progress entries (>14 days)" "the repair batch archive heading"

if [ "$fail" -eq 0 ]; then
    echo "PASSED: the shared state-file budget and the condense stops."
    exit 0
fi
echo "FAILED: the shared state-file budget or the condense stops."
exit 1
