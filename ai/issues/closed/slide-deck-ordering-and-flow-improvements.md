Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Reorder misplaced slides after Part 2 divider and improve slide-deck narrative flow

Description:

## Problem

Five operational and onboarding slides currently sit directly after `## Part 2: The Solution` and before `## Solution: Concepts` in `docs/simple-ai-workflow-slides.md`:

- `## Enter Simple-AI-Workflow: ready in five minutes`
- `## Seven steps from clone to your first task`
- `## Brainstorm and grill before you write code`
- `## Backups, restore, and moving computers stay simple`
- `## Triage PRs and open issues before you review or plan`

These slides introduce setup steps, thinking modes, backups, and triage before the deck establishes the core mental model (`## Solution: Concepts`) and the protocol loop (`## Solution: The Workflow`), and overlap with `## Five minutes to the first loop` and `## Part 3: How to Use This Workflow`. Additional slide-deck narrative, flow, and visual improvements are also needed and should be reviewed together during planning.

## Scope

- Audit the full narrative sequence of `docs/simple-ai-workflow-slides.md` against `ai-policy-presentation.md` (`## Narrative`).
- Relocate or consolidate the five misplaced slides between `## Part 2: The Solution` and `## Solution: Concepts` into their proper sections (`## Solution: The Workflow`, `## Five minutes to the first loop`, or `## Part 3: How to Use This Workflow`).
- Identify and apply any additional slide flow, duplication, or presentation improvements agreed with the user during planning.
- Rebuild `docs/slides/simple-ai-workflow-slides.html` and verify `0` overflow.

## Acceptance criteria

- `## Part 2: The Solution` flows directly into `## Solution: Concepts` (or only a high-level overview before Concepts), with onboarding steps, brainstorming/grilling, backups/restore, and triage placed in their logical narrative positions without redundant overlap.
- All user-agreed slide-deck improvements from planning are applied cleanly in `docs/simple-ai-workflow-slides.md` and rebuilt into `docs/slides/simple-ai-workflow-slides.html`.
- `bash support-files/audit-slides.sh` (`0` overflow), `markdownlint-cli2`, `bash support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-09
Plan attached below. Scope agreed with the user: a `## Every pain has an answer` overview, four slide moves and merges, and a four-window D2 compaction diagram (40-unit labels) added to the slides, the guide, and README. Font scale, arrow style, and presentation-policy work moved to `ai/issues/open/readable-slide-deck-type-scale-and-diagrams.md`.

---
2026-12-09
Implemented on `docs/slide-deck-ordering-and-compaction-diagram`: the `## Every pain has an answer` overview, four moves and merges, a source-backed D2 compaction diagram (40-unit labels, three straight arrows, complete window borders) in the deck, the guide, and README, and the removal of the `compaction-slide` template special case. The check script passes (36 PASS, 0 FAIL, `audited 80 slides; overflow 0`, validator 8/8, full suite pass, markdownlint 0). Implementation reviews 06 to 08 requested changes (borders, band heights, triage details, the legend, and a legend check that matched a substring); review 09 is APPROVED. Docs-only, no release.

## Implementation Plan

### Plan: Slide deck ordering, pain-to-answer overview, and a readable compaction diagram

#### Goal

Make `## Part 2: The Solution` flow into `## Solution: Concepts` through one short overview slide, move the five misplaced slides to their logical homes without duplicate content, and replace the compaction diagram with a four-window D2 diagram that shows the context window before and after compaction and recovery. Add the diagram to `README.md`.

#### Evidence

- Ticket: `ai/issues/open/slide-deck-ordering-and-flow-improvements.md`; diagram idea in `ai/notes/notes.md` (four states: start, before compaction, after compaction, after recovery).
- Deck order (`grep -n '^## ' docs/simple-ai-workflow-slides.md`): `## Part 2: The Solution` (115) is followed by `## Enter Simple-AI-Workflow: ready in five minutes` (127), `## Seven steps from clone to your first task` (137), `## Brainstorm and grill before you write code` (151), `## Backups, restore, and moving computers stay simple` (161), and `## Triage PRs and open issues before you review or plan` (171), then `## Solution: Concepts` (181).
- Overlap found by reading the slides:
  - The Part 2 divider and `## Enter Simple-AI-Workflow` repeat the same "ready in five minutes, already defined" message.
  - `## Seven steps` overlaps `## Five minutes to the first loop` (644).
  - `## Brainstorm and grill` overlaps the brainstorm bullet in `## Intake issues, explore ideas, and build a plan` (675).
  - `## Backups, restore` overlaps the backup bullet in `## Keep state and knowledge stores healthy` (716); its `~/.ai/` and moving-computers bullet is unique.
  - `## Triage PRs and open issues before you review or plan` overlaps `## Triage open PRs and issues in one ordered queue` (685), and `## Examine code, update design docs, and review` (695) carries a third triage bullet.
