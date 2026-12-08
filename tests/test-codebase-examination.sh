#!/usr/bin/env bash
# Fixture for ai-policy-codebase-examination.md, PROCEDURE EXAMINE-CODEBASE,
# codebase refresh triggers, fixed-shape per-repo maps, CI/build entrypoints,
# read-only decoupling, and ai/artifacts/ routing.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
POLICY="$ROOT/ai/policies/ai-policy-codebase-examination.md"
PROC="$ROOT/ai/procedures/examine-codebase.md"
MAP="$ROOT/ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"

fail=0
pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

if bash "$VALIDATOR" "$POLICY" >/dev/null 2>&1; then
    pass "codebase-examination policy passes authoring validation"
else
    fail_case "codebase-examination policy failed authoring validation"
fi

if bash "$VALIDATOR" "$PROC" >/dev/null 2>&1; then
    pass "examine-codebase procedure passes authoring validation"
else
    fail_case "examine-codebase procedure failed authoring validation"
fi

# shellcheck disable=SC2046
if bash "$VALIDATOR" --triggers "$ROOT/AGENTS.md" $(find "$ROOT/ai/policies" "$ROOT/ai/procedures" -name '*.md' -print) >/dev/null 2>&1; then
    pass "trigger namespace has 0 conflicts"
else
    fail_case "trigger namespace check failed"
fi

for anchor in \
    '# PROCEDURE EXAMINE-CODEBASE: When the user says' \
    '- examine this codebase' \
    '- codebase examination' \
    '- codebase refresh' \
    '- refresh codebase map' \
    'STEP-RESOLVE-EXAMINATION-MODE' \
    'STEP-LOAD-EXAMINATION-POLICY' \
    'STEP-RUN-EXAMINATION-WORKFLOW' \
    'STEP-EXIT-EXAMINATION' \
    'Last examined'; do
    if grep -qF -- "$anchor" "$PROC"; then
        pass "procedure contains anchor: $anchor"
    else
        fail_case "procedure missing anchor: $anchor"
    fi
done

for anchor in \
    'codebase-skeleton-map-<repo>.md' \
    'codebase-map-<repo>.md' \
    '> **Knowledge file.**' \
    'Last examined' \
    '### Directory Map' \
    '### Build, Test, and CI Entrypoints' \
    '### Dependencies' \
    '.github/workflows/' \
    '.gitlab-ci.yml' \
    'azure-pipelines.yml' \
    'Makefile' \
    'Dockerfile' \
    '15,000' \
    'ai/artifacts/' \
    'refactor-changelog-' \
    'stops after Phase 1'; do
    if grep -qF -- "$anchor" "$POLICY"; then
        pass "policy contains anchor: $anchor"
    else
        fail_case "policy missing anchor: $anchor"
    fi
done

for f in "$POLICY" "$PROC"; do
    if grep -qE '^\|' "$f"; then
        fail_case "markdown table found in $(basename "$f")"
    else
        pass "no markdown table in $(basename "$f")"
    fi
done

# Validate live project map shape and <= 15,000 byte limit.
if [ -f "$MAP" ]; then
    if [ "$(sed -n '1p' "$MAP")" = "> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run \`repair knowledge files\` when it passes 15 KB." ]; then
        pass "live map starts with canonical knowledge header"
    else
        fail_case "live map missing canonical knowledge header"
    fi
    for heading in \
        'Last examined' \
        '### Directory Map' \
        '### Build, Test, and CI Entrypoints' \
        '### Dependencies' \
        '## Why' \
        '## Verify' \
        '## Caveats'; do
        if grep -qF -- "$heading" "$MAP"; then
            pass "live map contains: $heading"
        else
            fail_case "live map missing: $heading"
        fi
    done
    bytes="$(wc -c < "$MAP" | tr -d ' ')"
    if [ "$bytes" -le 15000 ]; then
        pass "live map size $bytes bytes is within 15,000-byte ceiling"
    else
        fail_case "live map size $bytes bytes exceeds 15,000 bytes"
    fi
    if grep -qE '^\|' "$MAP"; then
        fail_case "markdown table found in live map"
    else
        pass "no markdown table in live map"
    fi
else
    fail_case "live map missing: $MAP"
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: codebase-examination fixture."
    exit 1
fi
echo "PASSED: codebase-examination fixture (triggers, staleness refresh, fixed-shape map, CI entrypoints, read-only decoupling)."
exit 0
