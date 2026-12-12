#!/bin/bash
set -u
export LC_ALL=C

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_PATH="$SCRIPT_DIR/$(basename "$0")"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
POLICY_FILE="$ROOT/ai/policies/ai-policy-common.md"
SPEC_FILE="$ROOT/design-docs/specs/write-checkpoint-artifacts.md"

usage() {
    cat <<'EOF'
Usage:
  tests/test-write-checkpoint-artifacts.sh
  tests/test-write-checkpoint-artifacts.sh --range BEFORE_REV AFTER_REV [DATE] [--expect-checkpoint]
  tests/test-write-checkpoint-artifacts.sh --live [DATE] [--expect-checkpoint]
EOF
}

extract_spec_ids() {
    local spec="$1"
    awk '
        { sub(/\r$/, "") }
        /^## Failure Modes$/ { in_sec = 1; next }
        in_sec && /^## / { exit }
        in_sec {
            s = $0
            while (match(s, /CK-[0-9][0-9]/)) {
                print substr(s, RSTART, RLENGTH)
                s = substr(s, RSTART + RLENGTH)
            }
        }
    ' "$spec" | LC_ALL=C sort -u
}

extract_impl_ids() {
    local script_file="$1"
    awk '
        /^check_transition\(\) \{/ { in_fn = 1; next }
        in_fn && /^\}/ { exit }
        in_fn && /printf '\''FAIL CK-[0-9][0-9]/ {
            s = $0
            while (match(s, /CK-[0-9][0-9]/)) {
                print substr(s, RSTART, RLENGTH)
                s = substr(s, RSTART + RLENGTH)
            }
        }
    ' "$script_file" | LC_ALL=C sort -u
}

check_spec_consistency() {
    local spec="$1"
    local script_file="${2:-$SCRIPT_PATH}"
    if [ ! -f "$spec" ]; then
        printf 'FAIL SPEC: missing spec file %s\n' "$spec"
        return 1
    fi
    if [ ! -f "$script_file" ]; then
        printf 'FAIL SPEC: missing checker script %s\n' "$script_file"
        return 1
    fi
    local spec_ids impl_ids
    spec_ids=$(extract_spec_ids "$spec" | tr '\n' ' ' | sed 's/ *$//')
    impl_ids=$(extract_impl_ids "$script_file" | tr '\n' ' ' | sed 's/ *$//')
    if [ -z "$impl_ids" ] || [ "$spec_ids" != "$impl_ids" ]; then
        printf 'FAIL SPEC: ID mismatch between spec (%s) and checker (%s)\n' "$spec_ids" "$impl_ids"
        return 1
    fi
    return 0
}

normalize_file() {
    local src="$1"
    local dst="$2"
    awk 'NR==1{sub(/^\357\273\277/, "")} {sub(/\r$/, ""); sub(/[ \t]+$/, ""); print}' "$src" > "$dst"
}

check_end_marker() {
    local norm_file="$1"
    local type="$2"
    local label="$3"
    local end_marker="<!-- STATE-FILE-HEADER: $type END -->"
    local cnt
    cnt=$(grep -Fxc "$end_marker" "$norm_file" || true)
    if [ "$cnt" -ne 1 ]; then
        printf 'UNUSABLE: %s missing or duplicate canonical header END marker (%s). Run repair state files, commit that repair on its own, then checkpoint and re-run; or use --range <revision> WORKTREE against a header-bearing revision.\n' "$label" "$end_marker" >&2
        return 2
    fi
    return 0
}

