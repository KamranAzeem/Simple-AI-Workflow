Reported: 2026-12-12
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: P3
Size: S
Label:
URL:
Blocked by:
Summary: Run build-slides-html.sh only when the user asks for it

Description:

User note (2026-12-12): `support-files/build-slides-html.sh` must run only on request, not automatically after every issue closure.

What forces it today:

- `ai/policies/ai-policy-presentation.md:57`: "Rebuild the deck after a content or diagram change."
- `tests/test-docs-audit.sh:128`: rebuilds the HTML into a temp file and fails when it differs from `docs/slides/simple-ai-workflow-slides.html`, so any deck edit without a rebuild breaks `tests/run-all.sh`.
- `ai/knowledge/slide-deck-visual-system.md:43` describes that sync check.

Proposed change:

- Change the policy rule to rebuild the HTML deck only when the user asks.
- Remove the HTML sync check from `tests/test-docs-audit.sh`; keep the audit judge and collector fixtures.
- Update the knowledge line and `ai-policy-meta.md` / `release-practices.md` if they imply a rebuild.

Acceptance criteria:

- A deck `.md` edit without a rebuild passes `tests/run-all.sh`.
- No policy or procedure tells the AI to run `build-slides-html.sh` without a user request.

2026-12-14: Grilled in one round. Decisions: the AI never rebuilds the HTML deck by itself after an edit, and rebuilds when the user asks to build, render, audit, or review it (the render and the audit read the built HTML); the fresh-build check is removed from `tests/test-docs-audit.sh` and the other slide checks stay; the knowledge line and the validation doc line that name the rebuild sync are updated; `ai-policy-meta.md` and `release-practices.md` contain no rebuild instruction, so nothing changes there; no release; Severity P3, Size S. Known limit: the committed HTML can be stale until the user asks for a rebuild.

2026-12-14: Plan written (size S, no release, no Windows run). Plan attached below. Plan review: round 1 CHANGES REQUESTED (review-76), round 2 APPROVED (review-77); implementation review round 1 APPROVED (review-78).

2026-12-14: Implemented on `feature/rebuild-slide-html-only-on-request` (no release, no Windows run). `ai-policy-presentation.md` now rebuilds the HTML deck only when the user asks to build, render, audit, or review it, and its `## Review` section runs only on such a request, rebuilds first, and names the gate (`audit-slides.sh`). The fresh-build assertion is removed from `tests/test-docs-audit.sh`; the other slide checks and the builder fixtures stay. The knowledge line, the validation doc line, and one ADR entry are updated. A deck edit without a rebuild failed the slide test before the change and passes after (checked in a temp copy, real deck untouched). Suite 34 of 34, validator passes.

## Implementation Plan

# Plan: Rebuild the HTML slide deck only when the user asks

Max review rounds: 3

## Goal

The AI never rebuilds the HTML slide deck by itself after editing the Markdown deck or a diagram. It rebuilds when the user asks to build, render, audit, or review the deck. No test compares the committed HTML with a fresh build, so a deck edit without a rebuild passes `bash tests/run-all.sh`.

## Evidence

Files read in full this session (line counts): the ticket (34 with the dated entries), `ai/policies/ai-policy-presentation.md` (88), `ai/knowledge/slide-deck-visual-system.md` (55), and `ai/policies/ai-policy-issue-management.md`, `ai/policies/ai-policy-thinking-modes.md`, and `ai/policies/ai-policy-codebase-examination.md` (loaded earlier in the session). `tests/test-docs-audit.sh` (810 lines) was read in part: lines 1 to 160, which hold the header, the helpers, the manifest and asset checks, the build-script and template assertions, and the fresh-build check; lines 160 to 810 were searched for `build-slides-html` and `PREVIEW`, not read. `docs/protocol-validation-system.md` lines 38 to 42 and `support-files/audit-slides.sh` and `support-files/render-slides-preview.sh` (the lines that name the HTML page) were read in part.

Reference search (live files, history excluded) for `build-slides-html`, `slides-html`, `Rebuild the deck`, `Run the build`, `ai-policy-presentation`, and `presentation standards`:

- `ai/policies/ai-policy-presentation.md` holds the rule: `## Source of Truth` says "Rebuild the deck after a content or diagram change." and `## Review` says "Run the static guard. Run the build. Run the render. Run the full gate once before the commit."
- `tests/test-docs-audit.sh` calls `build-slides-html.sh` at line 128 (the fresh-build check, lines 127 to 133) and at lines 472, 586, 619, 631, and 656. The later calls build temp fixture decks with `DECK_FILE` and test the builder itself, so they stay.
- `ai/knowledge/slide-deck-visual-system.md` line 43 and `docs/protocol-validation-system.md` line 40 each name "the HTML rebuild sync".
- No test, validator, procedure, `AGENTS.md`, or the common policy names `ai-policy-presentation.md` or pins its wording. `ai/policies/ai-policy-meta.md` and `ai/knowledge/release-practices.md` contain no rebuild instruction, so the ticket's "update them if they imply a rebuild" step has nothing to change.