- The five slides answer the Part 1 pain slides (45 to 105): no map, no proof, Git and folders, drift, backups, backlogs.
- Diagram pipeline: `docs/slides/diagrams/manifest.tsv` lists all 28 diagrams as `legacy`; `docs/slides/diagrams/src/` does not exist; `support-files/build-slide-diagrams.sh` builds `source` rows with `d2`; `d2` is `v0.9.0` at `~/.local/bin/d2`.
- `compaction.svg` is referenced by `docs/simple-ai-workflow-slides.md:553`, `docs/workflow-guide.md:144`, and the generated HTML; README has no image today.
- Prototype (session folder, not the repo): a D2 grid of four fixed-height windows with fixed-height bands compiled in 14 ms to a `1614x705` SVG; all 14 labels render as `font-size:40px`, the form `tests/test-docs-audit.sh:341` scans for the 32 floor. Rendered PNG confirmed equal window sizes, proportional bands, and straight one-segment arrows. Defects to fix: a yellow band breaks the teal and slate palette, bands cover the window border, and captions are missing.
- Prototype 2 put four caption cells into the same grid; D2 stacked them in column 4, stretched windows 1 to 3, and bent the third arrow (`M 1210.3 397.2 L 1306.9 368.2`). A Markdown legend also added a second font-size encoding (`font-size="40.000"`). Prototype 3 dropped the captions and used a plain-text legend with `near: bottom-center`: 16 `<text>` elements, 16 `font-size:40` values, three connectors each `M x y L x y` with equal `y`, and a clean render. Remaining polish: the bands hide the bottom border of each window.
- `support-files/audit-slides.sh:58` prints `audited N slides; overflow M` and exits `0` even when `M > 0`; it exits `1` only when no metrics are found. A bare call is not a gate.
- Check script runs (script extracted from this plan, `shellcheck -S warning` 0): red-first on the unchanged tree with `SKIP_AC8=1` exits `1` (25 FAIL, 6 PASS for checks already true today); pointed at prototype 3, every `AC-4` and `AC-5` diagram check passes; negative controls fail the right check: prototype 2's bent arrow, a `40%` unit, one unstyled `<text>`, an extra `<polyline class="connection">`, a missing SVG, a deck without the Examine slide, an empty deck, and a slide stripped to its speaker notes, including multi-line notes that contain dash-bullet lines; a fractional `40.5px` passes, six visible overview bullets plus one hidden note bullet pass, and the real Healthy or Examine slide with only the duplicate bullet removed passes. D2 also tags the arrowhead `<polygon>` inside `<marker>` with `connection`, so the connector count skips marker blocks. `grep -c '^---$'` plus one gives 81 slides, matching the last audit. The runs wrote no file in the repository.
- `support-files/slides-html.template.html:39` and the `compaction-slide` class line match the slide title and cap the image at 77vh; no test references `compaction-slide`.
- Effective legacy label size is about 24 to 27 units (an internal CSS map raises raw `font-size="14"`); slide body text is 2.4rem, about 38 units on the 1600-wide canvas; the user chose a 40-unit label floor for this diagram.
- No test pins slide titles or the slide count; `tests/test-readme-shape.sh:43` caps README at 250 lines (171 today).
- `ai/knowledge/slide-deck-visual-system.md` records "The compaction diagram uses 77vh ... a fitted special height", which becomes stale.
- Duplicate scan: 5 open local tickets, 0 open upstream issues (`gh issue list`), and recent trunk history show no overlapping work; font size, arrow style, and presentation-policy work moved to `ai/issues/open/readable-slide-deck-type-scale-and-diagrams.md` (blocked by this ticket).

#### Depth

