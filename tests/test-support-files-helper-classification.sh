#!/bin/bash
# Every support-files Bash script is an end-user helper or a maintainer tool, as the README headings list them.
# Every end-user helper has a PowerShell sibling. Three mutants prove each check can fail.
# Usage: bash tests/test-support-files-helper-classification.sh [ROOT]
set -u
export LC_ALL=C

ROOT="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
fail=0

pass() { printf 'PASS %s\n' "$1"; }
fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

# Print the backticked script names under one README level-2 heading.
section_scripts() {
    # shellcheck disable=SC2016
    awk -v heading="## $2" '
        $0 == heading { on = 1; next }
        /^## / { on = 0 }
        on { print }
    ' "$1" | grep -oE '`[^`]*\.(sh|ps1)`' | tr -d '`' | sort -u
}

# Print one line per problem under the given root; exit 1 when there is any.
check_root() {
    local root="$1" readme enduser maint name stem rc=0 f
    readme="$root/support-files/README.md"
    enduser=$(section_scripts "$readme" "End-user helpers")
    maint=$(section_scripts "$readme" "Maintainer tools")
    [ -n "$enduser" ] || { echo "no scripts listed under the End-user helpers heading"; rc=1; }
    [ -n "$maint" ] || { echo "no scripts listed under the Maintainer tools heading"; rc=1; }
    for name in $enduser $maint; do
        [ -f "$root/support-files/$name" ] || { echo "listed but missing: $name"; rc=1; }
    done
    for f in "$root"/support-files/*.sh; do
        name=$(basename "$f")
        if ! printf '%s\n%s\n' "$enduser" "$maint" | grep -qxF "$name"; then
            echo "unclassified: $name"
            rc=1
        fi
    done
    for name in $enduser; do
        case "$name" in
            *.sh)
                stem="${name%.sh}"
                [ -f "$root/support-files/$stem.ps1" ] || { echo "missing PowerShell sibling: $stem.ps1 for $name"; rc=1; }
                ;;
        esac
    done
    return "$rc"
}

if problems=$(check_root "$ROOT"); then
    pass "every support-files script is classified and every end-user helper has a PowerShell sibling"
else
    fail_case "classification problems:"
    printf '%s\n' "$problems" | sed 's/^/  /'
fi

WORK=$(mktemp -d "${TMPDIR:-/tmp}/helper-classification.XXXXXX")
trap 'rm -rf "$WORK"' EXIT

victim=$(section_scripts "$ROOT/support-files/README.md" "End-user helpers" | grep '\.ps1$' | head -1)

# Run check_root on a mutated copy and require a failure with the expected message.
expect_failure() {
    local dir="$1" expected="$2" label="$3" out
    if out=$(check_root "$dir"); then
        fail_case "mutant: $label must fail"
    elif printf '%s\n' "$out" | grep -qF "$expected"; then
        pass "mutant: $label fails with: $expected"
    else
        fail_case "mutant: $label must fail with: $expected"
    fi
}

for m in a b c; do
    mkdir -p "$WORK/$m"
    cp -R "$ROOT/support-files" "$WORK/$m/"
done

# a: an end-user Bash script is listed and has no PowerShell sibling.
printf '#!/bin/bash\n' > "$WORK/a/support-files/fresh-helper.sh"
awk '{ print } $0 == "## End-user helpers" { print "- `fresh-helper.sh`: mutant" }' \
    "$WORK/a/support-files/README.md" > "$WORK/a/README.new"
mv "$WORK/a/README.new" "$WORK/a/support-files/README.md"
expect_failure "$WORK/a" "missing PowerShell sibling: fresh-helper.ps1" "an end-user script with no PowerShell sibling"

# b: a Bash script is in neither list.
printf '#!/bin/bash\n' > "$WORK/b/support-files/unlisted-extra-script.sh"
expect_failure "$WORK/b" "unclassified: unlisted-extra-script.sh" "an unlisted script"

# c: a listed PowerShell script does not exist.
if [ -n "$victim" ]; then
    rm -f "$WORK/c/support-files/$victim"
    expect_failure "$WORK/c" "listed but missing: $victim" "a listed script that does not exist"
else
    fail_case "no end-user PowerShell script is listed, so the listed-but-missing mutant cannot run"
fi

if [ "$fail" -eq 0 ]; then
    echo "PASSED: the helper classification and the PowerShell siblings."
    exit 0
fi
echo "FAILED: the helper classification or the PowerShell siblings."
exit 1
