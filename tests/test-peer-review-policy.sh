#!/usr/bin/env bash
# Fixture for ai-policy-code-review.md and PROCEDURE RUN-PEER-REVIEW:
# section and token checks (never whole sentences), the loop cap and its
# step pointers, the round header, the absence of a CI provider list,
# and PATH-isolated mock gh CLI checks.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
POLICY="$ROOT/ai/policies/ai-policy-code-review.md"
PROC="$ROOT/ai/procedures/run-peer-review.md"
PROCS="$ROOT/ai/procedures"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

fail=0
pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

if [ -f "$POLICY" ] && bash "$VALIDATOR" "$POLICY" >/dev/null 2>&1; then
    pass "code-review policy passes authoring validation"
else
    fail_case "code-review policy failed authoring validation"
fi

if [ -f "$PROC" ] && bash "$VALIDATOR" "$PROC" >/dev/null 2>&1; then
    pass "run-peer-review procedure passes authoring validation"
else
    fail_case "run-peer-review procedure failed authoring validation"
fi

# shellcheck disable=SC2046
if bash "$VALIDATOR" --triggers "$ROOT/AGENTS.md" $(find "$ROOT/ai/policies" "$ROOT/ai/procedures" -name '*.md' -print) >/dev/null 2>&1; then
    pass "trigger namespace has 0 conflicts"
else
    fail_case "trigger namespace check failed"
fi

for anchor in \
    '## Scope Discipline' \
    '### Blocking Review Gate' \
    '## Iteration Protocol' \
    '## Loop Cap' \
    '## Required Compliance' \
    '**Testing**' \
    '## Accepted Risks / Waivers' \
    '**Artifact**' \
    'Round**: <N> of <max>'; do
    if grep -qF -- "$anchor" "$POLICY"; then
        pass "policy contains anchor: $anchor"
    else
        fail_case "policy missing anchor: $anchor"
    fi
done

# The review policy names no CI provider; the caller search finds CI files by reference.
for provider in '.github/workflows/' '.gitlab-ci.yml' 'azure-pipelines.yml' 'Dockerfile'; do
    if grep -qF -- "$provider" "$POLICY"; then
        fail_case "policy still names a CI provider: $provider"
    else
        pass "policy names no CI provider: $provider"
    fi
done

# Every looping step points to the loop cap on its own line.
for pair in \
    'implement-plan.md:STEP-BUILD' \
    'implement-plan.md:STEP-REVIEW' \
    'manage-issues.md:STEP-REVIEW-PLAN' \
    'create-handoff.md:STEP-REVIEW-HANDOFF' \
    'repair-knowledge-files.md:STEP-REVIEW-KNOWLEDGE-REPAIR' \
    'repair-user-settings.md:STEP-REVIEW-SETTINGS-REPAIR' \
    'run-peer-review.md:STEP-ITERATE-REVIEW'; do
    file="${pair%%:*}"
    step="${pair#*:}"
    if grep -F -- "**$step**" "$PROCS/$file" | grep -qF 'Loop Cap'; then
        pass "$file $step points to the loop cap"
    else
        fail_case "$file $step does not point to the loop cap"
    fi
done

for anchor in \
    '# PROCEDURE RUN-PEER-REVIEW:' \
    'gh' \
    'glab' \
    'az' \
    'User AI Settings Directory' \
    'CI check runs' \
    'merge conflicts' \
    'review threads' \
    'acceptance criteria' \
    'caller' \
    'pipeline' \
    'Testing' \
    '## Required Compliance' \
    '## Accepted Risks / Waivers' \
    '## Not Checked'; do
    if grep -qF -- "$anchor" "$PROC"; then
        pass "procedure contains anchor: $anchor"
    else
        fail_case "procedure missing anchor: $anchor"
    fi
done

# Ensure neither module contains markdown tables.
for f in "$POLICY" "$PROC"; do
    if grep -qE '^\|' "$f"; then
        fail_case "markdown table found in $(basename "$f")"
    else
        pass "no markdown table in $(basename "$f")"
    fi