check_transition() {
    local before_root="$1"
    local after_root="$2"
    local date_str="$3"
    local repo_dir="${4:-}"
    local expect_cp="${5:-0}"
    local work_tmp
    work_tmp=$(mktemp -d)

    local sf
    for sf in context.md progress.md next-steps.md; do
        if [ ! -f "$before_root/ai/state/$sf" ] || [ ! -f "$after_root/ai/state/$sf" ]; then
            printf 'UNUSABLE: missing state file ai/state/%s in before or after tree.\n' "$sf" >&2
            rm -rf "$work_tmp"
            return 2
        fi
    done

    normalize_file "$before_root/ai/state/context.md" "$work_tmp/b_context"
    normalize_file "$after_root/ai/state/context.md" "$work_tmp/a_context"
    normalize_file "$before_root/ai/state/progress.md" "$work_tmp/b_progress"
    normalize_file "$after_root/ai/state/progress.md" "$work_tmp/a_progress"
    normalize_file "$before_root/ai/state/next-steps.md" "$work_tmp/b_next"
    normalize_file "$after_root/ai/state/next-steps.md" "$work_tmp/a_next"

    if ! check_end_marker "$work_tmp/b_context" "context.md" "before/ai/state/context.md" ||
       ! check_end_marker "$work_tmp/a_context" "context.md" "after/ai/state/context.md" ||
       ! check_end_marker "$work_tmp/b_progress" "progress.md" "before/ai/state/progress.md" ||
       ! check_end_marker "$work_tmp/a_progress" "progress.md" "after/ai/state/progress.md" ||
       ! check_end_marker "$work_tmp/b_next" "next-steps.md" "before/ai/state/next-steps.md" ||
       ! check_end_marker "$work_tmp/a_next" "next-steps.md" "after/ai/state/next-steps.md"; then
        rm -rf "$work_tmp"
        return 2
    fi

    # Collect all *.md diary filenames across both trees plus date_str.md safely (NUL-delimited, no whitespace split).
    local -a diary_list=()
    local candidate existing found_dup
    while IFS= read -r -d '' candidate; do
        candidate="${candidate##*/}"
        [ -z "$candidate" ] && continue
        found_dup=0
        for existing in "${diary_list[@]+"${diary_list[@]}"}"; do
            if [ "$existing" = "$candidate" ]; then
                found_dup=1
                break
            fi
        done
        if [ "$found_dup" -eq 0 ]; then
            diary_list+=("$candidate")
        fi
    done < <(
        find "$before_root/ai/daily-checkpoints" "$after_root/ai/daily-checkpoints" -maxdepth 1 -type f -name '*.md' -print0 2>/dev/null
        printf '%s.md\0' "$date_str"
    )

    local d b_diary a_diary b_exists a_exists d_changed idx
    local any_diary_changed=0
    idx=0
    for d in "${diary_list[@]}"; do
        idx=$((idx + 1))
        b_diary="$before_root/ai/daily-checkpoints/$d"
        a_diary="$after_root/ai/daily-checkpoints/$d"
        b_exists=0
        a_exists=0
        if [ -f "$b_diary" ]; then
            b_exists=1
            normalize_file "$b_diary" "$work_tmp/bd_$idx"
        else
            : > "$work_tmp/bd_$idx"
        fi
        if [ -f "$a_diary" ]; then
            a_exists=1
            normalize_file "$a_diary" "$work_tmp/ad_$idx"
        else
            : > "$work_tmp/ad_$idx"
        fi

        d_changed=0
        if [ "$b_exists" -ne "$a_exists" ] || ! cmp -s "$work_tmp/bd_$idx" "$work_tmp/ad_$idx"; then
            d_changed=1
            any_diary_changed=1
        fi

        if [ "$d_changed" -eq 1 ] || [ "$d" = "$date_str.md" ]; then
            if [ "$b_exists" -eq 1 ]; then
                if ! check_end_marker "$work_tmp/bd_$idx" "daily-checkpoint" "before/ai/daily-checkpoints/$d"; then
                    rm -rf "$work_tmp"
                    return 2
                fi
            fi
            if [ "$a_exists" -eq 1 ]; then
                if ! check_end_marker "$work_tmp/ad_$idx" "daily-checkpoint" "after/ai/daily-checkpoints/$d"; then
                    rm -rf "$work_tmp"
                    return 2
                fi
            fi
        fi
    done

    # True no-op (all normalized files identical) when checkpoint is not expected.
    if [ "$expect_cp" -eq 0 ] && [ "$any_diary_changed" -eq 0 ] &&
       cmp -s "$work_tmp/b_context" "$work_tmp/a_context" &&
       cmp -s "$work_tmp/b_progress" "$work_tmp/a_progress" &&
       cmp -s "$work_tmp/b_next" "$work_tmp/a_next"; then
        printf 'PASS: no checkpoint transition\n'
        rm -rf "$work_tmp"
        return 0
    fi

    local rc=0
    local any_diary_gained_h2=0
    local date_diary_gained_h2=0
    : > "$work_tmp/appended_diary"

    idx=0
    for d in "${diary_list[@]}"; do
        idx=$((idx + 1))
        b_diary="$before_root/ai/daily-checkpoints/$d"
        a_diary="$after_root/ai/daily-checkpoints/$d"
        b_exists=0
        a_exists=0
        [ -f "$b_diary" ] && b_exists=1
        [ -f "$a_diary" ] && a_exists=1

        d_changed=0
        if [ "$b_exists" -ne "$a_exists" ] || ! cmp -s "$work_tmp/bd_$idx" "$work_tmp/ad_$idx"; then
            d_changed=1
        fi

        if [ "$d_changed" -eq 1 ] || [ "$d" = "$date_str.md" ]; then
            # Extract lines from first non-fenced ## heading onward.
            awk '/^```/{f=!f} !f && /^## /{on=1} on{print}' "$work_tmp/bd_$idx" > "$work_tmp/btail_$idx"
            awk '/^```/{f=!f} !f && /^## /{on=1} on{print}' "$work_tmp/ad_$idx" > "$work_tmp/atail_$idx"

            local b_h2 a_h2 b_len
            b_h2=$(awk '/^```/{f=!f; next} !f && /^## /{c++} END{print c+0}' "$work_tmp/btail_$idx")
            a_h2=$(awk '/^```/{f=!f; next} !f && /^## /{c++} END{print c+0}' "$work_tmp/atail_$idx")
            b_len=$(awk 'END{print NR+0}' "$work_tmp/btail_$idx")

            local prefix_ok=1
            if [ "$b_exists" -eq 1 ] && [ "$a_exists" -eq 0 ]; then
                prefix_ok=0
            elif [ "$b_len" -gt 0 ]; then
                awk -v n="$b_len" 'NR<=n{print}' "$work_tmp/atail_$idx" > "$work_tmp/apref_$idx"
                if ! cmp -s "$work_tmp/btail_$idx" "$work_tmp/apref_$idx"; then
                    prefix_ok=0
                fi
            fi

            if [ "$prefix_ok" -eq 0 ]; then
                printf 'FAIL CK-06 ai/daily-checkpoints/%s: earlier diary content modified or removed\n' "$d"
                rc=1
                awk -v bf="$work_tmp/btail_$idx" '
                    BEGIN {
                        while ((getline l < bf) > 0) { c[l]++ }
                        close(bf)
                    }
                    {
                        if (c[$0] > 0) { c[$0]-- } else { print }
                    }
                ' "$work_tmp/atail_$idx" >> "$work_tmp/appended_diary"
            else
                awk -v n="$b_len" 'NR>n{print}' "$work_tmp/atail_$idx" >> "$work_tmp/appended_diary"
            fi

            if [ "$a_h2" -gt "$b_h2" ]; then
                any_diary_gained_h2=1
                if [ "$d" = "$date_str.md" ]; then
                    date_diary_gained_h2=1
                fi
            fi
        fi
    done

    # Extract item lines after END marker, excluding ATX headings and blanks.
    extract_items() {
        local norm_f="$1"
        local type="$2"
        local out_f="$3"
        local end_m="<!-- STATE-FILE-HEADER: $type END -->"
        awk -v em="$end_m" '
            !after && $0 == em { after = 1; next }
            after && $0 != "" && $0 !~ /^##?#?#?#?#?([ \t]|$)/ { print }
        ' "$norm_f" > "$out_f"
    }

    extract_items "$work_tmp/b_context" "context.md" "$work_tmp/bi_context"
    extract_items "$work_tmp/a_context" "context.md" "$work_tmp/ai_context"
    extract_items "$work_tmp/b_progress" "progress.md" "$work_tmp/bi_progress"
    extract_items "$work_tmp/a_progress" "progress.md" "$work_tmp/ai_progress"
    extract_items "$work_tmp/b_next" "next-steps.md" "$work_tmp/bi_next"
    extract_items "$work_tmp/a_next" "next-steps.md" "$work_tmp/ai_next"

    local state_changed=0
    local st
    for st in context progress next; do
        LC_ALL=C sort "$work_tmp/bi_$st" > "$work_tmp/bis_$st"
        LC_ALL=C sort "$work_tmp/ai_$st" > "$work_tmp/ais_$st"
        if ! cmp -s "$work_tmp/bis_$st" "$work_tmp/ais_$st"; then
            state_changed=1
        fi
    done

    if [ "$state_changed" -eq 1 ] && [ "$any_diary_gained_h2" -eq 0 ]; then
        printf 'FAIL CK-06 ai/daily-checkpoints/%s.md: state files changed without adding a diary heading\n' "$date_str"
        rc=1
    fi
    if [ "$expect_cp" -eq 1 ] && [ "$date_diary_gained_h2" -eq 0 ]; then
        printf 'FAIL CK-06 ai/daily-checkpoints/%s.md: expected a new second-level heading for checkpoint\n' "$date_str"
        rc=1
    fi

    # CK-08 and CK-09: diary shape in the appended content.
    local ck89
    ck89=$(awk '
        function clen(s,   t, cont) { t = s; cont = gsub(/[\200-\277]/, "", t); return length(s) - cont }
        BEGIN { exempt = 0; fence = 0; fmark = "" }
        /^ ? ? ?(```|~~~)/ {
            m = ($0 ~ /^ ? ? ?```/) ? "b" : "t"
            if (!fence) { fence = 1; fmark = m } else if (m == fmark) fence = 0
        }
        !fence && /^##+[ \t]/ {
            title = $0
            sub(/^##+[ \t]+/, "", title)
            exempt = (title ~ /^(Archived progress entries|Condensed originals)/)
            if (title ~ /^(Current position|Next steps|Transaction log)/) print "CK-09|" title
            next
        }
        /^[ \t]*$/ { next }
        {
            line = $0
            sub(/^[ \t]*([-*][ \t]+)?/, "", line)
            if (index(line, "Checkpoint checker accepted: ") == 1) next
            n = clen($0)
            if (!exempt && n > 300) print "CK-08|" n
        }
    ' "$work_tmp/appended_diary")
    while IFS='|' read -r ck89_id ck89_val; do
        [ -n "$ck89_id" ] || continue
        if [ "$ck89_id" = "CK-08" ]; then
            printf 'FAIL CK-08 ai/daily-checkpoints/%s.md: appended line exceeds 300 characters (%s chars)\n' "$date_str" "$ck89_val"
        else
            printf 'FAIL CK-09 ai/daily-checkpoints/%s.md: appended section has a report heading (%s)\n' "$date_str" "$ck89_val"
        fi
        rc=1
    done <<< "$ck89"

    # Extract CK-05 and CK-07 waivers from appended diary lines.
    : > "$work_tmp/waivers_ck05"
    : > "$work_tmp/waivers_ck07"
    awk -v w5="$work_tmp/waivers_ck05" -v w7="$work_tmp/waivers_ck07" '
        {
            line = $0
            sub(/^[ \t]*([-*][ \t]+)?/, "", line)
            if (index(line, "Checkpoint checker accepted: CK-05 ") == 1) {
                rest = substr(line, length("Checkpoint checker accepted: CK-05 ") + 1)
                sep = index(rest, " | ")
                if (sep > 0) {
                    sf = substr(rest, 1, sep - 1)
                    item = substr(rest, sep + 3)
                    if (sf == "context.md" || sf == "progress.md" || sf == "next-steps.md") {
                        print sf "|" item > w5
                    }
                }
            } else if (index(line, "Checkpoint checker accepted: CK-07 ") == 1) {
                rest = substr(line, length("Checkpoint checker accepted: CK-07 ") + 1)
                sep1 = index(rest, " | ")
                if (sep1 > 0) {
                    sf = substr(rest, 1, sep1 - 1)
                    rest2 = substr(rest, sep1 + 3)
                    sep2 = index(rest2, " | ")
                    if (sep2 > 0) {
                        tok = substr(rest2, 1, sep2 - 1)
                        item = substr(rest2, sep2 + 3)
                        if ((sf == "context.md" || sf == "progress.md" || sf == "next-steps.md") && tok ~ /^[0-9a-fA-F]+$/ && length(tok) >= 7 && length(tok) <= 40) {
                            print sf "|" tok "|" item > w7
                        }
                    }
                }
            }
        }
    ' "$work_tmp/appended_diary"

    # CK-01: removed progress.md item lines must appear as multiset in appended diary content
    # (verbatim or with a single leading Markdown bullet "- " or "* ").
    awk -v af="$work_tmp/ai_progress" '
        BEGIN {
            while ((getline l < af) > 0) { a[l]++ }
            close(af)
        }
        {
            if (a[$0] > 0) { a[$0]-- } else { print }
        }
    ' "$work_tmp/bi_progress" > "$work_tmp/removed_progress"

    local ck01_fail
    ck01_fail=$(awk -v apf="$work_tmp/appended_diary" '
        function try_match(u,   v) {
            for (v = 1; v <= n_app; v++) {
                if (!seen[v] && (("x" app_raw[v]) == ("x" req[u]) || ("x" app_strip[v]) == ("x" req[u]))) {
                    seen[v] = 1
                    if (!match_v[v] || try_match(match_v[v])) {
                        match_v[v] = u
                        return 1
                    }
                }
            }
            return 0
        }
        BEGIN {
            n_app = 0
            while ((getline l < apf) > 0) {
                n_app++
                app_raw[n_app] = l
                s = l
                sub(/^[ \t]*[-*][ \t]+/, "", s)
                app_strip[n_app] = s
            }
            close(apf)
            n_req = 0
        }
        {
            n_req++
            req[n_req] = $0
        }
        END {
            for (u = 1; u <= n_req; u++) {
                delete seen
                if (!try_match(u)) {
                    print req[u]
                }
            }
        }
    ' "$work_tmp/removed_progress")
    if [ -n "$ck01_fail" ]; then
        printf 'FAIL CK-01 ai/state/progress.md: removed entry missing from appended diary\n'
        rc=1
    fi

    # CK-02: progress.md entry dates never decrease from top to bottom.
    local ck02_fail
    ck02_fail=$(awk '
        /^\[[0-9]{4}-[0-9]{2}-[0-9]{2}\]/ {
            d = substr($0, 2, 10)
            if (prev != "" && d < prev) {
                print FNR ":" d "<" prev
                exit
            }
            prev = d
        }
    ' "$work_tmp/ai_progress")
    if [ -n "$ck02_fail" ]; then
        printf 'FAIL CK-02 ai/state/progress.md: entry dates out of chronological order (%s)\n' "$ck02_fail"
        rc=1
    fi

    # CK-03: no progress.md entry dated more than 14 days before date_str.
    local ck03_fail
    ck03_fail=$(awk -v ref="$date_str" '
        function days_from_civil(y, m, d,   era, yoe, doy, doe) {
            y -= (m <= 2)
            era = int(y / 400)
            yoe = y - era * 400
            doy = int((153 * (m + (m > 2 ? -3 : 9)) + 2) / 5) + d - 1
            doe = yoe * 365 + int(yoe / 4) - int(yoe / 100) + doy
            return era * 146097 + doe - 719468
        }
        BEGIN {
            ry = substr(ref, 1, 4) + 0
            rm = substr(ref, 6, 2) + 0
            rd = substr(ref, 9, 2) + 0
            ref_days = days_from_civil(ry, rm, rd)
        }
        /^\[[0-9]{4}-[0-9]{2}-[0-9]{2}\]/ {
            ey = substr($0, 2, 4) + 0
            em = substr($0, 7, 2) + 0
            ed = substr($0, 10, 2) + 0
            edays = days_from_civil(ey, em, ed)
            if (ref_days - edays > 14) {
                print substr($0, 2, 10)
                exit
            }
        }
    ' "$work_tmp/ai_progress")
    if [ -n "$ck03_fail" ]; then
        printf 'FAIL CK-03 ai/state/progress.md: entry older than 14 days (%s vs %s)\n' "$ck03_fail" "$date_str"
        rc=1
    fi

    # CK-04: no ticked or struck-through item in after next-steps.md.
    local ck04_fail
    ck04_fail=$(awk '
        {
            t = $0
            sub(/^[ \t]*([-*][ \t]+)?/, "", t)
            if (t ~ /^\[[xX]\]([ \t]|$)/) {
                print FNR ":ticked"
                exit
            }
            if (t ~ /^~~.*~~$/ && length(t) > 4) {
                mid = substr(t, 3, length(t) - 4)
                if (index(mid, "~~") == 0) {
                    print FNR ":struck"
                    exit
                }
            }
        }
    ' "$work_tmp/ai_next")
    if [ -n "$ck04_fail" ]; then
        printf 'FAIL CK-04 ai/state/next-steps.md: completed or struck-through item present (%s)\n' "$ck04_fail"
        rc=1
    fi

    # CK-05 & CK-07 on new item lines in all three state files.
    local sf_pair name_f b_items a_items
    for sf_pair in "context.md:context" "progress.md:progress" "next-steps.md:next"; do
        name_f="${sf_pair%%:*}"
        b_items="$work_tmp/bi_${sf_pair##*:}"
        a_items="$work_tmp/ai_${sf_pair##*:}"

        # Lines in a_items not byte-equal to any line in b_items.
        awk -v bf="$b_items" '
            BEGIN {
                while ((getline l < bf) > 0) { seen[l] = 1 }
                close(bf)
            }
            !seen[$0] { print }
        ' "$a_items" > "$work_tmp/new_${sf_pair##*:}"

        # CK-05: char length > 300 unless waived.
        local ck05_fail
        ck05_fail=$(awk -v sf="$name_f" -v wf="$work_tmp/waivers_ck05" '
            BEGIN {
                while ((getline wline < wf) > 0) {
                    waived[wline] = 1
                }
                close(wf)
            }
            {
                t = $0
                cont = gsub(/[\200-\277]/, "", t)
                clen = length($0) - cont
                if (clen > 300) {
                    key = sf "|" $0
                    if (!(key in waived)) {
                        print clen
                        exit
                    }
                }
            }
        ' "$work_tmp/new_${sf_pair##*:}")
        if [ -n "$ck05_fail" ]; then
            printf 'FAIL CK-05 ai/state/%s: new item line exceeds 300 characters (%s chars)\n' "$name_f" "$ck05_fail"
            rc=1
        fi

        # CK-07: backticked 7-40 hex token resolving to commit in repo_dir unless waived.
        if [ -n "$repo_dir" ] && git -C "$repo_dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
            local tok_candidates
            tok_candidates=$(awk -v sf="$name_f" -v wf="$work_tmp/waivers_ck07" '
                BEGIN {
                    while ((getline wline < wf) > 0) {
                        waived[wline] = 1
                    }
                    close(wf)
                }
                {
                    orig = $0
                    s = $0
                    while (match(s, /`[0-9a-fA-F]+`/)) {
                        tok = substr(s, RSTART + 1, RLENGTH - 2)
                        if (length(tok) >= 7 && length(tok) <= 40) {
                            key = sf "|" tok "|" orig
                            if (!(key in waived)) {
                                print tok
                            }
                        }
                        s = substr(s, RSTART + RLENGTH)
                    }
                }
            ' "$work_tmp/new_${sf_pair##*:}" | LC_ALL=C sort -u)

            local tok lc_tok
            for tok in $tok_candidates; do
                lc_tok=$(printf '%s' "$tok" | tr 'A-F' 'a-f')
                if git -C "$repo_dir" rev-parse --disambiguate="$lc_tok" 2>/dev/null | git -C "$repo_dir" cat-file --batch-check='%(objecttype)' 2>/dev/null | grep -qx 'commit'; then
                    printf 'FAIL CK-07 ai/state/%s: backticked commit hash present (%s)\n' "$name_f" "$tok"
                    rc=1
                fi
            done
        fi
    done

    if [ "$rc" -eq 0 ]; then
        if [ "$state_changed" -eq 0 ] && [ "$any_diary_changed" -eq 0 ] && [ "$expect_cp" -eq 0 ]; then
            printf 'PASS: no checkpoint transition\n'
        else
            printf 'PASS: checkpoint artifacts verified\n'
        fi
    fi

    rm -rf "$work_tmp"
    return "$rc"
}

run_git_mode() {
    local before_rev="$1"
    local after_rev="$2"
    local date_arg="$3"
    local expect_cp="$4"
    local repo_dir="$5"

    if ! git -C "$repo_dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        printf 'UNUSABLE: %s is not a git repository.\n' "$repo_dir" >&2
        return 2
    fi
    if ! git -C "$repo_dir" rev-parse --verify "${before_rev}^{tree}" >/dev/null 2>&1; then
        printf 'UNUSABLE: invalid before revision %s.\n' "$before_rev" >&2
        return 2
    fi
    if [ "$after_rev" != "WORKTREE" ] && ! git -C "$repo_dir" rev-parse --verify "${after_rev}^{tree}" >/dev/null 2>&1; then
        printf 'UNUSABLE: invalid after revision %s.\n' "$after_rev" >&2
        return 2
    fi

    local date_str="$date_arg"
    if [ -z "$date_str" ]; then
        if [ "$after_rev" = "WORKTREE" ]; then
            date_str=$(find "$repo_dir/ai/daily-checkpoints" -maxdepth 1 -type f -name '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9].md' 2>/dev/null | sed 's|.*/||; s|\.md$||' | LC_ALL=C sort | tail -n 1)
        else
            date_str=$(git -C "$repo_dir" ls-tree --name-only "$after_rev" ai/daily-checkpoints/ 2>/dev/null | sed 's|.*/||' | grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}\.md$' | sed 's|\.md$||' | LC_ALL=C sort | tail -n 1)
        fi
        if [ -z "$date_str" ]; then
            date_str=$(date '+%Y-%m-%d')
        fi
    fi

    local tmp_trees b_root a_root
    tmp_trees=$(mktemp -d)
    trap 'rm -rf "$tmp_trees"' RETURN
    b_root="$tmp_trees/before"
    a_root="$tmp_trees/after"
    mkdir -p "$b_root/ai/state" "$b_root/ai/daily-checkpoints" "$a_root/ai/state" "$a_root/ai/daily-checkpoints"

    local sf
    for sf in context.md progress.md next-steps.md; do
        git -C "$repo_dir" show "${before_rev}:ai/state/$sf" > "$b_root/ai/state/$sf" 2>/dev/null || rm -f "$b_root/ai/state/$sf"
        if [ "$after_rev" = "WORKTREE" ]; then
            [ -f "$repo_dir/ai/state/$sf" ] && cp "$repo_dir/ai/state/$sf" "$a_root/ai/state/$sf"
        else
            git -C "$repo_dir" show "${after_rev}:ai/state/$sf" > "$a_root/ai/state/$sf" 2>/dev/null || rm -f "$a_root/ai/state/$sf"
        fi
    done

    local -a diary_paths=()
    local dp_item existing_dp dup_dp
    if [ "$after_rev" = "WORKTREE" ]; then
        while IFS= read -r -d '' dp_item; do
            case "$dp_item" in
                ai/daily-checkpoints/*.md)
                    [ "${dp_item#ai/daily-checkpoints/}" = "${dp_item##*/}" ] || continue
                    dup_dp=0
                    for existing_dp in "${diary_paths[@]+"${diary_paths[@]}"}"; do
                        [ "$existing_dp" = "$dp_item" ] && { dup_dp=1; break; }
                    done
                    [ "$dup_dp" -eq 0 ] && diary_paths+=("$dp_item")
                    ;;
            esac
        done < <(
            git -C "$repo_dir" -c core.quotePath=false diff -z --no-renames --name-only "$before_rev" -- ai/daily-checkpoints/ 2>/dev/null || true
            git -C "$repo_dir" -c core.quotePath=false ls-files -z --others --exclude-standard -- ai/daily-checkpoints/ 2>/dev/null || true
            printf 'ai/daily-checkpoints/%s.md\0' "$date_str"
        )
    else
        while IFS= read -r -d '' dp_item; do
            case "$dp_item" in
                ai/daily-checkpoints/*.md)
                    [ "${dp_item#ai/daily-checkpoints/}" = "${dp_item##*/}" ] || continue
                    dup_dp=0
                    for existing_dp in "${diary_paths[@]+"${diary_paths[@]}"}"; do
                        [ "$existing_dp" = "$dp_item" ] && { dup_dp=1; break; }
                    done
                    [ "$dup_dp" -eq 0 ] && diary_paths+=("$dp_item")
                    ;;
            esac
        done < <(
            git -C "$repo_dir" -c core.quotePath=false diff -z --no-renames --name-only "$before_rev" "$after_rev" -- ai/daily-checkpoints/ 2>/dev/null || true
            printf 'ai/daily-checkpoints/%s.md\0' "$date_str"
        )
    fi

    local dp base
    for dp in "${diary_paths[@]}"; do
        base="${dp##*/}"
        git -C "$repo_dir" show "${before_rev}:$dp" > "$b_root/ai/daily-checkpoints/$base" 2>/dev/null || rm -f "$b_root/ai/daily-checkpoints/$base"
        if [ "$after_rev" = "WORKTREE" ]; then
            [ -f "$repo_dir/$dp" ] && cp "$repo_dir/$dp" "$a_root/ai/daily-checkpoints/$base"
        else
            git -C "$repo_dir" show "${after_rev}:$dp" > "$a_root/ai/daily-checkpoints/$base" 2>/dev/null || rm -f "$a_root/ai/daily-checkpoints/$base"
        fi
    done

    local check_rc=0
    check_transition "$b_root" "$a_root" "$date_str" "$repo_dir" "$expect_cp" || check_rc=$?
    rm -rf "$tmp_trees"
    return "$check_rc"
}

if [ $# -gt 0 ]; then
    mode="$1"
    shift
    case "$mode" in
        --range)
            if [ $# -lt 2 ]; then
                usage >&2
                exit 2
            fi
            b_rev="$1"
            a_rev="$2"
            shift 2
            d_arg=""
            exp_cp=0
            while [ $# -gt 0 ]; do
                case "$1" in
                    --expect-checkpoint) exp_cp=1 ;;
                    *)
                        if [ -z "$d_arg" ]; then
                            d_arg="$1"
                        else
                            usage >&2
                            exit 2
                        fi
                        ;;
                esac
                shift
            done
            run_git_mode "$b_rev" "$a_rev" "$d_arg" "$exp_cp" "$(pwd)"
            exit $?
            ;;
        --live)
            d_arg=""
            exp_cp=0
            while [ $# -gt 0 ]; do
                case "$1" in
                    --expect-checkpoint) exp_cp=1 ;;
                    *)
                        if [ -z "$d_arg" ]; then
                            d_arg="$1"
                        else
                            usage >&2
                            exit 2
                        fi
                        ;;
                esac
                shift
            done
            run_git_mode "HEAD" "WORKTREE" "$d_arg" "$exp_cp" "$(pwd)"
            exit $?
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            usage >&2
            exit 2
            ;;
    esac
fi

# Self-test harness (AC1..AC4)
TMP_FIX=$(mktemp -d)
trap 'rm -rf "$TMP_FIX"' EXIT

extract_header() {
    local type="$1"
    local src_policy="${2:-$POLICY_FILE}"
    local start="<!-- STATE-FILE-HEADER: $type START -->"
    local end="<!-- STATE-FILE-HEADER: $type END -->"
    awk -v s="$start" -v e="$end" '{sub(/\r$/, "")} $0==s{f=1} f{print} $0==e && f{exit}' "$src_policy"
}

HDR_CTX="$TMP_FIX/hdr_ctx"
HDR_PRG="$TMP_FIX/hdr_prg"
HDR_NXT="$TMP_FIX/hdr_nxt"
HDR_DAY="$TMP_FIX/hdr_day"
extract_header "context.md" > "$HDR_CTX"
extract_header "progress.md" > "$HDR_PRG"
extract_header "next-steps.md" > "$HDR_NXT"
extract_header "daily-checkpoint" > "$HDR_DAY"

# Build a throwaway git repo with one real commit for CK-07 and AC4.
GIT_REPO="$TMP_FIX/repo"
mkdir -p "$GIT_REPO/ai/state" "$GIT_REPO/ai/daily-checkpoints"
git -C "$GIT_REPO" init -q
git -C "$GIT_REPO" config user.name "Test User"
git -C "$GIT_REPO" config user.email "test@example.com"
printf 'seed\n' > "$GIT_REPO/seed.txt"
git -C "$GIT_REPO" add seed.txt
git -C "$GIT_REPO" commit -q -m "seed commit"
REAL_HASH=$(git -C "$GIT_REPO" rev-parse --short=7 HEAD)
git -C "$GIT_REPO" commit -q --allow-empty -m "second commit"
REAL_HASH_2=$(git -C "$GIT_REPO" rev-parse --short=7 HEAD)

LONG_310=$(printf 'x%.0s' $(seq 1 310))
ASCII_301=$(printf 'a%.0s' $(seq 1 301))
MB_CHAR=$(printf '\xc3\xa9')
MB_300=$(printf "${MB_CHAR}%.0s" $(seq 1 300))
MB_301=$(printf "${MB_CHAR}%.0s" $(seq 1 301))
SHARED_PREFIX="[2026-12-10] Shared prefix item "
SHARED_A="${SHARED_PREFIX}$(printf 'a%.0s' $(seq 1 280))"
SHARED_B="${SHARED_PREFIX}$(printf 'b%.0s' $(seq 1 280))"

write_base_tree() {
    local root="$1"
    mkdir -p "$root/ai/state" "$root/ai/daily-checkpoints"
    { cat "$HDR_CTX"; printf '\n# Project Context\n\n## Active Working Context\n\n- **Retained long**: %s\n- **Retained hash**: old item with `%s` retained.\n' "$LONG_310" "$REAL_HASH"; } > "$root/ai/state/context.md"
    { cat "$HDR_PRG"; printf '\n[2026-11-25] Old archived entry.\n[2026-12-08] Recent surviving entry.\n[2026-12-09] Second surviving entry.\n'; } > "$root/ai/state/progress.md"
    { cat "$HDR_NXT"; printf '\n## Pending\n\n- Open task one.\n- Open task two.\n'; } > "$root/ai/state/next-steps.md"
    { cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-10\n\n## Morning work\n\n- Earlier diary entry.\n'; } > "$root/ai/daily-checkpoints/2026-12-10.md"
}

write_good_after_tree() {
    local root="$1"
    mkdir -p "$root/ai/state" "$root/ai/daily-checkpoints"
    { cat "$HDR_CTX"; printf '\n# Project Context\n\n## Active Working Context\n\n- **Retained long**: %s\n- **Retained hash**: old item with `%s` retained.\n- **Condensed**: short one-liner.\n' "$LONG_310" "$REAL_HASH"; } > "$root/ai/state/context.md"
    { cat "$HDR_PRG"; printf '\n[2026-12-08] Recent surviving entry.\n[2026-12-09] Second surviving entry.\n[2026-12-10] Added checkpoint work.\n'; } > "$root/ai/state/progress.md"
    { cat "$HDR_NXT"; printf '\n## Pending\n\n- Open task two.\n- New open task.\n'; } > "$root/ai/state/next-steps.md"
    { cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-10\n\n## Morning work\n\n- Earlier diary entry.\n\n## Afternoon checkpoint\n\n- Recorded checkpoint work.\n\n### Archived progress entries (>14 days)\n\n[2026-11-25] Old archived entry.\n'; } > "$root/ai/daily-checkpoints/2026-12-10.md"
}

pass_cnt=0
fail_cnt=0

pass() { printf 'PASS %s\n' "$1"; pass_cnt=$((pass_cnt + 1)); }
fail() { printf 'FAIL %s\n' "$1"; fail_cnt=$((fail_cnt + 1)); }

run_pass_case() {
    local label="$1"
    local b_dir="$2"
    local a_dir="$3"
    local d_val="$4"
    local exp="${5:-0}"
    local out rc=0
    out=$(check_transition "$b_dir" "$a_dir" "$d_val" "$GIT_REPO" "$exp" 2>&1) || rc=$?
    if [ "$rc" -eq 0 ]; then
        pass "AC1 $label"
    else
        fail "AC1 $label (expected 0, got $rc): $out"
    fi
}

run_mutant_case() {
    local id="$1"
    local label="$2"
    local b_dir="$3"
    local a_dir="$4"
    local d_val="$5"
    local exp="${6:-0}"
    local out rc=0
    out=$(check_transition "$b_dir" "$a_dir" "$d_val" "$GIT_REPO" "$exp" 2>&1) || rc=$?
    if [ "$rc" -eq 1 ] && printf '%s\n' "$out" | grep -qF "FAIL $id "; then
        pass "AC2 $id $label"
    else
        fail "AC2 $id $label (expected exit 1 + FAIL $id, got rc=$rc): $out"
    fi
}

# Build base and good trees once
BASE_G="$TMP_FIX/base_good"
AFTER_G="$TMP_FIX/after_good"
write_base_tree "$BASE_G"
write_good_after_tree "$AFTER_G"

# --- AC1: 15 control trees ---
# 1. Good after tree
run_pass_case "01 good after tree" "$BASE_G" "$AFTER_G" "2026-12-10" 1

# 2. No-op transition without --expect-checkpoint
C02="$TMP_FIX/c02"
write_base_tree "$C02"
out_noop=""
rc_noop=0
out_noop=$(check_transition "$BASE_G" "$C02" "2026-12-10" "$GIT_REPO" 0 2>&1) || rc_noop=$?
if [ "$rc_noop" -eq 0 ] && printf '%s\n' "$out_noop" | grep -qF "no checkpoint transition"; then
    pass "AC1 02 no-op without expect"
else
    fail "AC1 02 no-op without expect (rc=$rc_noop): $out_noop"
fi

# 3. Reorder-only repair without --expect-checkpoint
C03_B="$TMP_FIX/c03_b"
C03_A="$TMP_FIX/c03_a"
write_base_tree "$C03_B"
{ cat "$HDR_PRG"; printf '\n[2026-12-09] Entry alpha.\n[2026-12-09] Entry beta.\n'; } > "$C03_B/ai/state/progress.md"
write_base_tree "$C03_A"
{ cat "$HDR_PRG"; printf '\n[2026-12-09] Entry beta.\n[2026-12-09] Entry alpha.\n'; } > "$C03_A/ai/state/progress.md"
run_pass_case "03 reorder-only repair without expect" "$C03_B" "$C03_A" "2026-12-10" 0

# 4. Good tree with CRLF line endings and trailing whitespace
C04="$TMP_FIX/c04"
cp -a "$AFTER_G" "$C04"
for f in "$C04/ai/state/"*.md "$C04/ai/daily-checkpoints/"*.md; do
    awk '{printf "%s   \r\n", $0}' "$f" > "$f.crlf" && mv "$f.crlf" "$f"
done
run_pass_case "04 CRLF and trailing whitespace" "$BASE_G" "$C04" "2026-12-10" 1

# 5. Open item containing literal [x] and ~~ text
C05="$TMP_FIX/c05"
cp -a "$AFTER_G" "$C05"
printf '%s\n' '- Handle literal [x] and ~~tokens~~ inside open tasks.' >> "$C05/ai/state/next-steps.md"
run_pass_case "05 open item with literal [x] and ~~" "$BASE_G" "$C05" "2026-12-10" 1

# 6. Retained over-300 line equal to before line (already in AFTER_G, verify explicitly)
run_pass_case "06 retained over-300 line equal to before" "$BASE_G" "$AFTER_G" "2026-12-10" 1

# 7. Header-only change (comment/blank normalization above END? Or whitespace in header, wait: header is untouched in state files unless normalized; e.g. CRLF header on after)
C07="$TMP_FIX/c07"
cp -a "$BASE_G" "$C07"
awk 'NR==1{printf "\357\273\277%s\r\n", $0; next} {printf "%s\r\n", $0}' "$C07/ai/state/context.md" > "$C07/ai/state/context.md.tmp"
mv "$C07/ai/state/context.md.tmp" "$C07/ai/state/context.md"
run_pass_case "07 header-only normalization change" "$BASE_G" "$C07" "2026-12-10" 0

# 8. Header and title edit above first second-level diary heading
C08_B="$TMP_FIX/c08_b"
C08_A="$TMP_FIX/c08_a"
cp -a "$BASE_G" "$C08_B"
cp -a "$AFTER_G" "$C08_A"
sed -i 's/# Daily Checkpoint 2026-12-10/# Daily Checkpoint 2026-12-09/' "$C08_B/ai/daily-checkpoints/2026-12-10.md"
run_pass_case "08 header/title edit above first H2" "$C08_B" "$C08_A" "2026-12-10" 1

# 9. Retained old line holding backticked real commit hash (already in AFTER_G)
run_pass_case "09 retained old line with real hash" "$BASE_G" "$AFTER_G" "2026-12-10" 1

# 10. Backticked hex token naming no commit (abc1234) next to backticked v7.21.2
C10="$TMP_FIX/c10"
cp -a "$AFTER_G" "$C10"
printf '%s\n' '[2026-12-10] Shipped `v7.21.2` with vector `abc1234`.' >> "$C10/ai/state/progress.md"
run_pass_case "10 non-commit hex token and version" "$BASE_G" "$C10" "2026-12-10" 1

# 11. Line of exactly 300 multibyte characters
C11="$TMP_FIX/c11"
cp -a "$AFTER_G" "$C11"
printf '%s\n' "$MB_300" >> "$C11/ai/state/context.md"
run_pass_case "11 exactly 300 multibyte chars" "$BASE_G" "$C11" "2026-12-10" 1

# 12. Transition changing two diary files with a new heading in each under --expect-checkpoint
C12_B="$TMP_FIX/c12_b"
C12_A="$TMP_FIX/c12_a"
cp -a "$BASE_G" "$C12_B"
cp -a "$AFTER_G" "$C12_A"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-09\n\n## Late work\n\n- Old entry.\n'; } > "$C12_B/ai/daily-checkpoints/2026-12-09.md"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-09\n\n## Late work\n\n- Old entry.\n\n## Midnight wrap\n\n- Added wrap.\n'; } > "$C12_A/ai/daily-checkpoints/2026-12-09.md"
run_pass_case "12 two changed diaries with headings" "$C12_B" "$C12_A" "2026-12-10" 1

# 13. First checkpoint of a day where before diary does not exist under --expect-checkpoint
C13_B="$TMP_FIX/c13_b"
cp -a "$BASE_G" "$C13_B"
rm -f "$C13_B/ai/daily-checkpoints/2026-12-10.md"
run_pass_case "13 first checkpoint of day (absent before diary)" "$C13_B" "$AFTER_G" "2026-12-10" 1

# 14. New 301-character line with a waiver line in appended diary
C14="$TMP_FIX/c14"
cp -a "$AFTER_G" "$C14"
printf '%s\n' "$ASCII_301" >> "$C14/ai/state/context.md"
printf '%s\n' "- Checkpoint checker accepted: CK-05 context.md | $ASCII_301" >> "$C14/ai/daily-checkpoints/2026-12-10.md"
run_pass_case "14 new 301-char line with waiver" "$BASE_G" "$C14" "2026-12-10" 1

# 15. New backticked real commit hash with a waiver line
C15="$TMP_FIX/c15"
cp -a "$AFTER_G" "$C15"
HASH_LINE="[2026-12-10] Referenced \`$REAL_HASH\` test vector."
printf '%s\n' "$HASH_LINE" >> "$C15/ai/state/progress.md"
printf '%s\n' "- Checkpoint checker accepted: CK-07 progress.md | $REAL_HASH | $HASH_LINE" >> "$C15/ai/daily-checkpoints/2026-12-10.md"
run_pass_case "15 new real hash with waiver" "$BASE_G" "$C15" "2026-12-10" 1

# 16. Removed progress entry archived as a Markdown bullet ("- <entry>") passes CK-01
C16="$TMP_FIX/c16"
cp -a "$AFTER_G" "$C16"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-10\n\n## Morning work\n\n- Earlier diary entry.\n\n## Afternoon checkpoint\n\n- Recorded checkpoint work.\n\n### Archived progress entries (>14 days)\n\n- [2026-11-25] Old archived entry.\n'; } > "$C16/ai/daily-checkpoints/2026-12-10.md"
run_pass_case "16 bulleted archived progress entry" "$BASE_G" "$C16" "2026-12-10" 1

# 17. Overlapping bulleted/unbulleted archive matching uses global bipartite matching (both archive orders)
C17_B="$TMP_FIX/c17_b"
C17_A="$TMP_FIX/c17_a"
cp -a "$BASE_G" "$C17_B"
cp -a "$AFTER_G" "$C17_A"
{ cat "$HDR_PRG"; printf '\n- [2026-11-25] Overlap entry.\n[2026-11-25] Overlap entry.\n[2026-12-08] Recent surviving entry.\n[2026-12-09] Second surviving entry.\n'; } > "$C17_B/ai/state/progress.md"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-10\n\n## Morning work\n\n- Earlier diary entry.\n\n## Afternoon checkpoint\n\n- Recorded checkpoint work.\n\n### Archived progress entries (>14 days)\n\n- - [2026-11-25] Overlap entry.\n- [2026-11-25] Overlap entry.\n'; } > "$C17_A/ai/daily-checkpoints/2026-12-10.md"
run_pass_case "17 overlapping bulleted archive matching" "$C17_B" "$C17_A" "2026-12-10" 1

C18_A="$TMP_FIX/c18_a"
cp -a "$AFTER_G" "$C18_A"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-10\n\n## Morning work\n\n- Earlier diary entry.\n\n## Afternoon checkpoint\n\n- Recorded checkpoint work.\n\n### Archived progress entries (>14 days)\n\n- [2026-11-25] Overlap entry.\n- - [2026-11-25] Overlap entry.\n'; } > "$C18_A/ai/daily-checkpoints/2026-12-10.md"
run_pass_case "18 overlapping bulleted archive matching (reversed order defeats first-fit greedy)" "$C17_B" "$C18_A" "2026-12-10" 1

# 19. Long lines under the exempt archive and condensed-original headings, and a long waiver line, pass CK-08.
C19="$TMP_FIX/c19"
cp -a "$AFTER_G" "$C19"
{
    printf '\n## Archived progress entries (>14 days)\n\n[2026-11-20] %s\n' "$LONG_310"
    printf '\n## Condensed originals\n\n- %s\n' "$LONG_310"
    printf '\n## Short follow-up checkpoint\n\n- Short bullet.\n- Checkpoint checker accepted: CK-05 context.md | %s\n' "$LONG_310"
} >> "$C19/ai/daily-checkpoints/2026-12-10.md"
run_pass_case "19 long exempt sections and waiver line" "$BASE_G" "$C19" "2026-12-10" 1

# 20. A fenced example holding report and archive headings is not a heading.
C20="$TMP_FIX/c20"
cp -a "$AFTER_G" "$C20"
{
    printf '\n## Fenced example checkpoint\n\n- Short bullet.\n\n```\n## Next steps\n~~~\n## Archived progress entries\n```\n\n- %s\n' "$ASCII_301"
} >> "$C20/ai/daily-checkpoints/2026-12-10.md"
out_c20=$(check_transition "$BASE_G" "$C20" "2026-12-10" "$GIT_REPO" 1 2>&1) || true
if printf '%s\n' "$out_c20" | grep -qF "FAIL CK-09" ; then
    fail "AC1 20 fenced headings must not trigger CK-09: $out_c20"
elif printf '%s\n' "$out_c20" | grep -qF "FAIL CK-08"; then
    pass "AC1 20 fenced archive heading does not exempt a later long line"
else
    fail "AC1 20 expected CK-08 for the long line after the fence: $out_c20"
fi

# --- AC2: 22 mutant trees ---
# CK-01 (3)
M01="$TMP_FIX/m01"
cp -a "$AFTER_G" "$M01"
grep -vF '[2026-12-08] Recent surviving entry.' "$M01/ai/state/progress.md" > "$M01/ai/state/progress.md.tmp" && mv "$M01/ai/state/progress.md.tmp" "$M01/ai/state/progress.md"
run_mutant_case "CK-01" "01 dropped entry" "$BASE_G" "$M01" "2026-12-10" 1

M02="$TMP_FIX/m02"
cp -a "$AFTER_G" "$M02"
sed -i 's/\[2026-12-08\] Recent surviving entry\./[2026-12-08] Rewritten surviving entry./' "$M02/ai/state/progress.md"
run_mutant_case "CK-01" "02 rewritten entry" "$BASE_G" "$M02" "2026-12-10" 1

M03_B="$TMP_FIX/m03_b"
M03_A="$TMP_FIX/m03_a"
cp -a "$BASE_G" "$M03_B"
cp -a "$AFTER_G" "$M03_A"
printf '%s\n' '[2026-12-08] Already in old diary.' >> "$M03_B/ai/state/progress.md"
printf '%s\n' '[2026-12-08] Already in old diary.' >> "$M03_B/ai/daily-checkpoints/2026-12-10.md"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-10\n\n## Morning work\n\n- Earlier diary entry.\n[2026-12-08] Already in old diary.\n\n## Afternoon checkpoint\n\n- Recorded checkpoint work.\n\n### Archived progress entries (>14 days)\n\n[2026-11-25] Old archived entry.\n'; } > "$M03_A/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-01" "03 entry exists only in old diary" "$M03_B" "$M03_A" "2026-12-10" 1

# CK-02 (2)
M04="$TMP_FIX/m04"
cp -a "$AFTER_G" "$M04"
{ cat "$HDR_PRG"; printf '\n[2026-12-10] New entry placed above.\n[2026-12-08] Recent surviving entry.\n[2026-12-09] Second surviving entry.\n'; } > "$M04/ai/state/progress.md"
run_mutant_case "CK-02" "04 new entry placed above older" "$BASE_G" "$M04" "2026-12-10" 1

M05="$TMP_FIX/m05"
cp -a "$AFTER_G" "$M05"
printf '%s\n' '[2026-12-07] Tail entry dated earlier.' >> "$M05/ai/state/progress.md"
run_mutant_case "CK-02" "05 tail entry earlier than predecessor" "$BASE_G" "$M05" "2026-12-10" 1

# CK-03 (1)
M06="$TMP_FIX/m06"
cp -a "$AFTER_G" "$M06"
{ cat "$HDR_PRG"; printf '\n[2026-11-25] Fifteen-day-old entry kept.\n[2026-12-08] Recent surviving entry.\n[2026-12-09] Second surviving entry.\n[2026-12-10] Added checkpoint work.\n'; } > "$M06/ai/state/progress.md"
run_mutant_case "CK-03" "06 entry 15 days old" "$BASE_G" "$M06" "2026-12-10" 1

# CK-04 (3)
M07="$TMP_FIX/m07"
cp -a "$AFTER_G" "$M07"
printf '%s\n' '- [x] Finished item left in backlog.' >> "$M07/ai/state/next-steps.md"
run_mutant_case "CK-04" "07 new ticked item" "$BASE_G" "$M07" "2026-12-10" 1

M08="$TMP_FIX/m08"
cp -a "$AFTER_G" "$M08"
printf '%s\n' '- ~~Struck item left in backlog.~~' >> "$M08/ai/state/next-steps.md"
run_mutant_case "CK-04" "08 new struck-through item" "$BASE_G" "$M08" "2026-12-10" 1

M09_B="$TMP_FIX/m09_b"
M09_A="$TMP_FIX/m09_a"
cp -a "$BASE_G" "$M09_B"
cp -a "$AFTER_G" "$M09_A"
printf '%s\n' '- [x] Pre-existing ticked item.' >> "$M09_B/ai/state/next-steps.md"
printf '%s\n' '- [x] Pre-existing ticked item.' >> "$M09_A/ai/state/next-steps.md"
run_mutant_case "CK-04" "09 ticked item left over from before" "$M09_B" "$M09_A" "2026-12-10" 1

# CK-05 (4)
M10="$TMP_FIX/m10"
cp -a "$AFTER_G" "$M10"
printf '%s\n' "$ASCII_301" >> "$M10/ai/state/context.md"
run_mutant_case "CK-05" "10 new 301 ASCII chars" "$BASE_G" "$M10" "2026-12-10" 1

M11="$TMP_FIX/m11"
cp -a "$AFTER_G" "$M11"
printf '%s\n' "$MB_301" >> "$M11/ai/state/context.md"
run_mutant_case "CK-05" "11 new 301 multibyte chars" "$BASE_G" "$M11" "2026-12-10" 1

M12="$TMP_FIX/m12"
cp -a "$AFTER_G" "$M12"
printf '%s\n' "$ASCII_301" >> "$M12/ai/state/context.md"
printf '%s\n' "- Original: $ASCII_301" >> "$M12/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-05" "12 301-char line copied to diary (not waiver)" "$BASE_G" "$M12" "2026-12-10" 1

M13="$TMP_FIX/m13"
cp -a "$AFTER_G" "$M13"
printf '%s\n%s\n' "$SHARED_A" "$SHARED_B" >> "$M13/ai/state/progress.md"
printf '%s\n' "- Checkpoint checker accepted: CK-05 progress.md | $SHARED_A" >> "$M13/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-05" "13 two oversized lines sharing 30-char prefix, one waived" "$BASE_G" "$M13" "2026-12-10" 1

# CK-06 (6)
M14="$TMP_FIX/m14"
cp -a "$AFTER_G" "$M14"
sed -i 's/- Earlier diary entry\./- Edited earlier diary entry./' "$M14/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-06" "14 edited earlier diary section" "$BASE_G" "$M14" "2026-12-10" 1

M15_B="$TMP_FIX/m15_b"
M15_A="$TMP_FIX/m15_a"
cp -a "$C12_B" "$M15_B"
cp -a "$C12_A" "$M15_A"
sed -i 's/- Old entry\./- Altered old entry./' "$M15_A/ai/daily-checkpoints/2026-12-09.md"
run_mutant_case "CK-06" "15 edited earlier section in second changed diary" "$M15_B" "$M15_A" "2026-12-10" 1

M16_A="$TMP_FIX/m16_a"
cp -a "$BASE_G" "$M16_A"
printf '%s\n' '- **Added**: new context line.' >> "$M16_A/ai/state/context.md"
sed -i 's/2026-11-25/2026-11-26/g' "$M16_A/ai/state/progress.md"
M16_B="$TMP_FIX/m16_b"
cp -a "$BASE_G" "$M16_B"
sed -i 's/2026-11-25/2026-11-26/g' "$M16_B/ai/state/progress.md"
run_mutant_case "CK-06" "16 changed state files with unchanged diary" "$M16_B" "$M16_A" "2026-12-10" 0

M17="$TMP_FIX/m17"
cp -a "$M16_B" "$M17"
run_mutant_case "CK-06" "17 no-op under --expect-checkpoint" "$M16_B" "$M17" "2026-12-10" 1

M18="$TMP_FIX/m18"
cp -a "$M16_B" "$M18"
printf '%s\n' '- Appended bullet without new heading.' >> "$M18/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-06" "18 bullet appended to old section under --expect-checkpoint" "$M16_B" "$M18" "2026-12-10" 1

M19_B="$TMP_FIX/m19_b"
M19_A="$TMP_FIX/m19_a"
cp -a "$C12_B" "$M19_B"
cp -a "$C12_A" "$M19_A"
cp "$C12_B/ai/daily-checkpoints/2026-12-10.md" "$M19_A/ai/daily-checkpoints/2026-12-10.md"
sed -i 's/2026-11-25/2026-11-26/g' "$M19_B/ai/state/progress.md" "$M19_A/ai/state/progress.md"
cp "$M19_B/ai/state/progress.md" "$M19_A/ai/state/progress.md"
run_mutant_case "CK-06" "19 new heading only in older day diary under --expect-checkpoint" "$M19_B" "$M19_A" "2026-12-10" 1

# CK-07 (3)
M20="$TMP_FIX/m20"
cp -a "$AFTER_G" "$M20"
printf '%s\n' "[2026-12-10] Recorded hash \`$REAL_HASH\`." >> "$M20/ai/state/progress.md"
run_mutant_case "CK-07" "20 backticked real commit hash in new entry" "$BASE_G" "$M20" "2026-12-10" 1

M21="$TMP_FIX/m21"
cp -a "$AFTER_G" "$M21"
H_ONE="[2026-12-10] First line with \`$REAL_HASH\`."
H_TWO="[2026-12-10] Second line with \`$REAL_HASH\`."
printf '%s\n%s\n' "$H_ONE" "$H_TWO" >> "$M21/ai/state/progress.md"
printf '%s\n' "- Checkpoint checker accepted: CK-07 progress.md | $REAL_HASH | $H_ONE" >> "$M21/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-07" "21 two lines with same hash, one waived" "$BASE_G" "$M21" "2026-12-10" 1

M22="$TMP_FIX/m22"
cp -a "$AFTER_G" "$M22"
H_MIX="[2026-12-10] Mixed \`$REAL_HASH\` and \`$REAL_HASH_2\` on one line."
printf '%s\n' "$H_MIX" >> "$M22/ai/state/progress.md"
printf '%s\n' "- Checkpoint checker accepted: CK-07 progress.md | $REAL_HASH | $H_MIX" >> "$M22/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-07" "22 one line with two resolving tokens, one waived" "$BASE_G" "$M22" "2026-12-10" 1

# CK-08 and CK-09 (diary shape)
M25="$TMP_FIX/m25"
cp -a "$AFTER_G" "$M25"
printf '\n## Long narrative checkpoint\n\n- %s\n' "$ASCII_301" >> "$M25/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-08" "25 301-char bullet in a new checkpoint section" "$BASE_G" "$M25" "2026-12-10" 1

M26="$TMP_FIX/m26"
cp -a "$AFTER_G" "$M26"
printf '\n## Copied report checkpoint\n\n- Short bullet.\n\n### Next steps\n\n- Open task one.\n' >> "$M26/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-09" "26 copied Next steps heading in a new section" "$BASE_G" "$M26" "2026-12-10" 1

# Additional regression mutants (empty-file-safe joins, numeric string compare, and legacy diary filename)
M_NUM_B="$TMP_FIX/m_num_b"
M_NUM_A="$TMP_FIX/m_num_a"
cp -a "$BASE_G" "$M_NUM_B"
cp -a "$AFTER_G" "$M_NUM_A"
printf '%s\n' '1' >> "$M_NUM_B/ai/state/progress.md"
printf '%s\n' '01' >> "$M_NUM_A/ai/daily-checkpoints/2026-12-10.md"
run_mutant_case "CK-01" "24 numeric-looking line 1 does not match 01" "$M_NUM_B" "$M_NUM_A" "2026-12-10" 1
M_EMPTY_PRG="$TMP_FIX/m_empty_prg"
cp -a "$AFTER_G" "$M_EMPTY_PRG"
{ cat "$HDR_PRG"; printf '\n'; } > "$M_EMPTY_PRG/ai/state/progress.md"
run_mutant_case "CK-01" "23 deleting all progress items still caught" "$BASE_G" "$M_EMPTY_PRG" "2026-12-10" 1

M_EMPTY_CTX_B="$TMP_FIX/m_empty_ctx_b"
M_EMPTY_CTX_A="$TMP_FIX/m_empty_ctx_a"
cp -a "$BASE_G" "$M_EMPTY_CTX_B"
cp -a "$AFTER_G" "$M_EMPTY_CTX_A"
{ cat "$HDR_CTX"; printf '\n# Project Context\n'; } > "$M_EMPTY_CTX_B/ai/state/context.md"
{ cat "$HDR_CTX"; printf '\n# Project Context\n\n- %s `%s`\n' "$ASCII_301" "$REAL_HASH"; } > "$M_EMPTY_CTX_A/ai/state/context.md"
out_empty_ctx=""
rc_empty_ctx=0
out_empty_ctx=$(check_transition "$M_EMPTY_CTX_B" "$M_EMPTY_CTX_A" "2026-12-10" "$GIT_REPO" 1 2>&1) || rc_empty_ctx=$?
if [ "$rc_empty_ctx" -eq 1 ] && printf '%s\n' "$out_empty_ctx" | grep -qF "FAIL CK-05 " && printf '%s\n' "$out_empty_ctx" | grep -qF "FAIL CK-07 "; then
    pass "AC2 empty before context still catches CK-05 and CK-07"
else
    fail "AC2 empty before context (rc=$rc_empty_ctx): $out_empty_ctx"
fi

# --- AC3: Spec consistency ---
if check_spec_consistency "$SPEC_FILE" "$SCRIPT_PATH" >/dev/null 2>&1; then
    pass "AC3 live spec matches checker IDs"
else
    fail "AC3 live spec mismatch"
fi

CRLF_SPEC="$TMP_FIX/crlf_spec.md"
awk '{sub(/\r$/, ""); printf "%s\r\n", $0}' "$SPEC_FILE" > "$CRLF_SPEC"
if check_spec_consistency "$CRLF_SPEC" "$SCRIPT_PATH" >/dev/null 2>&1; then
    pass "AC3 CRLF spec matches checker IDs"
else
    fail "AC3 CRLF spec mismatch"
fi

CRLF_POLICY="$TMP_FIX/crlf_policy.md"
awk '{sub(/\r$/, ""); printf "%s\r\n", $0}' "$POLICY_FILE" > "$CRLF_POLICY"
if [ "$(extract_header "context.md" "$CRLF_POLICY" | wc -l)" -eq "$(wc -l < "$HDR_CTX")" ]; then
    pass "AC1 CRLF policy header extraction matches"
else
    fail "AC1 CRLF policy header extraction failed"
fi

BAD_SPEC="$TMP_FIX/bad_spec.md"
grep -vF 'CK-07' "$SPEC_FILE" > "$BAD_SPEC"
if check_spec_consistency "$BAD_SPEC" "$SCRIPT_PATH" >/dev/null 2>&1; then
    fail "AC3 mismatched spec should fail"
else
    pass "AC3 mismatched spec rejected"
fi

BAD_SCRIPT="$TMP_FIX/bad_script.sh"
sed 's/FAIL CK-07 /FAIL CK-XX /' "$SCRIPT_PATH" > "$BAD_SCRIPT"
if check_spec_consistency "$SPEC_FILE" "$BAD_SCRIPT" >/dev/null 2>&1; then
    fail "AC3 drifted checker implementation should fail"
else
    pass "AC3 drifted checker implementation rejected"
fi

# --- AC4: Git range and live modes via public CLI ---
AC4_REPO="$TMP_FIX/ac4_repo"
mkdir -p "$AC4_REPO/ai/state" "$AC4_REPO/ai/daily-checkpoints"
git -C "$AC4_REPO" init -q
git -C "$AC4_REPO" config user.name "Test User"
git -C "$AC4_REPO" config user.email "test@example.com"
write_base_tree "$AC4_REPO"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-06-18-03\n\n## Legacy\n\n- Original.\n'; } > "$AC4_REPO/ai/daily-checkpoints/2026-06-18-03.md"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-06-18 copy\n\n## Spaced\n\n- Spaced entry.\n'; } > "$AC4_REPO/ai/daily-checkpoints/2026-06-18 copy.md"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-06-18 caf\n\n## Non-ASCII\n\n- Cafe entry.\n'; } > "$AC4_REPO/ai/daily-checkpoints/2026-06-18-café.md"
git -C "$AC4_REPO" add ai/
git -C "$AC4_REPO" commit -q -m "base checkpoint"

# Unchanged -> exit 0 + "no checkpoint transition"; with --expect-checkpoint -> exit 1
rc_u=0
out_u=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --live) 2>&1 ) || rc_u=$?
if [ "$rc_u" -eq 0 ] && printf '%s\n' "$out_u" | grep -qF "no checkpoint transition"; then
    pass "AC4 unchanged --live exits 0 with no-op message"
else
    fail "AC4 unchanged --live (rc=$rc_u): $out_u"
fi

rc_ue=0
out_ue=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --live --expect-checkpoint) 2>&1 ) || rc_ue=$?
if [ "$rc_ue" -eq 1 ]; then
    pass "AC4 unchanged --live --expect-checkpoint exits 1"