Confirmed facts:

- `support-files/audit-slides.sh` and `support-files/render-slides-preview.sh` read `docs/slides/simple-ai-workflow-slides.html`, not the Markdown. A review or a render of an edited deck without a rebuild inspects an old deck, so a request to review, render, or audit includes a fresh build (decision 1).
- The committed HTML matches a fresh build today: `bash tests/test-docs-audit.sh` passes in about 13 seconds. Removing the check hides no existing drift.
- The repository is 1.7 MB under `docs/`, so an acceptance check can copy `tests/`, `support-files/`, and `docs/` to a temp directory and edit the copy of the deck, leaving the real deck untouched.
- The ticket does not edit slides. The user's hold on slide edits does not block it.

Rules in `ai-customization.md`:

- Merge mode `direct`: applies.
- Docs-only definition: does not apply, because the change edits a policy and a test.
- Review cap of 3 rounds: applies; the scope is not `tests/` only.
- PowerShell and Windows checks: do not apply, because no `.ps1` file changes; `win11` stays off.
- Checkpoint checker rule: applies at the implementation checkpoint.
- Required compliance (soc2, iso-27001): no data, access, or logging change.

Freshness check on `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md`: changed (commits dated 2026-12-14 touch mapped paths). The check is advisory. The map was used only as an index; every fact above comes from the live files.

Open questions: none.

Closing impact read on the draft (every file the Deltas change): the policy is not named by any test, validator, procedure, or the common policy; the three other files name only the rebuild sync, and each is a delta; the decision record of 2026-11-26 says the Markdown deck "generates" the HTML, which stays true, and no earlier entry mandates a rebuild after an edit; no release means no announcement sibling applies. Each acceptance criterion below can fail today. The read found no contradiction and no missed required update.

## Depth

Size S (set by the user), P3. Context plus acceptance criteria, no HLD or LLD. Plan review is required because the change edits a policy.

## Context

The user's note of 2026-12-12 says the HTML deck must be built only on request, not after every issue closure. Two things force the rebuild today: one policy line, and the test that fails when the committed HTML differs from a fresh build.

## Decisions (ADR)

The grilling settled six decisions:

1. The AI edits the Markdown deck and diagrams and never rebuilds by itself. It rebuilds when the user asks to build, render, audit, or review the deck, because those steps read the built HTML.
2. The fresh-build check is removed from `tests/test-docs-audit.sh`. The other slide checks and the builder fixtures stay.
3. No release and no tag.
4. Severity P3 and Size S.
5. The knowledge line and the validation doc line that name the rebuild sync are updated.
6. A decision record entry is added, because the change modifies a protocol rule.

New ADR entry: "2026-12-14: The HTML slide deck is rebuilt only when the user asks, and no test compares it with a fresh build". Terse Decision, Context, and Consequences. It is appended as the last heading and the last `ADR-INDEX` line.

Known limit, stated for the user: the committed HTML can be out of date until the user asks for a rebuild.

## Deltas

1. `ai/policies/ai-policy-presentation.md`:
   - In `## Source of Truth`, replace "Rebuild the deck after a content or diagram change." with "Rebuild the HTML deck only when the user asks to build, render, audit, or review it."
   - In `## Review`, rewrite the first four bullets as: "Run the steps in this section only when the user asks to build, render, audit, or review the deck." / "Run the static guard." / "Rebuild the HTML deck." / "Run the render." / "Run the full gate once, with `bash support-files/audit-slides.sh`, after the rebuild." The rest of the section stays. This removes the bare "Run the build." bullet and names the gate, so the section no longer contradicts the new rule, and `bash tests/run-all.sh` stays owned by the meta policy. One sentence per bullet, imperative, no banned words.
2. `tests/test-docs-audit.sh`: delete lines 127 to 133 (the `build_tmp` block with its pass and fail cases), and in the header comment remove "the HTML deck build" from the first sentence. Keep the `present "$PREVIEW" ...` assertions, the builder-script and template assertions, and every fixture build.
3. `ai/knowledge/slide-deck-visual-system.md` line 43: remove "the HTML rebuild sync," from the list of what the fixture checks.
4. `docs/protocol-validation-system.md` line 40: remove "HTML rebuild sync," from the list for the slide audit fixture.
5. `design-docs/protocol-decisions.md`: append the ADR heading and its `ADR-INDEX` line.
6. Ticket: Severity P3, Size S; dated entries for the grilling, the plan, and the implementation.

## Acceptance Criteria