Size `M`: context, decisions, deltas, and acceptance criteria with behavioral assertions. No HLD or LLD.

#### Context

- Docs and slide tooling only. No change to `AGENTS.md`, a policy, a procedure, a trigger, or runtime behavior, so no protocol ADR entry and no release.
- The compaction diagram is the pilot for the follow-up readability ticket: first D2 source-backed diagram, 40-unit labels, straight arrows, teal and slate palette.

#### Decisions (ADR)

- **ADR-L1 (Docs-only, no release)**: Per `2026-11-26: Docs-only changes may land without a release` and `ai/knowledge/release-practices.md`, merge without a tag or announcement.
- **ADR-L2 (Pain-to-answer overview)**: Replace `## Enter Simple-AI-Workflow: ready in five minutes` with `## Every pain has an answer`, one bullet per Part 1 pain naming its answer. This keeps the pain-to-answer link and is the only slide between the Part 2 divider and `## Solution: Concepts`. User choice.
- **ADR-L3 (Move and merge)**: Move `## Seven steps` directly after `## Five minutes to the first loop`; move `## Brainstorm and grill` directly after `## No vibe coding`; move `## Backups, restore` directly after `## Keep state and knowledge stores healthy` and drop that slide's backup bullet; merge `## Triage PRs and open issues before you review or plan` into `## Triage open PRs and issues in one ordered queue` and drop the triage bullet from `## Examine code, update design docs, and review`. User choice.
- **ADR-L4 (Four-window diagram)**: Four equal windows titled `1. Start`, `2. Before`, `3. Compacted`, and `4. Recovered` (longer titles widen the D2 container and break equal widths). Bands by window: 1 is Rules, Work, Free; 2 is Rules, Work, Free (a small, unlabelled free band); 3 is Summary, Free only (the whole rules band drops, the user's choice); 4 is Summary, Rules, Free. Band heights keep the proportions of `ai/notes/notes.md` but are scaled to a 440-unit window so the 40-unit labels display close to body size once the SVG is fitted to the slide: Rules 90, Work 70 then 300, Summary 70, and Free filling each window to 440 (implementation amendment, 2026-12-09, found in the first implementation review: the first cut at the notes' 112/84/392/84/560 heights displayed labels at about 33 px against 38 px body text, and bands covered the window border). Each window is a fixed 297 by 510 outer box holding 285-wide bands, so the 8-unit border stays visible on every side; the grid gap is 70 and the D2 pad is 10. The legend reads `Rules = AGENTS.md, policies, procedures` (second amendment, from implementation review 07: recovery does not reload the state files, so `state` is not listed as a rule). No per-window captions (prototype 2 showed they break the grid). One plain-text legend below: `Rules = AGENTS.md, policies, procedures` and `To recover, type: "run post-compaction recovery procedure"`. Three straight horizontal arrows. Each window shows a complete border.
- **ADR-L5 (D2 pilot standard)**: Source `docs/slides/diagrams/src/compaction.d2`, manifest row `compaction|source|compaction.d2|`, generated by `support-files/build-slide-diagrams.sh`; every label at 40 units in one encoding; teal `#0090C1`, light teal `#E6F5FA`, slate `#2B3A42` and `#7A8A94`, and white only. The windows live in a `windows` container at two-space indent, one block per window, each band carrying `class: rules|work|summary|free`, so the check script can read the bands per window.
- **ADR-L6 (Drop the special case)**: Remove the `.compaction-slide` CSS rule and its title-matching class line from `support-files/slides-html.template.html`; the slide uses the standard diagram-slide size. Remove the slide's paragraphs so the diagram carries it, and keep the speaker note.
- **ADR-L7 (README placement)**: Embed the diagram in `README.md` under `### Maintenance`, after the `Commands` bullet. User choice.

#### Deltas

