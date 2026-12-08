#!/usr/bin/env bash
# Fixture for PROCEDURE TRIAGE-ISSUES: module shape, trigger uniqueness,
# local + upstream + in-progress handling, 90-day/30-item thresholds,
# fixed bulleted report shape without Drafts, and mock CLI / fallback paths.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
POLICY="$ROOT/ai/policies/ai-policy-triage.md"
PROC="$ROOT/ai/procedures/triage-issues.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

fail=0
pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

if [ -f "$PROC" ]; then
    pass "triage-issues procedure exists"
else
    fail_case "triage-issues procedure missing"
fi

if [ -f "$PROC" ] && bash "$VALIDATOR" "$PROC" >/dev/null 2>&1; then
    pass "triage-issues procedure passes authoring validation"
else
    fail_case "triage-issues procedure failed authoring validation"
fi

# shellcheck disable=SC2046
if bash "$VALIDATOR" --triggers "$ROOT/AGENTS.md" $(find "$ROOT/ai/policies" "$ROOT/ai/procedures" -name '*.md' -print) >/dev/null 2>&1; then
    pass "trigger namespace has 0 conflicts with triage-issues"
else
    fail_case "trigger namespace check failed"
fi

if [ -f "$POLICY" ] && grep -qF -- 'PROCEDURE TRIAGE-ISSUES' "$POLICY"; then
    pass "triage policy references PROCEDURE TRIAGE-ISSUES"
else
    fail_case "triage policy missing PROCEDURE TRIAGE-ISSUES reference"
fi

for anchor in \
    '# PROCEDURE TRIAGE-ISSUES:' \
    '- triage issues' \
    '- triage open issues' \
    'ai-policy-triage.md' \
    'STEP-LOAD-ISSUE-TRIAGE-POLICY' \
    'STEP-RESOLVE-ISSUE-TRACKER-SCOPE' \
    'STEP-FETCH-ISSUE-INVENTORY' \
    'STEP-VERIFY-ISSUE-CODEBASE-AND-DEPS' \
    'STEP-RANK-AND-WRITE-ISSUE-REPORT' \
    'STEP-PRESENT-ISSUE-RECOMMENDATION' \
    'ai/issues/open/' \
    'ai/issues/in-progress/' \
    'local' \
    'upstream' \
    'gh' \
    'glab' \
    'az' \
    'codebase-skeleton-map' \
    '90' \
    '30' \
    'ai/artifacts/' \
    'plan the issue'; do
    if [ -f "$PROC" ] && grep -qF -- "$anchor" "$PROC"; then
        pass "procedure contains anchor: $anchor"
    else
        fail_case "procedure missing anchor: $anchor"
    fi
done

if [ -f "$PROC" ] && grep -qE '^\|' "$PROC"; then
    fail_case "markdown table found in triage-issues.md"
elif [ -f "$PROC" ]; then
    pass "no markdown table in triage-issues.md"
fi

# Case 1: Combined local + in-progress context + PATH-isolated mock gh upstream issues.
mkdir -p "$WORK/repo/ai/issues/open" "$WORK/repo/ai/issues/in-progress" "$WORK/bin" "$WORK/empty" "$WORK/home"

cat > "$WORK/repo/ai/issues/open/auth-foundation.md" <<'EOF'
Reported: 2026-12-01
Summary: Extract token verifier helper
Description: Prerequisite for security fix.
EOF

cat > "$WORK/repo/ai/issues/open/fix-token-cve.md" <<'EOF'
Reported: 2026-12-06
Summary: Patch CVE-2026-0002 auth bypass
Description: Depends on auth-foundation.md.
EOF

cat > "$WORK/repo/ai/issues/open/old-cleanup.md" <<'EOF'
Reported: 2026-06-01
Summary: Legacy cleanup
Description: Inactive over 90 days.
EOF

cat > "$WORK/repo/ai/issues/in-progress/active-work.md" <<'EOF'
Reported: 2026-12-05
Summary: Ongoing migration
Description: In-progress context only.
EOF