done

# Case 1: PATH-isolated mock gh CLI for PR metadata, CI check rollup, conflicts, and review threads.
mkdir -p "$WORK/bin" "$WORK/empty" "$WORK/home"
cat > "$WORK/bin/gh" <<'EOF'
#!/usr/bin/env bash
case "${1:-} ${2:-}" in
  "auth status")
    echo "Logged in to github.com as test-user"
    exit 0
    ;;
  "pr view")
    printf '42\tFix pipeline script\tCONFLICTING\tCloses #19\tci/lint:FAILURE\tthread-1:unresolved\n'
    exit 0
    ;;
  *)
    echo "unexpected write or unknown command: $*" >&2
    exit 2
    ;;
esac
EOF
chmod +x "$WORK/bin/gh"

if HOME="$WORK/home" PATH="$WORK/bin:/usr/bin:/bin" gh auth status >/dev/null 2>&1; then
    pass "mock gh CLI authenticates read-only"
else
    fail_case "mock gh CLI auth failed"
fi

pr_meta="$(HOME="$WORK/home" PATH="$WORK/bin:/usr/bin:/bin" gh pr view 42)"
if printf '%s\n' "$pr_meta" | grep -qF 'CONFLICTING' \
    && printf '%s\n' "$pr_meta" | grep -qF 'ci/lint:FAILURE' \
    && printf '%s\n' "$pr_meta" | grep -qF 'thread-1:unresolved'; then
    pass "mock gh pr view exposes conflict, CI failure, and unresolved review thread"
else
    fail_case "mock gh pr view check failed"
fi

# Case 2: missing provider CLI detected cleanly for fallback to git + Not Checked.
if HOME="$WORK/home" PATH="$WORK/empty" command -v gh >/dev/null 2>&1; then
    fail_case "unexpected gh in empty PATH"
else
    pass "missing provider CLI detected cleanly for fallback"
fi

# Case 3: validate sample Peer Review Report including Accepted Risks / Waivers without tables.
SAMPLE_REPORT="$WORK/2026-12-08_15-00_review-01.md"
cat > "$SAMPLE_REPORT" <<'EOF'
# Peer Review Report

**Date**: 2026-12-08 15:00
**Artifact**: `src/app.py`
**Round**: 1 of 3
**Scope**: `src/app.py`, `.github/workflows/ci.yml`
**Reviewer**: AI Assistant

## Critical

None.

## Major

None.

## Minor

None.

## Suggestions

None.

## Accepted Risks / Waivers

- **Project context**: POC prototype (non-production)
- **Waived rule**: SOC2 / external secret rotation automation (`## Required Compliance`)
- **Rationale**: User accepted static local `.env` for 14-day demo; no production data present
- **Date**: 2026-12-08
- **Follow-up/expiry**: Implement Vault integration before staging/production (`2026-12-22`)

## Not Checked

- Live production telemetry (POC environment only).

## Verdict

**APPROVED**
EOF

if ! grep -qE '^\|' "$SAMPLE_REPORT" \
    && grep -qE '^\*\*Round\*\*: [0-9]+ of [0-9]+$' "$SAMPLE_REPORT" \
    && grep -q '^## Critical$' "$SAMPLE_REPORT" \
    && grep -q '^## Major$' "$SAMPLE_REPORT" \
    && grep -q '^## Minor$' "$SAMPLE_REPORT" \
    && grep -q '^## Suggestions$' "$SAMPLE_REPORT" \
    && grep -q '^## Accepted Risks / Waivers$' "$SAMPLE_REPORT" \
    && grep -q '^## Not Checked$' "$SAMPLE_REPORT" \
    && grep -q '^## Verdict$' "$SAMPLE_REPORT"; then
    pass "sample peer review report matches updated template without tables"
else
    fail_case "sample peer review report failed template check"
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: peer-review-policy fixture."
    exit 1
fi
echo "PASSED: peer-review-policy fixture (sections, loop cap and step pointers, round header, no CI provider list, provider CLI, waiver tracking)."
exit 0