- Add `docs/slides/diagrams/src/compaction.d2`.
- Update `docs/slides/diagrams/manifest.tsv` (`compaction` row to `source`).
- Regenerate `docs/slides/diagrams/compaction.svg` with `support-files/build-slide-diagrams.sh`.
- Update `docs/simple-ai-workflow-slides.md` (ADR-L2, ADR-L3, ADR-L6 slide text and speaker notes).
- Update `support-files/slides-html.template.html` (ADR-L6).
- Rebuild `docs/slides/simple-ai-workflow-slides.html` with `support-files/build-slides-html.sh`.
- Update `README.md` (ADR-L7).
- `docs/workflow-guide.md`: no text change; it picks up the new SVG through the same path.
- At checkpoint: update `ai/knowledge/slide-deck-visual-system.md` (drop the 77vh compaction special height; record the D2 pilot, 40-unit labels, `d2 v0.9.0`, and that grid caption cells break D2 grids); mark the item in `ai/notes/notes.md` as Processed.
- On the branch: update `ai/issues/open/readable-slide-deck-type-scale-and-diagrams.md` so it says 27 legacy diagrams remain, `compaction` is the source-backed pilot, and the 32-unit source guard is active; add that `support-files/audit-slides.sh` exits `0` on overflow and needs a failing exit.

#### Acceptance Criteria

Every assertion is a line in the check script under `#### Verification`. The script prints `PASS` or `FAIL` per check and exits non-zero on any failure. It must fail against the unchanged repository before implementation (red first).

- **AC-1 (Part 2 opening)**: `## Part 2: The Solution` is directly followed by `## Every pain has an answer`, which is directly followed by `## Solution: Concepts`; each heading appears exactly once; the overview slide has exactly six bullets.
  - Assertion: checks `AC-1-order` and `AC-1-six-bullets`.
- **AC-2 (Moves and merges)**: `## Seven steps from clone to your first task` directly follows `## Five minutes to the first loop`; `## Brainstorm and grill before you write code` directly follows `## No vibe coding`; `## Backups, restore, and moving computers stay simple` directly follows `## Keep state and knowledge stores healthy`; `## Enter Simple-AI-Workflow: ready in five minutes` and `## Triage PRs and open issues before you review or plan` are absent; no `##` heading repeats.
  - Assertion: checks `AC-2-seven-steps`, `AC-2-brainstorm`, `AC-2-backups`, `AC-2-removed` (twice), and `AC-2-unique`.
- **AC-3 (No duplicate content)**: each target slide below exists exactly once with at least two visible dash bullets (speaker notes do not count); the `## Keep state and knowledge stores healthy` slide has no `"backup ai"`; the `## Examine code, update design docs, and review` slide has no `"triage prs"`; the `## Triage open PRs and issues in one ordered queue` slide contains `"triage prs"`, `"triage issues"`, `capped at 30`, and `ai/artifacts/`.
  - Assertion: checks `AC-3-healthy`, `AC-3-examine`, and `AC-3-triage` (four strings), each scoped to one slide by the `section` helper.
- **AC-4 (Source-backed diagram at 40 units, straight arrows)**: the manifest row is exactly `compaction|source|compaction.d2|`; the build passes; the SVG has at least one `<text>` element, at least as many font-size values as `<text>` elements in any encoding (`font-size:N`, `font-size: Npx`, or `font-size="N"`), and a minimum of 40; exactly three elements carry the `connection` class token, and each `d` is one horizontal segment `M x y L x y` with equal `y`.
  - Assertion: checks `AC-4-manifest`, `AC-4-build`, `AC-4-labels`, and `AC-4-straight`.
- **AC-5 (Diagram content, window-scoped)**: in `compaction.d2`, the band classes per window are exactly `rules work free` (`w1`, `w2`), `summary free` (`w3`), and `summary rules free` (`w4`); the SVG contains the four window titles, the legend line `Rules = AGENTS.md, policies, procedures`, and the legend line `To recover, type: "run post-compaction recovery procedure"`, each as the complete text of its element (so an obsolete legend with extra words fails). The rendered compaction slide shows four equal windows, complete window borders, and straight arrows (visual check of that one PNG).
  - Assertion: checks `AC-5-bands` (four windows) and `AC-5-text` (six strings), plus the visual check.
- **AC-6 (Template special case removed)**: `support-files/slides-html.template.html` contains no `compaction-slide`.
  - Assertion: check `AC-6-template`.
- **AC-7 (README)**: inside `### Maintenance` of `README.md`, a line referencing `docs/slides/diagrams/compaction.svg` comes after the `- Commands:` line; README stays at or under 250 lines.
  - Assertion: checks `AC-7-placement` and `AC-7-shape`.
