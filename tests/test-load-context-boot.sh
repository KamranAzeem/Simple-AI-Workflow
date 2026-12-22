#!/bin/bash
# Dev-time fixture for the load-context boot contract and the built-in index recipe.
# Usage: ./tests/test-load-context-boot.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
HOME="$WORK/home"
PROJECT="$WORK/project"
export HOME

mkdir -p "$HOME/.ai/settings" "$HOME/.ai/knowledge" "$HOME/.ai/skills" "$HOME/.ai/backups"
mkdir -p "$PROJECT/ai"/{state,knowledge,shared/handoffs,issues/open,issues/in-progress,issues/closed,secrets,artifacts,code-review-reports,notes,pending,plans,daily-checkpoints,policies,skills}
mkdir -p "$PROJECT/design-docs/.git" "$PROJECT/ai/policies/.canaryhidden" "$PROJECT/ai/policies/tmp" "$PROJECT/ai/skills/example"
printf -- '---\nname: example\ndescription: Example skill.\n---\n' > "$PROJECT/ai/skills/example/SKILL.md"

for d in secrets artifacts code-review-reports notes pending plans; do
    printf 'canary-boot\n' > "$PROJECT/ai/$d/canary-$d.txt"
done
printf 'canary-boot\n' > "$PROJECT/ai/issues/closed/canary-closed.txt"
printf 'canary-boot\n' > "$PROJECT/design-docs/.git/canary-git.txt"
printf 'settings\n' > "$HOME/.ai/settings/user-settings.md"
printf 'knowledge\n' > "$HOME/.ai/knowledge/user-topic.md"
printf 'state\n' > "$PROJECT/ai/state/context.md"
printf 'state\n' > "$PROJECT/ai/state/progress.md"
printf 'state\n' > "$PROJECT/ai/state/next-steps.md"
printf 'coordination\n' > "$PROJECT/ai/shared/coordination.md"
printf '# Checkpoint\n' > "$PROJECT/ai/daily-checkpoints/2026-11-19.md"
printf 'open\n' > "$PROJECT/ai/issues/open/open-one.md"
printf '# design\n' > "$PROJECT/design-docs/design-one.md"
printf '# DO NOT MODIFY THIS FILE\n\nFixture.\n\n<!-- AI-ASSISTANT: READ-ONLY START -->\n\n# AI Policy: Fixture\n\nGovern the fixture.\n\n## Scope\n\n- Fixture.\n\n## Rules\n\n- Follow the fixture.\n\n## References\n\n- Fixture.\n\n<!-- AI-ASSISTANT: READ-ONLY END -->\n' > "$PROJECT/ai/policies/ai-policy-fixture.md"
printf '# DO NOT MODIFY THIS FILE\n\nCanary.\n\n<!-- AI-ASSISTANT: READ-ONLY START -->\n\n# AI Policy: Canary\n\nGovern the canary.\n\n## Scope\n\n- Canary.\n\n## Rules\n\n- Follow the canary.\n\n## References\n\n- Canary.\n\n<!-- AI-ASSISTANT: READ-ONLY END -->\n' > "$PROJECT/ai/policies/.canaryhidden/ai-policy-canaryhidden.md"
cp "$PROJECT/ai/policies/.canaryhidden/ai-policy-canaryhidden.md" "$PROJECT/ai/policies/tmp/ai-policy-canarytmp.md"
ln -s ai-policy-fixture.md "$PROJECT/ai/policies/ai-policy-canarylink.md"

fail=0
present() {
    local file="$1" needle="$2" label="$3"
    if grep -qF -- "$needle" "$file"; then
        printf 'PASS %s\n' "$label"
    else
        printf 'FAIL %s\n' "$label"
        fail=1
    fi
}

P="$ROOT/ai/procedures/load-context.md"
for anchor in "index-source=builtin" "[PENDING]" "age-source=commit|mtime" "STEP-STATE-FILE-PROOF-OF-READ" "Boot Scan Exclusions" "16 KB" "STEP-SKILLS-INDEX" "Workflow AI Skills Directory" "STEP-POLICY-LOADING" "path-probe.sh" "User AI Knowledge Directory" "Workflow AI Directory"; do
    present "$P" "$anchor" "procedure anchor: $anchor"
done

dev="$(cd "$PROJECT" && bash "$ROOT/support-files/validate-policy-authoring.sh" --index ai/policies/ai-policy-fixture.md 2>&1)"
dev_rc=$?
if [ "$dev_rc" -eq 0 ] && printf '%s\n' "$dev" | grep -q 'summary|modules=1'; then
    printf 'PASS %s\n' "the dev index oracle still works on the fixture"
else
    printf 'FAIL the dev index oracle failed on the fixture\n'
    fail=1
fi

# Verify validate-protocol.sh accepts AGENTS.md without pending/secrets anchors
# and still rejects a fixture missing a remaining key.
VAL_PROJ="$WORK/val-proj"
mkdir -p "$VAL_PROJ/ai/shared" "$VAL_PROJ/ai/state"
cp -r "$ROOT/ai/policies" "$VAL_PROJ/ai/policies"
cp -r "$ROOT/ai/procedures" "$VAL_PROJ/ai/procedures"
cp "$ROOT/AGENTS.md" "$VAL_PROJ/AGENTS.md"
cp "$ROOT/ai/shared/coordination.md" "$VAL_PROJ/ai/shared/coordination.md"
cp "$ROOT/ai-customization.md" "$VAL_PROJ/ai-customization.md"
val_ok="$(cd "$VAL_PROJ" && bash "$ROOT/support-files/validate-protocol.sh" 2>&1)"
if ! printf '%s\n' "$val_ok" | grep -q 'Configuration mapping verified.'; then
    printf 'FAIL validator did not pass CONFIG_KEYS without pending/secrets anchors\n'
    fail=1
else
    printf 'PASS %s\n' "validator accepts AGENTS.md without pending/secrets anchors"
fi
grep -v 'Project Notes Directory' "$ROOT/AGENTS.md" > "$VAL_PROJ/AGENTS.md"
val_bad="$(cd "$VAL_PROJ" && bash "$ROOT/support-files/validate-protocol.sh" 2>&1)"
val_bad_rc=$?
if [ "$val_bad_rc" -ne 0 ] && printf '%s\n' "$val_bad" | grep -q 'Missing configuration key: Project Notes Directory'; then
    printf 'PASS %s\n' "validator rejects AGENTS.md missing a remaining key"
else
    printf 'FAIL validator failed to reject missing Project Notes Directory\n'
    fail=1
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: boot contract fixture."
    exit 1
fi
echo "PASSED: boot contract fixture (procedure anchors, built-in index, canaries, dev index)."
exit 0