else
    fail "AC4 unchanged --live --expect-checkpoint (expected 1, got $rc_ue): $out_ue"
fi

# Good tree in worktree -> exit 0
write_good_after_tree "$AC4_REPO"
rc_g=0
out_g=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --live --expect-checkpoint) 2>&1 ) || rc_g=$?
if [ "$rc_g" -eq 0 ]; then
    pass "AC4 --live good tree exits 0"
else
    fail "AC4 --live good tree (rc=$rc_g): $out_g"
fi

# Legacy diary modified -> exit 1 (CK-06)
sed -i 's/- Original\./- Modified legacy./' "$AC4_REPO/ai/daily-checkpoints/2026-06-18-03.md"
rc_leg=0
out_leg=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --live --expect-checkpoint) 2>&1 ) || rc_leg=$?
if [ "$rc_leg" -eq 1 ] && printf '%s\n' "$out_leg" | grep -qF "FAIL CK-06 "; then
    pass "AC4 modified legacy diary exits 1 with CK-06"
else
    fail "AC4 modified legacy diary (expected 1 + CK-06, got $rc_leg): $out_leg"
fi
git -C "$AC4_REPO" checkout -q -- ai/daily-checkpoints/2026-06-18-03.md

# Spaced diary filename modified -> exit 1 (CK-06)
sed -i 's/- Spaced entry\./- Modified spaced entry./' "$AC4_REPO/ai/daily-checkpoints/2026-06-18 copy.md"
rc_sp=0
out_sp=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --live --expect-checkpoint) 2>&1 ) || rc_sp=$?
if [ "$rc_sp" -eq 1 ] && printf '%s\n' "$out_sp" | grep -qF "FAIL CK-06 "; then
    pass "AC4 modified spaced diary filename exits 1 with CK-06"