- **AC-8 (Build and checks)**: the HTML rebuild passes; the slide audit reports `audited N slides; overflow 0`; markdownlint passes on `README.md` and the deck; the validator and the full suite pass.
  - Assertion: checks `AC-8-html`, `AC-8-overflow`, `AC-8-lint`, `AC-8-validator`, and `AC-8-suite`. `SKIP_AC8=1` skips these for the read-only red-first run.

#### Verification

1. Before implementation, run the check script with `SKIP_AC8=1` against the unchanged tree and confirm it exits non-zero.
2. After implementation, run the check script without `SKIP_AC8` and confirm every line is `PASS` and the exit status is `0`.
3. Render with `bash support-files/render-slides-preview.sh` and inspect only the changed slides: the overview, the compaction slide, and the four destination slides.
4. Run one diff-scoped implementation peer review until `APPROVED`.
5. After the merge, rerun the check script on `master`.

The check script (copy to a temporary file outside the repository and run with `bash`):

```bash
#!/usr/bin/env bash
# Acceptance checks for slide-deck-ordering-and-flow-improvements. Exit 0 only when every check passes.
set -u
cd /home/kamran/Projects/Personal/Simple-AI-Workflow || exit 1
DECK=docs/simple-ai-workflow-slides.md
SVG=docs/slides/diagrams/compaction.svg
SRC=docs/slides/diagrams/src/compaction.d2
MDL="${MARKDOWNLINT:-$HOME/.nvm/versions/node/v24.19.0/bin/markdownlint-cli2}"
fail=0
ok()  { echo "PASS: $1"; }
bad() { echo "FAIL: $1"; fail=1; }
H="$(grep '^## ' "$DECK")"
once()    { [ -n "$H" ] && [ "$(printf '%s\n' "$H" | grep -Fxc -- "$1")" -eq 1 ]; }
after()   { once "$1" && once "$2" && [ "$(printf '%s\n' "$H" | grep -Fx -A1 -- "$1" | sed -n 2p)" = "$2" ]; }
# Visible content of one slide: the lines after its heading up to the next --- separator, with every HTML comment
# (including multi-line speaker notes) removed.
section() {
    awk -v h="$1" '$0==h{on=1;next} on&&/^---$/{exit} on' "$DECK" | awk '
        { line=$0; out=""
          while (length(line) > 0) {
              if (inc) { p=index(line, "-->"); if (p == 0) { line="" } else { line=substr(line, p+3); inc=0 } }
              else     { p=index(line, "<!--"); if (p == 0) { out=out line; line="" } else { out=out substr(line, 1, p-1); line=substr(line, p+4); inc=1 } }
          }
          print out }'
}
bullets() { section "$1" | grep -c '^- '; }
present_section() { once "$1" && [ "$(bullets "$1")" -ge 2 ]; }
lacks()   { present_section "$1" && ! section "$1" | grep -Fq -- "$2"; }

if after "## Part 2: The Solution" "## Every pain has an answer" && after "## Every pain has an answer" "## Solution: Concepts"; then ok AC-1-order; else bad AC-1-order; fi
if [ "$(bullets "## Every pain has an answer")" -eq 6 ]; then ok AC-1-six-bullets; else bad AC-1-six-bullets; fi

if after "## Five minutes to the first loop" "## Seven steps from clone to your first task"; then ok AC-2-seven-steps; else bad AC-2-seven-steps; fi
if after "## No vibe coding" "## Brainstorm and grill before you write code"; then ok AC-2-brainstorm; else bad AC-2-brainstorm; fi
if after "## Keep state and knowledge stores healthy" "## Backups, restore, and moving computers stay simple"; then ok AC-2-backups; else bad AC-2-backups; fi
for gone in "## Enter Simple-AI-Workflow: ready in five minutes" "## Triage PRs and open issues before you review or plan"; do
    if printf '%s\n' "$H" | grep -Fxq -- "$gone"; then bad "AC-2-removed: $gone"; else ok "AC-2-removed: $gone"; fi
done
if [ -n "$H" ] && [ -z "$(printf '%s\n' "$H" | sort | uniq -d)" ]; then ok AC-2-unique; else bad AC-2-unique; fi

if lacks "## Keep state and knowledge stores healthy" '"backup ai"'; then ok AC-3-healthy; else bad AC-3-healthy; fi
if lacks "## Examine code, update design docs, and review" '"triage prs"'; then ok AC-3-examine; else bad AC-3-examine; fi
T="$(section "## Triage open PRs and issues in one ordered queue")"
for s in '"triage prs"' '"triage issues"' 'capped at 30' 'ai/artifacts/'; do
    if present_section "## Triage open PRs and issues in one ordered queue" && printf '%s\n' "$T" | grep -Fq -- "$s"; then ok "AC-3-triage: $s"; else bad "AC-3-triage: $s"; fi
done

if grep -qx 'compaction|source|compaction.d2|' docs/slides/diagrams/manifest.tsv; then ok AC-4-manifest; else bad AC-4-manifest; fi
if bash support-files/build-slide-diagrams.sh >/dev/null 2>&1; then ok AC-4-build; else bad AC-4-build; fi
# Every <text> element carries its own font size; every font-size declaration anywhere is a plain number or px value of at least 40.
if [ -f "$SVG" ] && tr '\n' ' ' < "$SVG" | grep -oE '<text[^>]*>' | awk '
    { n++; v=""
      if (match($0, /font-size:[ ]*[0-9.]+(px)?[;" ]/)) { v=substr($0, RSTART, RLENGTH); sub(/font-size:[ ]*/, "", v); sub(/(px)?[;" ]$/, "", v) }
      else if (match($0, /font-size="[0-9.]+"/)) { v=substr($0, RSTART+11, RLENGTH-12) }
      if (v == "" || v+0 < 40) bad=1 }
    END { exit (n > 0 && !bad) ? 0 : 1 }' \
    && ! tr '\n' ' ' < "$SVG" | grep -oE 'font-size(:[ ]*|=")[^;" }]*' | sed -E 's/^font-size(:[ ]*|=")//' \
        | awk '!/^[0-9.]+(px)?$/ { bad=1 } { v=$0; sub(/px$/, "", v); if (v+0 < 40) bad=1 } END { exit !bad }'; then
    ok AC-4-labels
else
    bad AC-4-labels
fi
# Count every element outside <marker> definitions that carries the connection class token (D2 also tags the arrowhead
# polygon inside its marker), then require three single horizontal path segments.
C="$( [ -f "$SVG" ] && tr '\n' ' ' < "$SVG" | sed 's/</\n</g' | awk '/^<marker[ >]/{m=1} !m{print} /^<\/marker>/{m=0}' \
    | grep -oE '^<[a-zA-Z]+ [^>]*class="([^"]* )?connection( [^"]*)?"[^>]*>' )"
D="$(printf '%s\n' "$C" | grep -E '^<path ' | grep -oE ' d="[^"]*"')"
if [ "$(printf '%s\n' "$C" | grep -c .)" -eq 3 ] \
    && [ "$(printf '%s\n' "$D" | grep -c .)" -eq 3 ] \
    && ! printf '%s\n' "$D" | grep -vqE '^ d="M [0-9.]+ [0-9.]+ L [0-9.]+ [0-9.]+"$' \
    && printf '%s\n' "$D" | awk '{gsub(/[^0-9. ]/," "); split($0,a," "); if (a[2]!=a[4]) bad=1} END{exit bad}'; then
    ok AC-4-straight
else
    bad AC-4-straight
fi

win()   { awk -v w="$1" '$0 ~ "^  "w": "{on=1;next} on&&/^  }$/{exit} on' "$SRC" 2>/dev/null; }
bands() { win "$1" | grep -oE 'class: (rules|work|summary|free)' | sed 's/class: //' | tr '\n' ' '; }
for pair in "w1:rules work free " "w2:rules work free " "w3:summary free " "w4:summary rules free "; do
    w="${pair%%:*}"; want="${pair#*:}"
    if [ "$(bands "$w")" = "$want" ]; then ok "AC-5-bands $w"; else bad "AC-5-bands $w: got '$(bands "$w")'"; fi
done
for s in '1. Start' '2. Before' '3. Compacted' '4. Recovered' 'Rules = AGENTS.md, policies, procedures' 'To recover, type: &#34;run post-compaction recovery procedure&#34;'; do
    if grep -Fq -- ">$s<" "$SVG" 2>/dev/null; then ok "AC-5-text: $s"; else bad "AC-5-text: $s"; fi
done

if grep -q compaction-slide support-files/slides-html.template.html; then bad AC-6-template; else ok AC-6-template; fi

M="$(awk '/^### Maintenance$/{on=1;next} on&&/^#{2,3} /{exit} on' README.md)"
cl="$(printf '%s\n' "$M" | grep -n '^- Commands:' | awk -F: 'NR==1{print $1}')"
il="$(printf '%s\n' "$M" | grep -n 'docs/slides/diagrams/compaction.svg' | awk -F: 'NR==1{print $1}')"
if [ -n "$cl" ] && [ -n "$il" ] && [ "$il" -gt "$cl" ]; then ok AC-7-placement; else bad AC-7-placement; fi
if bash tests/test-readme-shape.sh >/dev/null 2>&1; then ok AC-7-shape; else bad AC-7-shape; fi

if [ "${SKIP_AC8:-0}" != 1 ]; then
    if bash support-files/build-slides-html.sh >/dev/null 2>&1; then ok AC-8-html; else bad AC-8-html; fi
    slides=$(( $(grep -c '^---$' "$DECK") + 1 ))
    if A="$(bash support-files/audit-slides.sh 2>&1)" && printf '%s\n' "$A" | grep -qx "audited $slides slides; overflow 0"; then ok "AC-8-overflow ($slides slides)"; else bad "AC-8-overflow: expected $slides slides: $(printf '%s\n' "$A" | grep -E '^(audited|slide|audit:)' | tr '\n' ' ')"; fi
    if "$MDL" README.md "$DECK" >/dev/null 2>&1; then ok AC-8-lint; else bad AC-8-lint; fi
    if bash support-files/validate-protocol.sh >/dev/null 2>&1; then ok AC-8-validator; else bad AC-8-validator; fi
    if bash tests/run-all.sh >/dev/null 2>&1; then ok AC-8-suite; else bad AC-8-suite; fi
fi
exit "$fail"
```

