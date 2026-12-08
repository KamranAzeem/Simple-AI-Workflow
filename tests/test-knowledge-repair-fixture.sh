#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HEADER='> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.'
ART_DATE="2026-11-09"

usage() {
    echo "usage: $0 --prepare | --simulate ROOT | --verify ROOT | --all"
}

fail() {
    echo "FAIL: $*"
    exit 1
}

knowledge_count() {
    local store="$1"
    find "$store" -type f -name '*.md' ! -path '*/tickets/*' ! -path '*/codebase-maps/*' ! -name 'issue-template.md' | wc -l
}

knowledge_recommendation() {
    local count
    count="$(knowledge_count "$1")"
    if [ "$count" -ge 50 ]; then
        echo "recommend repair ($count)"
    else
        echo "no repair ($count)"
    fi
}

make_note() {
    local path="$1" title="$2" body="$3"
    printf '%s\n\n# %s\n\n## Context\n\n%s\n\n## Rule or Fix\n\n- Keep the rule.\n\n## Why\n\n- The rule matters.\n\n## Verify\n\n- Confirm the rule.\n' \
        "$HEADER" "$title" "$body" > "$path"
}

prepare() {
    local root project home pk gk i n dir
    root="$(mktemp -d /tmp/kilo/knowledge-repair-fixture.XXXXXX)"
    project="$root/project"
    home="$root/home"
    pk="$project/ai/knowledge"
    gk="$home/.ai/knowledge"
    mkdir -p "$pk/tickets" "$gk" "$project/ai/state" "$project/ai/daily-checkpoints" \
        "$project/ai/artifacts" "$home/.ai/settings"

    for i in $(seq -w 1 51); do
        make_note "$pk/small-$i.md" "Small lesson $i" "A small project lesson $i."
    done

    printf '# Issue Ticket Template\n\nTemplate body.\n' > "$pk/issue-template.md"
    mkdir -p "$pk/codebase-maps/infrastructure"
    make_note "$pk/codebase-maps/docs.md" "Codebase Skeleton Map: docs" "Level 0 map under 3 KB."
    make_note "$pk/codebase-maps/infrastructure/docs.md" "Codebase Skeleton Map: infrastructure/docs" "Level 0 map under 3 KB."
    make_note "$pk/codebase-skeleton-map-example.md" "Codebase Skeleton Map: example" "Level 0 single-repo map under 3 KB."
    {
        printf '%s\n\n# Compliant Kubernetes Rollout Checks\n\n## Context\n\nRollout verification checklist.\n\n## Rule or Fix\n\n' "$HEADER"
        for i in $(seq 1 55); do
            printf -- '- Check rollout condition %02d on deployment readiness and pod health before continuing.\n' "$i"
        done
        printf '\n## Why\n\n- Prevents incomplete rollouts from passing checks.\n\n## Verify\n\n- Confirm rollout status exits 0.\n'
    } > "$pk/compliant-k8s-rollout-checks.md"
    cat > "$pk/tickets/t-1.md" <<'EOF'
Tracker-State: Done
URL:

# Ticket T-1: Closed fixture ticket

## Context

- A closed customer ticket shadow.

## Decisions and Outcomes

- Closed after verification.

## Blockers

- None.

## References

- PR #101

## Closing Conditions

- Tracker-State is Done.
EOF
    cat > "$pk/tickets/t-2.md" <<'EOF'
Tracker-State: Open
URL:

# Ticket T-2: Open fixture ticket

## Context

- An open customer ticket shadow.

## Decisions and Outcomes

- Pending investigation.

## Blockers

- None.

## References

- None.

## Closing Conditions

- Pending resolution.
EOF

    {
        printf '%s\n\n# PostgreSQL Operations\n\n' "$HEADER"
        for topic in postgresql-grs-and-restore postgresql-migration-service-replication postgresql-parameters-extensions-iac postgresql-autovacuum-and-performance; do
            printf '## Topic: %s\n\n## Rule or Fix\n\n- Rule for %s.\n\n## Why\n\n- It matters.\n\n' "$topic" "$topic"
            for i in $(seq 1 60); do
                printf 'Detail line %s for %s keeps this topic over the automatic review size.\n' "$i" "$topic"
            done
            printf '\n## Verify\n\n- Confirm it.\n\n## Evidence\n\nIncident narrative for %s.\n\n' "$topic"
        done
    } > "$pk/postgresql-operations.md"

    make_note "$pk/postgresql-backup-command.md" "PostgreSQL backup command" "Run the backup command for this project."
    printf '%s\n\n# Incident Evidence File\n\n## Context\n\nAn incident.\n\n## Evidence\n\nOnly narrative for the incident.\n\n## Rule or Fix\n\n- Keep the reusable rule.\n\n## Why\n\n- The rule is reusable.\n\n## Verify\n\n- Confirm the rule.\n' "$HEADER" > "$pk/incident-only.md"

    make_note "$pk/postgresql-restore-and-pitr.md" "PostgreSQL restore and PITR" "Use the restore procedure."
    make_note "$gk/postgresql-restore-and-pitr.md" "PostgreSQL restore and PITR" "Use the restore procedure."

    make_note "$pk/pr-review-123.md" "PR review finding" "A per-PR finding."
    printf '%s\n\n# Repository Inventory\n\nA generated inventory.\n' "$HEADER" > "$pk/ado-repository-inventory.md"

    for n in 49 50 51; do
        dir="$root/stores/$n"
        mkdir -p "$dir"
        for i in $(seq -w 1 "$n"); do
            make_note "$dir/lesson-$i.md" "Lesson $i" "Lesson $i."
        done
    done

    printf '# User Settings\n\n- Knowledge pointer: ai/knowledge/postgresql-operations.md\n' \
        > "$home/.ai/settings/user-settings.md"

    echo "$root"
}