else
    fail "AC4 modified spaced diary filename (expected 1 + CK-06, got $rc_sp): $out_sp"
fi
git -C "$AC4_REPO" checkout -q -- "ai/daily-checkpoints/2026-06-18 copy.md"

# Non-ASCII diary filename modified -> exit 1 (CK-06)
sed -i 's/- Cafe entry\./- Modified cafe entry./' "$AC4_REPO/ai/daily-checkpoints/2026-06-18-café.md"
rc_na=0
out_na=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --live --expect-checkpoint) 2>&1 ) || rc_na=$?
if [ "$rc_na" -eq 1 ] && printf '%s\n' "$out_na" | grep -qF "FAIL CK-06 "; then
    pass "AC4 modified non-ASCII diary filename exits 1 with CK-06"
else
    fail "AC4 modified non-ASCII diary filename (expected 1 + CK-06, got $rc_na): $out_na"
fi
git -C "$AC4_REPO" checkout -q -- "ai/daily-checkpoints/2026-06-18-café.md"

# Staged git mv rename -> exit 1 (CK-06 on deleted source diary), and committed rename via --range -> exit 1 (CK-06 on deleted source diary)
git -C "$AC4_REPO" mv ai/daily-checkpoints/2026-06-18-03.md ai/daily-checkpoints/2026-06-18-03-renamed.md
rc_ren=0
out_ren=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --live) 2>&1 ) || rc_ren=$?
if [ "$rc_ren" -eq 1 ] && printf '%s\n' "$out_ren" | grep -qF "FAIL CK-06 ai/daily-checkpoints/2026-06-18-03.md:"; then
    pass "AC4 staged git mv rename exits 1 with CK-06 on deleted source"