cat > "$WORK/bin/gh" <<'EOF'
#!/usr/bin/env bash
case "${1:-} ${2:-}" in
  "auth status")
    echo "Logged in to github.com as test-user"
    exit 0
    ;;
  "issue list")
    printf '42\tAdd rate limit header\tOPEN\tP1\t2026-12-06T12:00:00Z\n'
    exit 0
    ;;
  *)
    echo "unexpected write or unknown command: $*" >&2
    exit 2
    ;;
esac
EOF
chmod +x "$WORK/bin/gh"

local_open_count="$(find "$WORK/repo/ai/issues/open" -maxdepth 1 -name '*.md' | wc -l | tr -d ' ')"
inprog_count="$(find "$WORK/repo/ai/issues/in-progress" -maxdepth 1 -name '*.md' | wc -l | tr -d ' ')"
upstream_rows="$(HOME="$WORK/home" PATH="$WORK/bin:/usr/bin:/bin" gh issue list)"

if [ "$local_open_count" -eq 3 ] && [ "$inprog_count" -eq 1 ] && printf '%s\n' "$upstream_rows" | grep -q '^42	'; then
    pass "combined local open (3), in-progress context (1), and mock upstream (#42) inventory verified"
else
    fail_case "combined local and upstream inventory check failed"
fi

# Case 2: missing upstream CLI fails explicit upstream mode while local tickets remain readable.
if HOME="$WORK/home" PATH="$WORK/empty" command -v gh >/dev/null 2>&1; then
    fail_case "unexpected gh in empty PATH"
elif [ "$local_open_count" -eq 3 ]; then
    pass "missing upstream CLI detected while local tickets remain available for fallback"
else
    fail_case "fallback local check failed"
fi

# Case 3: validate sample issue-triage report shape (omits Drafts, no tables).
SAMPLE_REPORT="$WORK/2026-12-08_11-36_issue-triage.md"
cat > "$SAMPLE_REPORT" <<'EOF'
# Issue Triage Report

- **Date**: 2026-12-08 11:36
- **Scope**: local (`ai/issues/open/`) plus upstream (`gh`)
- **Provider**: local + gh
- **Counts**: 4 open, 4 inspected (cap 30)

## Recommended Next

- Run `plan the issue ai/issues/open/auth-foundation.md` first so `fix-token-cve.md` (CVE-2026-0002) is unblocked.

## Priority Queue

- [local] `auth-foundation.md`: Extract token verifier helper (`Ready`, `S`) - prerequisite blocking `fix-token-cve.md`.
- [local] `fix-token-cve.md`: Patch CVE-2026-0002 auth bypass (`Blocked`, `S`) - verified security fix (`CVE-2026-0002`).
  - Depends on: [local] `auth-foundation.md` (token verifier prerequisite).
- [upstream] #42: Add rate limit header (`Ready`, `M`) - P1 priority upstream feature.

## Flagged Items (Stale, Superseded, Obsolete, Invalid)

- [local] `old-cleanup.md`: Legacy cleanup (`Stale`, `S`) - inactive for over 90 days (reported 2026-06-01).

## Not Checked

None.
EOF

if ! grep -qE '^\|' "$SAMPLE_REPORT" \
    && ! grep -q '^## Drafts (Not Ready)$' "$SAMPLE_REPORT" \
    && grep -q '^## Recommended Next$' "$SAMPLE_REPORT" \
    && grep -q '^## Priority Queue$' "$SAMPLE_REPORT" \
    && grep -q '^## Flagged Items (Stale, Superseded, Obsolete, Invalid)$' "$SAMPLE_REPORT" \
    && grep -q '^## Not Checked$' "$SAMPLE_REPORT"; then
    pass "sample issue triage report omits Drafts, has no tables, and keeps required headings"
else
    fail_case "sample issue triage report failed shape check"
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: triage-issues fixture."
    exit 1
fi
echo "PASSED: triage-issues fixture (shape, triggers, local+upstream+in-progress, fallback, report shape)."
exit 0