simulate() {
    local root project home pk gk art gback target f before after skipped
    root="$1"
    project="$root/project"
    home="$root/home"
    pk="$project/ai/knowledge"
    gk="$home/.ai/knowledge"
    art="$project/ai/artifacts/knowledge-repair-$ART_DATE"
    gback="$home/.ai/knowledge-repair-backups/$ART_DATE/user"
    mkdir -p "$art/project" "$gback"
    # Stage only repair candidates in the backup; compliant files are skipped in place.
    skipped=0
    while IFS= read -r f; do
        [ -f "$f" ] || continue
        case "$f" in
            */compliant-k8s-rollout-checks.md|*/codebase-maps/*.md|*/codebase-skeleton-map-*.md)
                skipped=$((skipped + 1))
                continue
                ;;
        esac
        rel="${f#"$pk"/}"
        mkdir -p "$art/project/$(dirname "$rel")"
        cp -a "$f" "$art/project/$rel"
    done < <(find "$pk" -type f -name '*.md')
    cp -a "$gk/." "$gback/"
    before="$(knowledge_count "$pk")"

    awk -v pk="$pk" -v header="$HEADER" '
        /^## Topic: / {
            name = $0
            sub(/^## Topic: /, "", name)
            out = pk "/" name ".md"
            print header > out
            print "\n# " name "\n\n## Context\n\nSplit from the operations note.\n" > out
            in_evidence = 0
            next
        }
        /^## Evidence$/ { in_evidence = 1; next }
        /^## / { in_evidence = 0 }
        { if (out != "" && !in_evidence) print > out }
    ' "$pk/postgresql-operations.md"
    rm "$pk/postgresql-operations.md"

    rm -f "$pk/postgresql-restore-and-pitr.md"
    rm -f "$pk/tickets/t-1.md"
    mv "$pk/ado-repository-inventory.md" "$project/ai/artifacts/"

    target="$pk/postgresql-operations-small-lessons.md"
    printf '%s\n\n# PostgreSQL Operations Small Lessons\n\n## Context\n\nMerged small lessons.\n\n## Rule or Fix\n' "$HEADER" > "$target"
    for f in "$pk"/*.md; do
        [ -f "$f" ] || continue
        [ "$f" = "$target" ] && continue
        case "$f" in
            */tickets/*|*/codebase-maps/*) continue ;;
        esac
        [ "$(basename "$f")" = "issue-template.md" ] && continue
        case "$(basename "$f")" in
            codebase-skeleton-map-*.md|codebase-map-*.md|compliant-k8s-rollout-checks.md) continue ;;
        esac
        if [ "$(wc -c < "$f")" -lt 3000 ]; then
            sed -n '/^## Rule or Fix/,/^## Why/p' "$f" | sed '1d' | sed '$d' >> "$target"
            rm "$f"
        fi
    done
    printf '\n## Why\n\n- The merged lessons belong to one topic.\n\n## Verify\n\n- Confirm the merged rules.\n' >> "$target"

    printf 'dangling pointer: ai/knowledge/postgresql-operations.md (settings)\n' > "$art/pointers.txt"
    after="$(knowledge_count "$pk")"

    {
        printf '# Knowledge Repair Manifest %s\n\n' "$ART_DATE"
        printf -- '- Store: project\n'
        printf -- '- Counts: %s -> %s files\n' "$before" "$after"
        printf -- '- Backups: %s; %s\n' "$art/project/" "$gback/"
        printf -- '- Skipped compliant: %s\n\n' "$skipped"
        printf '## Items\n\n'
        printf -- '- `postgresql-operations` | `%s/postgresql-operations.md` -> `%s/postgresql-grs-and-restore.md` | trimmed | split by topic\n' "$pk" "$pk"
        printf -- '- `small-lessons` | `%s/small-*.md` -> `%s/postgresql-operations-small-lessons.md` | merged | merged under 3,000 bytes\n' "$pk" "$pk"
        printf -- '- `incident-only` | `%s/incident-only.md` -> `%s/postgresql-operations-small-lessons.md` | removed as incident evidence | rule merged\n' "$pk" "$pk"
        printf -- '- `postgresql-restore-and-pitr` | `%s/postgresql-restore-and-pitr.md` -> `%s/postgresql-restore-and-pitr.md` | merged | kept user store copy\n' "$pk" "$gk"
        printf -- '- `pr-review-123` | `%s/pr-review-123.md` -> `%s/postgresql-operations-small-lessons.md` | merged | folded into topic file\n' "$pk" "$pk"
        printf -- '- `ado-repository-inventory` | `%s/ado-repository-inventory.md` -> `%s/ai/artifacts/ado-repository-inventory.md` | trimmed | moved generated inventory to artifacts\n' "$pk" "$project"
        printf -- '- `ticket-t-1` | `%s/tickets/t-1.md` -> none | removed as defined garbage | retired Done ticket shadow\n' "$pk"
        printf -- '- `ticket-t-2` | `%s/tickets/t-2.md` -> `%s/tickets/t-2.md` | kept | open ticket shadow preserved\n' "$pk" "$pk"
        printf -- '- `settings-pointer` | `%s/.ai/settings/user-settings.md` -> none | preserved ambiguous | reported dangling settings pointer\n' "$home"
    } > "$art/manifest.md"

    printf '# Project Context\n\n## Current Status\n\n- Knowledge repair: before %s files, after %s files.\n- Manifest: %s\n- Project backup: %s\n- User backup: %s\n' \
        "$before" "$after" "$art/manifest.md" "$art/project/" "$gback/" > "$project/ai/state/context.md"
    printf '# Daily Checkpoint %s\n\n## Knowledge repair\n\n- Before: %s files\n- After: %s files\n- Manifest: %s\n' \
        "$ART_DATE" "$before" "$after" "$art/manifest.md" > "$project/ai/daily-checkpoints/$ART_DATE.md"
}

verify() {
    local root project home pk gk art gback count
    root="$1"
    project="$root/project"
    home="$root/home"
    pk="$project/ai/knowledge"
    gk="$home/.ai/knowledge"
    art="$project/ai/artifacts/knowledge-repair-$ART_DATE"
    gback="$home/.ai/knowledge-repair-backups/$ART_DATE/user"

    count="$(knowledge_count "$pk")"
    [ "$count" -le 50 ] || fail "store count $count is over 50"
    [ "$(knowledge_recommendation "$root/stores/49")" = "no repair (49)" ] || fail "49-file store recommends a repair"
    [ "$(knowledge_recommendation "$root/stores/50")" = "recommend repair (50)" ] || fail "50-file store does not recommend a repair"
    [ "$(knowledge_recommendation "$root/stores/51")" = "recommend repair (51)" ] || fail "51-file store does not recommend a repair"

    for topic in postgresql-grs-and-restore postgresql-migration-service-replication postgresql-parameters-extensions-iac postgresql-autovacuum-and-performance; do
        [ -f "$pk/$topic.md" ] || fail "split topic missing: $topic"
    done
    [ -f "$pk/postgresql-operations-small-lessons.md" ] || fail "merge target missing"
    grep -q 'Keep the rule.' "$pk/postgresql-operations-small-lessons.md" || fail "merged rule missing"
    grep -q 'Keep the reusable rule.' "$pk/postgresql-operations-small-lessons.md" || fail "incident rule missing"
    ! grep -R -q 'Only narrative' "$pk" || fail "incident evidence remains"
    ! grep -R -q 'Incident narrative' "$pk" || fail "split evidence remains"

    [ -f "$pk/compliant-k8s-rollout-checks.md" ] || fail "compliant file missing"
    [ ! -f "$art/project/compliant-k8s-rollout-checks.md" ] || fail "compliant file was unnecessarily backed up"
    ! grep -q 'compliant-k8s-rollout-checks' "$art/manifest.md" || fail "compliant file listed in manifest items"
    grep -qE '^- Skipped compliant: [1-9][0-9]*$' "$art/manifest.md" || fail "manifest Skipped compliant count missing"

    [ -f "$gk/postgresql-restore-and-pitr.md" ] || fail "user duplicate missing"
    [ ! -f "$pk/postgresql-restore-and-pitr.md" ] || fail "project duplicate remains"
    [ ! -f "$pk/pr-review-123.md" ] || fail "per-PR file remains"
    [ -f "$project/ai/artifacts/ado-repository-inventory.md" ] || fail "inventory not moved"
    [ ! -f "$pk/ado-repository-inventory.md" ] || fail "inventory remains in the store"
    [ ! -f "$pk/tickets/t-1.md" ] || fail "Done ticket not retired"
    [ -f "$pk/tickets/t-2.md" ] || fail "Open ticket retired"
    [ -f "$pk/issue-template.md" ] || fail "template missing"
    [ -f "$pk/codebase-maps/docs.md" ] || fail "small nested codebase map docs.md merged or removed"
    [ -f "$pk/codebase-maps/infrastructure/docs.md" ] || fail "small nested codebase map infrastructure/docs.md merged or removed"
    [ -f "$pk/codebase-skeleton-map-example.md" ] || fail "small codebase-skeleton-map-example.md merged or removed"

    grep -q 'codebase-maps/' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "knowledge policy missing codebase-maps/ exemption"
    grep -q 'codebase-maps/' "$REPO/ai/procedures/repair-knowledge-files.md" || fail "repair procedure missing codebase-maps/ exemption"
    grep -q 'codebase-maps/' "$REPO/ai/procedures/write-checkpoint.md" || fail "checkpoint procedure missing codebase-maps/ exemption"
    grep -q 'STEP-PRESCAN-KNOWLEDGE-CORPUS' "$REPO/ai/procedures/repair-knowledge-files.md" || fail "repair procedure missing STEP-PRESCAN-KNOWLEDGE-CORPUS"
    grep -q 'deep' "$REPO/ai/procedures/repair-knowledge-files.md" || fail "repair procedure missing deep qualifier"
    if grep -nE 'STEP-DRY-RUN-KNOWLEDGE-REPAIR|dry run' "$REPO/ai/policies/ai-policy-knowledge.md" "$REPO/ai/procedures/repair-knowledge-files.md"; then
        fail "retired dry run wording remains in knowledge repair policy or procedure"
    fi

    grep -q 'postgresql-operations.md' "$art/pointers.txt" || fail "dangling pointer not reported"
    grep -q 'removed as incident evidence' "$art/manifest.md" || fail "evidence disposition missing"
    grep -q 'split by topic' "$art/manifest.md" || fail "split disposition missing"
    grep -q 'retired' "$art/manifest.md" || fail "retirement disposition missing"
    grep -q '^# Knowledge Repair Manifest ' "$art/manifest.md" || fail "manifest heading missing"
    grep -q '^- Skipped compliant:' "$art/manifest.md" || fail "manifest Skipped compliant field missing"
    grep -q '^## Items$' "$art/manifest.md" || fail "manifest Items section missing"
    ! grep -q '^|' "$art/manifest.md" || fail "manifest must not contain markdown tables"
    ! grep -q '^> \*\*Knowledge file\.\*\*' "$pk/tickets/t-2.md" || fail "ticket shadow should not require standard knowledge header"
    grep -q '^Tracker-State: Open' "$pk/tickets/t-2.md" || fail "ticket shadow Tracker-State missing"
    grep -q '### Ticket Shadow Shape' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "Ticket Shadow Shape missing from ai-policy-knowledge.md"
    grep -q '### Knowledge Repair Manifest Template' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "Knowledge Repair Manifest Template missing from ai-policy-knowledge.md"
    grep -qE 'Exempt.*tickets/.*Knowledge file' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "tickets/ header exemption missing from ai-policy-knowledge.md"
    [ -f "$art/project/postgresql-operations.md" ] || fail "project backup missing"
    [ -f "$gback/postgresql-restore-and-pitr.md" ] || fail "user backup missing"
    ! find "$art" -name '*candidate*' | grep -q . || fail "candidate left behind"

    grep -q '### Knowledge Lookup' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "Knowledge Lookup missing"
    grep -q '### Knowledge Retirement' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "Knowledge Retirement missing"
    grep -q 'six or fewer hyphen-separated segments' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "naming rule missing"
    grep -q '50 knowledge files per store' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "review threshold missing"
    grep -q '3,000 bytes' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "merge floor missing"
    grep -q '## Knowledge Invariant' "$REPO/ai/policies/ai-policy-common.md" || fail "common knowledge invariant missing"
    grep -q 'User AI Settings Directory' "$REPO/ai/policies/ai-policy-common.md" || fail "common settings invariant missing"
    grep -q -- '- knowledge file standards' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "knowledge trigger missing"
    grep -q -- '- Mode: trigger' "$REPO/ai/policies/ai-policy-knowledge.md" || fail "knowledge loading mode missing"
    grep -q 'ai-policy-knowledge.md' "$REPO/ai/procedures/load-context.md" || fail "load-context does not load the knowledge plug-in"
    grep -q 'ai-policy-knowledge.md' "$REPO/ai/procedures/write-checkpoint.md" || fail "write-checkpoint does not load the knowledge plug-in"
    grep -q 'ai-policy-knowledge.md' "$REPO/ai/procedures/repair-knowledge-files.md" || fail "repair does not load the knowledge plug-in"
    grep -q 'split only by task topic' "$REPO/ai/procedures/repair-knowledge-files.md" || fail "procedure topic split missing"
    if grep -nE 'never split a file|never split it|file count (cannot|can.t|must not) increase' \
        "$REPO/ai/policies/ai-policy-knowledge.md" "$REPO/ai/procedures/repair-knowledge-files.md"; then
        fail "legacy no-split wording remains"
    fi

    echo "PASS: knowledge repair fixture verified; store files=$count"
}

case "${1:-}" in
    --prepare) prepare ;;
    --simulate) [ $# -eq 2 ] || { usage; exit 2; }; simulate "$2" ;;
    --verify) [ $# -eq 2 ] || { usage; exit 2; }; verify "$2" ;;
    --all)
        root="$(prepare)"
        simulate "$root"
        verify "$root"
        echo "fixture_root=$root"
        echo "cleanup: rm -rf $root"
        ;;
    *) usage; exit 2 ;;
esac