else
    fail "AC4 staged git mv rename (expected 1 + CK-06 on 2026-06-18-03.md, got $rc_ren): $out_ren"
fi
git -C "$AC4_REPO" commit -q -m "rename diary"
rc_rren=0
out_rren=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --range HEAD~1 HEAD) 2>&1 ) || rc_rren=$?
if [ "$rc_rren" -eq 1 ] && printf '%s\n' "$out_rren" | grep -qF "FAIL CK-06 ai/daily-checkpoints/2026-06-18-03.md:"; then
    pass "AC4 committed rename via --range exits 1 with CK-06 on deleted source"
else
    fail "AC4 committed rename via --range (expected 1 + CK-06 on 2026-06-18-03.md, got $rc_rren): $out_rren"
fi
git -C "$AC4_REPO" reset -q --hard HEAD~1

# Mutant in worktree -> exit 1
printf '%s\n' '- [x] Mutant item.' >> "$AC4_REPO/ai/state/next-steps.md"
rc_m=0
out_m=$( (cd "$AC4_REPO" && bash "$SCRIPT_PATH" --live --expect-checkpoint) 2>&1 ) || rc_m=$?
if [ "$rc_m" -eq 1 ]; then
    pass "AC4 --live mutant exits 1"
else
    fail "AC4 --live mutant (expected 1, got $rc_m): $out_m"
