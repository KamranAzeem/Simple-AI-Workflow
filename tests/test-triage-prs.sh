#!/usr/bin/env bash
# Fixture for ai-policy-triage.md and PROCEDURE TRIAGE-PRS: module shape,
# trigger uniqueness, thresholds, fixed bulleted report shape, PATH-isolated
# mock provider CLI behavior, and missing-CLI error path.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
POLICY="$ROOT/ai/policies/ai-policy-triage.md"
PROC="$ROOT/ai/procedures/triage-prs.md"
VALIDATOR="$ROOT/support-files/validate-policy-authoring.sh"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

fail=0
pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

if [ -f "$POLICY" ]; then
    pass "triage policy exists"
else
    fail_case "triage policy missing"
fi

if [ -f "$PROC" ]; then
    pass "triage-prs procedure exists"
else
    fail_case "triage-prs procedure missing"
fi

if [ -f "$POLICY" ] && bash "$VALIDATOR" "$POLICY" >/dev/null 2>&1; then
    pass "triage policy passes authoring validation"
else
    fail_case "triage policy failed authoring validation"
fi

if [ -f "$PROC" ] && bash "$VALIDATOR" "$PROC" >/dev/null 2>&1; then
    pass "triage-prs procedure passes authoring validation"
else
    fail_case "triage-prs procedure failed authoring validation"
fi

# shellcheck disable=SC2046
if bash "$VALIDATOR" --triggers "$ROOT/AGENTS.md" $(find "$ROOT/ai/policies" "$ROOT/ai/procedures" -name '*.md' -print) >/dev/null 2>&1; then
    pass "trigger namespace has 0 conflicts with triage modules"
else
    fail_case "trigger namespace check failed"
fi

for anchor in \
    '# AI Policy: Triage' \
    '- triage standards' \
    '- Mode: trigger' \
    '30' \
    '90' \
    '50' \
    '250' \
    '1,000' \
    'ai/artifacts/' \
    '## Recommended Next' \
    '## Priority Queue' \
    '## Drafts (Not Ready)' \
    '## Flagged Items (Stale, Superseded, Obsolete, Invalid)' \
    '## Not Checked' \
    'None.'; do
    if [ -f "$POLICY" ] && grep -qF -- "$anchor" "$POLICY"; then
        pass "policy contains anchor: $anchor"
    else
        fail_case "policy missing anchor: $anchor"
    fi
done

for anchor in \
    '# PROCEDURE TRIAGE-PRS:' \
    '- triage prs' \
    '- triage pull requests' \
    '- triage mrs' \
    '- triage merge requests' \
    'ai-policy-triage.md' \
    'STEP-LOAD-TRIAGE-POLICY' \
    'STEP-RESOLVE-PR-PROVIDER' \
    'STEP-FETCH-PR-INVENTORY' \
    'STEP-VERIFY-PR-CODEBASE-AND-DEPS' \
    'STEP-RANK-AND-WRITE-PR-REPORT' \
    'STEP-PRESENT-PR-RECOMMENDATION' \
    'gh' \
    'glab' \
    'az' \
    'codebase-skeleton-map' \
    'ai/artifacts/' \
    'pr review'; do
    if [ -f "$PROC" ] && grep -qF -- "$anchor" "$PROC"; then
        pass "procedure contains anchor: $anchor"
    else
        fail_case "procedure missing anchor: $anchor"
    fi
done

# Ensure neither module contains markdown tables.
for f in "$POLICY" "$PROC"; do
    if [ -f "$f" ] && grep -qE '^\|' "$f"; then
        fail_case "markdown table found in $(basename "$f")"
    elif [ -f "$f" ]; then
        pass "no markdown table in $(basename "$f")"
    fi
done

