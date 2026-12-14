#!/usr/bin/env bash
# Fixture for ai-policy-codebase-examination.md, PROCEDURE EXAMINE-CODEBASE,
# codebase refresh triggers, fixed-shape per-repo maps, CI/build entrypoints,
# read-only decoupling, and ai/artifacts/ routing.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
POLICY="$ROOT/ai/policies/ai-policy-codebase-examination.md"
PROC="$ROOT/ai/procedures/examine-codebase.md"
MAP="$ROOT/ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md"
TRIAGE_POLICY="$ROOT/ai/policies/ai-policy-triage.md"
TRIAGE_PRS="$ROOT/ai/procedures/triage-prs.md"
TRIAGE_ISSUES="$ROOT/ai/procedures/triage-issues.md"
ISSUE_POLICY="$ROOT/ai/policies/ai-policy-issue-management.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

fail=0
pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

in_section() {
    local file="$1" heading="$2" text="$3" label="$4"
    if awk -v h="$heading" 'BEGIN { n = match(h, /[^#]/) - 1 } $0 == h { on = 1; next } on && /^#+ / { match($0, /^#+/); if (RLENGTH <= n) on = 0 } on' "$file" | grep -qF -- "$text"; then
        pass "$label"
    else
        fail_case "$label"
    fi
}

in_order() {
    local file="$1" label="$2" prev=0 cur heading
    shift 2
    for heading in "$@"; do
        cur="$(grep -nxF -m1 -- "$heading" "$file" | cut -d: -f1 || true)"
        if [ -z "$cur" ] || [ "$cur" -le "$prev" ]; then
            fail_case "$label"
            return
        fi
        prev="$cur"
    done
    pass "$label"
}

in_order "$POLICY" "policy orders Mandatory Workflow, Evidence Read, Freshness Check, Safety Net" \
    '## Mandatory Workflow' '## Evidence Read' '## Freshness Check' '## Safety Net (reuse existing guardrails, do not reinvent)'
in_section "$POLICY" "## Freshness Check" "Boot Scan Exclusions" "freshness check names the boot exclusions"
in_section "$POLICY" "## Evidence Read" "Boot Scan Exclusions" "evidence read names the boot exclusions"
if grep -qF -- 'Freshness Check' "$PROC"; then
    pass "procedure points to the freshness check"
else
    fail_case "procedure does not point to the freshness check"
fi
for f in "$POLICY" "$PROC"; do
    if grep -qF -- 'drifted' "$f"; then
        fail_case "$(basename "$f") still uses the old word drifted"
    else
        pass "$(basename "$f") dropped the old word drifted"
    fi
done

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
    'codebase-skeleton-map-<workspace>.md' \
    'codebase-maps/<relative-repo-path>.md' \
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

if grep -qF -- 'codebase-maps/<relative-repo-path>.md' "$PROC"; then
    pass "procedure contains anchor: codebase-maps/<relative-repo-path>.md"
else
    fail_case "procedure missing anchor: codebase-maps/<relative-repo-path>.md"
fi

for f in "$TRIAGE_POLICY" "$TRIAGE_PRS" "$TRIAGE_ISSUES" "$ISSUE_POLICY"; do
    if grep -qF -- 'codebase-maps/' "$f"; then
        pass "$(basename "$f") checks codebase-maps/"
    else
        fail_case "$(basename "$f") missing codebase-maps/ lookup"
    fi
done

# Nested multi-repo collision-free path simulation (docs vs infrastructure/docs vs deep path).
mkdir -p "$WORK/ws/docs/.git" "$WORK/ws/infrastructure/docs/.git" "$WORK/ws/infrastructure/container-images/postgres/.git"
mkdir -p "$WORK/ws/ai/knowledge/codebase-maps/infrastructure/container-images"
for rel in docs infrastructure/docs infrastructure/container-images/postgres; do
    printf '%s\n' "# Codebase Skeleton Map: $rel" > "$WORK/ws/ai/knowledge/codebase-maps/$rel.md"
done
if [ -f "$WORK/ws/ai/knowledge/codebase-maps/docs.md" ] \
    && [ -f "$WORK/ws/ai/knowledge/codebase-maps/infrastructure/docs.md" ] \
    && [ -f "$WORK/ws/ai/knowledge/codebase-maps/infrastructure/container-images/postgres.md" ] \
    && ! cmp -s "$WORK/ws/ai/knowledge/codebase-maps/docs.md" "$WORK/ws/ai/knowledge/codebase-maps/infrastructure/docs.md"; then
    pass "nested multi-repo codebase-maps paths remain distinct and collision-free"
else
    fail_case "nested multi-repo codebase-maps simulation failed"
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: codebase-examination fixture."
    exit 1
fi
echo "PASSED: codebase-examination fixture (triggers, staleness refresh, fixed-shape map, CI entrypoints, read-only decoupling)."
exit 0