fi

# Unchanged header-less selected diary -> exit 2 even without --expect-checkpoint
HL_DIARY_REPO="$TMP_FIX/hl_diary_repo"
mkdir -p "$HL_DIARY_REPO/ai/state" "$HL_DIARY_REPO/ai/daily-checkpoints"
git -C "$HL_DIARY_REPO" init -q
git -C "$HL_DIARY_REPO" config user.name "Test User"
git -C "$HL_DIARY_REPO" config user.email "test@example.com"
write_base_tree "$HL_DIARY_REPO"
printf '# Daily Checkpoint 2026-12-10\n\n## No header\n' > "$HL_DIARY_REPO/ai/daily-checkpoints/2026-12-10.md"
git -C "$HL_DIARY_REPO" add ai/
git -C "$HL_DIARY_REPO" commit -q -m "headerless diary"
rc_hld=0
out_hld=$( (cd "$HL_DIARY_REPO" && bash "$SCRIPT_PATH" --live) 2>&1 ) || rc_hld=$?
if [ "$rc_hld" -eq 2 ]; then
    pass "AC4 unchanged headerless selected diary exits 2"
else
    fail "AC4 unchanged headerless selected diary (expected 2, got $rc_hld): $out_hld"
fi

# Header-less before tree -> exit 2
HEADERLESS_REPO="$TMP_FIX/headerless_repo"
mkdir -p "$HEADERLESS_REPO/ai/state" "$HEADERLESS_REPO/ai/daily-checkpoints"
git -C "$HEADERLESS_REPO" init -q
git -C "$HEADERLESS_REPO" config user.name "Test User"
git -C "$HEADERLESS_REPO" config user.email "test@example.com"
printf 'no header\n' > "$HEADERLESS_REPO/ai/state/context.md"
printf 'no header\n' > "$HEADERLESS_REPO/ai/state/progress.md"
printf 'no header\n' > "$HEADERLESS_REPO/ai/state/next-steps.md"
git -C "$HEADERLESS_REPO" add ai/
git -C "$HEADERLESS_REPO" commit -q -m "headerless"
rc_hl=0
out_hl=$( (cd "$HEADERLESS_REPO" && bash "$SCRIPT_PATH" --live) 2>&1 ) || rc_hl=$?
if [ "$rc_hl" -eq 2 ]; then
    pass "AC4 header-less before tree exits 2"