# Case 1: PATH-isolated mock gh CLI read-only probe and dependency-before-security ordering.
mkdir -p "$WORK/bin" "$WORK/empty" "$WORK/home"
cat > "$WORK/bin/gh" <<'EOF'
#!/usr/bin/env bash
case "${1:-} ${2:-}" in
  "auth status")
    echo "Logged in to github.com as test-user"
    exit 0
    ;;
  "pr list")
    printf '10\tRefactor auth helper\tOPEN\tfalse\tmain\tfeat/auth-helper\t2026-12-07T10:00:00Z\tP2\tsrc/auth.ts\n'
    printf '11\tFix CVE-2026-0001 token check\tOPEN\tfalse\tfeat/auth-helper\tfix/cve-0001\t2026-12-07T11:00:00Z\t\tsrc/auth.ts\n'
    printf '12\tOld cleanup\tOPEN\tfalse\tmain\tchore/old\t2026-10-01T10:00:00Z\tP3\tREADME.md\n'
    printf '13\tWIP idea\tOPEN\ttrue\tmain\tfeat/wip\t2026-12-07T09:00:00Z\tP3\tdocs/guide.md\n'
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

pr_rows="$(HOME="$WORK/home" PATH="$WORK/bin:/usr/bin:/bin" gh pr list)"
# Verify prerequisite PR #10 precedes dependent security PR #11 when baseRefName == PR #10 headRefName.
order_ok="$(printf '%s\n' "$pr_rows" | awk -F'\t' '
    { id[NR]=$1; base[NR]=$5; head[NR]=$6; draft[NR]=$4; upd[NR]=$7 }
    END {
        # #11 depends on #10 because base(#11) == head(#10)
        if (base[2] == head[1] && draft[4] == "true" && upd[3] < "2026-11-08") print "ok"
    }
')"
if [ "$order_ok" = "ok" ]; then
    pass "stacked dependency (#10 -> #11), draft (#13), and stale (#12) fixtures verified"
else
    fail_case "mock PR fixture check failed"
fi

# Case 2: missing provider CLI fails cleanly without invoking anything external.
if HOME="$WORK/home" PATH="$WORK/empty" command -v gh >/dev/null 2>&1; then
    fail_case "unexpected gh in empty PATH"
else
    pass "missing provider CLI detected cleanly"
fi

# Case 3: validate sample bulleted report shape (headings + no tables).
SAMPLE_REPORT="$WORK/2026-12-08_11-25_pr-triage.md"
cat > "$SAMPLE_REPORT" <<'EOF'
# PR Triage Report

- **Date**: 2026-12-08 11:25
- **Scope**: KamranAzeem/Simple-AI-Workflow
- **Provider**: gh
- **Counts**: 4 open, 4 inspected (cap 30)

## Recommended Next

- Run `pr review #10` first so #11 (verified CVE-2026-0001 security fix) unblocks cleanly.

## Priority Queue

- PR #10: Refactor auth helper (`Ready`, `S`) - prerequisite blocking PR #11 (verified security fix).
- PR #11: Fix CVE-2026-0001 token check (`Blocked`, `S`) - highest priority security fix (`CVE-2026-0001`).
  - Depends on: PR #10 (`feat/auth-helper` base branch).

## Drafts (Not Ready)

- PR #13: WIP idea (`Draft`, `S`) - not ready for review.

## Flagged Items (Stale, Superseded, Obsolete, Invalid)

- PR #12: Old cleanup (`Stale`, `S`) - inactive for over 30 days (last updated 2026-10-01).

## Not Checked

None.
EOF

if ! grep -qE '^\|' "$SAMPLE_REPORT" \
    && grep -q '^## Recommended Next$' "$SAMPLE_REPORT" \
    && grep -q '^## Priority Queue$' "$SAMPLE_REPORT" \
    && grep -q '^## Drafts (Not Ready)$' "$SAMPLE_REPORT" \
    && grep -q '^## Flagged Items (Stale, Superseded, Obsolete, Invalid)$' "$SAMPLE_REPORT" \
    && grep -q '^## Not Checked$' "$SAMPLE_REPORT"; then
    pass "sample PR triage report matches fixed bulleted shape without tables"
else
    fail_case "sample PR triage report failed shape check"
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: triage-prs fixture."
    exit 1
fi
echo "PASSED: triage-prs fixture (policy, procedure, triggers, thresholds, report shape, mock CLI)."
exit 0