#### Peer Review Log

- `ai/code-review-reports/2026-12-09_15-49_review-01.md`: CHANGES REQUESTED (5 Major, 1 Minor). Fixed: every assertion is now a failing check in one script; font sizes are read in every encoding with a non-zero count and a minimum; connectors are matched by class token, counted, and required to be one horizontal segment; window 3 is checked per window from the D2 source; the slide audit is gated on `overflow 0`; the follow-up ticket update is a delta.
- `ai/code-review-reports/2026-12-09_15-53_review-02.md`: CHANGES REQUESTED (4 Major). Fixed: absence checks require the target slide to exist once with content, and the heading list to be non-empty; every `<text>` must carry its own size, every font-size declaration must be a number or `px` value of at least 40 (float compare); every element outside `<marker>` with the `connection` token is counted before the three-path check; the overflow gate requires `audited <deck slide count> slides; overflow 0` and a successful audit run.
- `ai/code-review-reports/2026-12-09_16-05_review-03.md`: CHANGES REQUESTED (1 Major). Fixed: a target slide counts as present only with at least two visible dash bullets, so a speaker-note-only slide fails; verified with notes-only fixtures (fail) and single-bullet-removed fixtures (pass).
- `ai/code-review-reports/2026-12-09_16-10_review-04.md`: CHANGES REQUESTED (1 Major). Fixed at the root: `section` strips every HTML comment, including multi-line speaker notes, so bullet counts, absence checks, and triage strings see only visible content; verified with multi-line-note controls (fail) and six visible bullets plus one hidden note bullet (pass).
- `ai/code-review-reports/2026-12-09_16-14_review-05.md`: APPROVED (0 Critical, 0 Major, 0 Minor). One optional Suggestion not taken: a literal `<!--` inside a code span would hide later visible lines; no planned slide contains one.
- Implementation review `ai/code-review-reports/2026-12-09_16-29_review-06.md`: CHANGES REQUESTED (1 Major, 3 Minor, 1 Suggestion). Fixed: windows are now a fixed 297 by 510 box around 285-wide bands, so the border shows fully (verified on a 3x zoomed corner crop); band heights are recorded as an amendment in ADR-L4 with the reason; the merged triage slide restored Draft PRs and applies the 30-item cap to both commands; README and the speaker note say the rules can drop; the stale 77vh line in `ai/knowledge/slide-deck-visual-system.md` was replaced. The Suggestion moved to the follow-up ticket.
- Implementation review `ai/code-review-reports/2026-12-09_16-36_review-07.md`: CHANGES REQUESTED (2 Major, 2 Minor). Review-06 findings [resolved]. Fixed: the legend no longer lists `state` as a rule, because the recovery procedure does not reload state files (ADR-L4 amended, the AC-5 text check and the script string updated, and the check script re-run: 36 PASS); the knowledge line no longer points at a source file; it states the displayed-size rule; the triage slide says Drafts are grouped apart unless one blocks a ready PR or fixes a security hole; the knowledge file records D2 `v0.9.0`.
- Implementation review `ai/code-review-reports/2026-12-09_16-44_review-08.md`: CHANGES REQUESTED (1 Major). Review-07 findings [resolved]. Fixed: the AC-5 text check matches each legend line and title as the complete text of its element (`>text<`), so an obsolete or extended legend fails; verified with a real-SVG pass and two negative controls (legend ending in `, state`, and extra words), both failing the legend check.
- `ai/code-review-reports/2026-12-09_16-50_review-09.md`: APPROVED (0 Critical, 0 Major, 0 Minor). Implementation review closed after rounds 06 to 09; the full check script passes (36 PASS, 0 FAIL, `audited 80 slides; overflow 0`).