else
    fail "AC4 header-less before tree (expected 2, got $rc_hl): $out_hl"
fi

# Outside git repo -> exit 2
NON_GIT="$TMP_FIX/non_git"
mkdir -p "$NON_GIT"
rc_ng=0
out_ng=$( (cd "$NON_GIT" && bash "$SCRIPT_PATH" --live) 2>&1 ) || rc_ng=$?
if [ "$rc_ng" -eq 2 ]; then
    pass "AC4 outside git repo exits 2"
else
    fail "AC4 outside git repo (expected 2, got $rc_ng): $out_ng"
fi

# Midnight boundary: two diaries present in git repo; newest is selected by default for --range.
MID_REPO="$TMP_FIX/mid_repo"
mkdir -p "$MID_REPO/ai/state" "$MID_REPO/ai/daily-checkpoints"
git -C "$MID_REPO" init -q
git -C "$MID_REPO" config user.name "Test User"
git -C "$MID_REPO" config user.email "test@example.com"
write_base_tree "$MID_REPO"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-09\n\n## Evening\n\n- Old entry.\n'; } > "$MID_REPO/ai/daily-checkpoints/2026-12-09.md"
git -C "$MID_REPO" add ai/
git -C "$MID_REPO" commit -q -m "before midnight"
write_good_after_tree "$MID_REPO"
{ cat "$HDR_DAY"; printf '\n# Daily Checkpoint 2026-12-09\n\n## Evening\n\n- Old entry.\n'; } > "$MID_REPO/ai/daily-checkpoints/2026-12-09.md"
git -C "$MID_REPO" add ai/
git -C "$MID_REPO" commit -q -m "after midnight"
rc_mid=0
out_mid=$( (cd "$MID_REPO" && bash "$SCRIPT_PATH" --range HEAD~1 HEAD --expect-checkpoint) 2>&1 ) || rc_mid=$?
if [ "$rc_mid" -eq 0 ]; then
    pass "AC4 midnight boundary --range picks newest diary"
else
    fail "AC4 midnight boundary --range (rc=$rc_mid): $out_mid"
fi

printf 'Summary: %d passed, %d failed\n' "$pass_cnt" "$fail_cnt"
if [ "$fail_cnt" -ne 0 ]; then
    exit 1
fi
exit 0