1. The policy no longer tells the AI to rebuild after an edit and states the on-request rule once in each of the two sections. Proved by these structural checks on `ai/policies/ai-policy-presentation.md`, where `section` prints one `##` section:
   - `grep -c 'Rebuild the deck after a content or diagram change'` on the file returns 0 (1 today).
   - `section 'Source of Truth' | grep -c 'only when the user asks'` returns 1 (0 today), and the same for `section 'Review'` returns 1 (0 today).
   - `section 'Review' | grep -c '^- Run the build\.$'` returns 0 (1 today), and `section 'Review' | grep -c 'audit-slides.sh'` returns 1 (0 today).
   - The authoring validator passes on the changed policy, and the implementation review reads the two edited sections for contradictions. The section printer is `awk '/^## NAME$/{on=1;next} /^## /{on=0} on'`.
2. A deck edit without a rebuild passes the slide test. Proved by copying `tests/`, `support-files/`, and `docs/` to a temp directory, appending a line to the copy's `docs/simple-ai-workflow-slides.md`, and running the copy's `bash tests/test-docs-audit.sh`. It exits 1 with "the HTML deck does not match a fresh build" today and exits 0 after the change.
3. The fresh-build check is gone and the other slide checks still pass. Proved by `grep -c 'fresh build' tests/test-docs-audit.sh` returning 0 (2 today) and `bash tests/test-docs-audit.sh` exiting 0 on the repository.
4. The knowledge file and the validation doc no longer name the rebuild sync. Proved by `grep -c 'HTML rebuild sync' ai/knowledge/slide-deck-visual-system.md docs/protocol-validation-system.md` returning 0 for both files (1 each today).
5. The ADR entry and its index line exist and the index is in sync. Proved by `grep -c '^## 2026-12-14: The HTML slide deck is rebuilt only when' design-docs/protocol-decisions.md` returning 1 (0 today) and `bash tests/test-docs-links.sh`.
6. Nothing else regresses. Proved by `bash tests/run-all.sh`, `bash support-files/validate-protocol.sh`, and `markdownlint-cli2` on the changed Markdown files.

## Verification

- Run the slide test alone while iterating, then the full suite and the validator once after the work converges.
- Run `support-files/validate-policy-authoring.sh` on `ai/policies/ai-policy-presentation.md`.
- Results: the criterion 1 checks return 0, 1, 1, 0, and 1 (they returned 1, 0, 0, 1, and 0 before the work). In a temp copy with an edited deck, `tests/test-docs-audit.sh` exited 1 with "the HTML deck does not match a fresh build" before the work and exits 0 after; it also passes on the repository. `fresh build` appears 0 times in the test (2 before), and `HTML rebuild sync` appears 0 times in the knowledge file and the validation doc (1 each before). The ADR heading exists, `bash tests/test-docs-links.sh` passes, `bash tests/run-all.sh` passes 34 of 34, `support-files/validate-protocol.sh` passes, `validate-policy-authoring.sh` passes on the presentation policy, `shellcheck` on the test reports nothing, and `markdownlint-cli2` reports 0 issues.

## Peer Review Log

Plan review required (the plan edits a policy). Round 1 of 3: CHANGES REQUESTED (review-76; 0 Critical, 2 Major, 1 Minor). Fixed: the `## Review` rewrite now removes the bare "Run the build." bullet and names the gate (`audit-slides.sh`), so the section cannot contradict the new rule and `run-all.sh` stays with the meta policy; criterion 1 now uses section-scoped checks that fail today; Evidence says which parts of the test file were searched and not read. Round 2 of 3: APPROVED (review-77; 0 Critical, 0 Major, 2 Minor). The line-count note is fixed; the optional wording suggestion on the lead bullet is not taken, because the bullet works as intended.

Implementation review: round 1 APPROVED (review-78; 0 Critical, 0 Major, 2 Minor). The ADR now says "extends" instead of "amends"; the "HTML build" wording in the test's PASSED line stays, because the builder fixtures remain.

## Risks and Rollback

- The committed HTML can be stale until the user asks for a rebuild. A published deck can lag the Markdown. This is the trade the user chose.
- A review or render requested after an edit always includes a rebuild, so the gate never inspects an old deck by accident.
- The decision store is already over its 50 KB target (74 KB). The new entry adds about 1 KB; the trim ticket owns that overage.
- Rollback: revert the squash commit. No release, tag, or script change, so nothing ships to users.

## Close Sequence

- Repo: Simple-AI-Workflow, base ref `master`, merge mode `direct` (squash).
- Branch: `feature/rebuild-slide-html-only-on-request`, opened at implementation with the dirty `ai/` paths in place.
- Ticket: `ai/issues/open/build-slides-html-only-on-user-request.md`, moved to `closed/` with this plan attached.
- Release: none, no tag.
- Evidence: suite and validator results, the stale-deck check in a temp copy, and the implementation review.
- Windows VM: not used; `win11` stays off.