#### Risks and Rollback

- **Risk**: The overview slide's six bullets overflow at 2.4rem. **Mitigation**: one short line per bullet; `audit-slides.sh` gates it; trim wording if needed.
- **Risk**: A 40-unit diagram drawn at about `1614x705` displays smaller than expected inside the 84vh diagram-slide box. **Mitigation**: inspect the rendered PNG; shorten labels or tune D2 widths, never drop below 40.
- **Risk**: D2 layout changes between versions. **Mitigation**: record `d2 v0.9.0` in the visual-system knowledge; the build uses `D2_BIN`.
- **Rollback**: Work stays on the branch until the squash merge; revert the single squash commit on `master` with human approval.

#### Close Sequence

- **Repository**: `KamranAzeem/Simple-AI-Workflow` (`/home/kamran/Projects/Personal/Simple-AI-Workflow`).
- **Base ref**: `master`.
- **Merge mode**: `direct` (docs-only; no tag, no announcement, no GitHub Release per ADR-L1).
- **Baseline chore commit on `master`** (at `PROCEDURE IMPLEMENT-PLAN` `STEP-PREFLIGHT`): commit `ai/daily-checkpoints/2026-12-08.md`, `ai/daily-checkpoints/2026-12-09.md`, `ai/knowledge/slide-deck-visual-system.md`, `ai/notes/notes.md`, `ai/state/context.md`, `ai/state/next-steps.md`, `ai/state/progress.md`, `ai/issues/open/slide-deck-ordering-and-flow-improvements.md`, `ai/issues/open/readable-slide-deck-type-scale-and-diagrams.md`, and `ai/plans/slide-deck-ordering-and-flow-improvements.md`; verify a clean tree and that the committed paths match this list. The list gained `ai/daily-checkpoints/2026-12-09.md` and `ai/knowledge/slide-deck-visual-system.md` after approval because the pre-implementation checkpoint wrote them; both are record-keeping files, and no design decision changed.
- **Branch**: `docs/slide-deck-ordering-and-compaction-diagram`; move the ticket to `ai/issues/in-progress/` at branch start.
- **Ticket close and checkpoint on the branch**: implementation peer review until `APPROVED`; attach this plan under `## Implementation Plan`; replace the dated plan link with `Plan attached below.`; delete this plan file; move the ticket to `ai/issues/closed/`; update `ai/knowledge/slide-deck-visual-system.md`; mark the `ai/notes/notes.md` item Processed; run `PROCEDURE WRITE-CHECKPOINT`; commit on the branch.
- **Terminal gate and ship**: confirm the branch is at least one commit ahead of `master` and the tree is clean; squash-merge to `master`; delete the branch; push `master` to `origin`; rerun the check script on `master` and confirm exit `0`.
- **Evidence at close**: the check script output (every line `PASS`, exit `0`), the red-first run (exit non-zero), the rendered compaction slide PNG inspected, implementation review `APPROVED`, and clean post-merge `master`.
