Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Narrow the review gate to Critical and Major findings and review a plan only when the change needs it

Description:

Problem: every Critical, Major, and Minor finding blocks approval, and findings from the whole reviewed file count. Small touches turn into multi-round loops over wording and old style nits, and every plan gets a plan review.

Parent: `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14). Ship after `ai/issues/open/read-live-files-before-grilling-and-before-the-plan.md`, because narrowing the gate lowers review strictness and that ticket replaces it with earlier reading.

Decisions (settled in grilling):

- Severity: Critical means security or data loss. Major means a contradiction, a rule nothing can verify, a missed required update, or a test that would break. Only Critical and Major block, and only inside the changed lines or the ticket scope.
- Minor findings and findings in untouched lines are non-blocking notes in the report. The author may fix them. No ticket is filed automatically.
- Security and compliance findings stay blocking until fixed or waived by the user.
- Plan review runs for any `AGENTS.md`, policy, or procedure change, and for L/XL and architectural work. It does not run for S/M non-protocol work or docs-only changes. This repo gets little saving, because nearly every change here is a protocol change.
- Implementation peer review stays mandatory for all non-docs S, M, L, and XL work.
- Acceptance criteria on policy or procedure text are proved by an existing structural check, a new structural check, or the implementation review. A behavioral assertion stays required only when the change touches a script, a validator, or a test. This removes "Static policy text may assert exact clauses" from `ai-policy-issue-management.md`; `ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md` also targets that sentence, so whichever ships first removes it and the other drops that item.
- The 3-round loop cap, the stuck report, and the reference search only on a changed name or path stay as shipped.

Decisions settled in grilling, round 5 (2026-12-14):

- Major also covers a defect that makes the change fail its purpose, such as a logic error, a broken caller, or a broken build or release gate. A broken core build or release gate moves from Critical to Major, and "broken core functionality" leaves the Critical definition.
- A plan that gets no plan review (S or M, not a protocol change, not architectural) is not implementable until the user approves it. The AI says at the end of planning that the plan is ready and unreviewed and asks for the approval; the approval is recorded in the plan's Peer Review Log, and `implement-plan.md` accepts either an APPROVED plan review or that recorded approval.
- Architectural means a change to a boundary between components, a public interface, a data model, or infrastructure. The AI proposes the call and the user confirms it. A plan review runs for L and XL, for protocol changes, and for architectural changes. The AI estimate is the size when `Size` is `Human-to-decide`.
- Security and compliance findings block even in untouched lines of a file the review reads, until fixed or waived by the user. Every other finding outside the changed lines and the ticket scope is a non-blocking note.
- Every caller of the gate inherits the narrower gate: repair knowledge files, repair user settings, create handoff, design docs, refactoring, issue management, and the plan and implementation reviews. The code-review policy stays the only owner.
- Evidence (judgment from a parse of review reports since 2026-12-07): 170 reports, 31 Critical, 418 Major, 60 Minor findings, and 10 reports with Minor findings only. Making Minor non-blocking saves little; the narrow Major list does the work. The "after" numbers can only be measured after the change has been used for a while.
- Plan deltas to carry: the plan-template paragraph, the sentence pins in `tests/test-issue-policy.sh`, `manage-issues.md` `STEP-PLAN` and `STEP-REVIEW-PLAN`, `implement-plan.md` `STEP-PREFLIGHT`, `docs/workflow-guide.md` sections 12 and 16, an ADR that amends the 2026-11-25 and 2026-10-28 decisions, and a note in `review-all-tests-for-fixed-phrases-and-keep-them-structural.md` that this ticket removed the "Static policy text may assert exact clauses" sentence.

Acceptance criteria:

- `ai-policy-code-review.md` defines the four severities with the named Critical and Major cases and states which findings block.
- `ai-policy-issue-management.md` states when a plan needs plan review and the acceptance-criteria rule above.
- A sample of recent review reports in `ai/code-review-reports/` shows how many findings would no longer block, recorded in the ticket before and after.
- Any new check tests structure, not prose.
- `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

Related: `ai/policies/ai-policy-code-review.md`, `ai/policies/ai-policy-issue-management.md`, `ai/procedures/run-peer-review.md`, `ai/procedures/implement-plan.md`, `tests/test-issue-policy.sh`, `tests/test-peer-review-policy.sh`.

---
2026-12-14
Plan written: `ai/plans/narrow-the-review-gate-and-scope-plan-review.md` (size M, protocol-rule change, MINOR release `v7.27.0`). It carries the round 5 decisions and one more from planning: the closing impact read still runs for every plan, reviewed or not.

---
2026-12-14
Plan attached below. It was size M, a protocol-rule change, released as MINOR `v7.27.0`. The plan review ended APPROVED after the user restarted the round count once (reports 52 to 55). The implementation review ended APPROVED in round 1 (report 56) with two Minor notes that were fixed anyway; the validator passed 8/8 and the suite 42/42.

Review-gate baseline (before): across 170 review reports written since 2026-12-07 there were 31 Critical, 418 Major, and 60 Minor findings, and 10 reports had Minor findings only (judgment from a parse of the finding lines; 77 reports had no parsed finding). The "after" numbers are a follow-up: compare findings per report and rounds to approval after the change has been used for a while.

## Implementation Plan

# Plan: Narrow the review gate to Critical and Major findings and review a plan only when the change needs it

Max review rounds: 3

## Goal

Block approval only on Critical and Major findings that sit in the changed lines or the ticket scope (a security or compliance finding blocks anywhere in a file the review reads), and run a plan review only for protocol changes, `L` and `XL` tickets, and architectural changes. A plan with no plan review waits for the user's approval. Acceptance criteria on protocol text are proved by a structural check or the implementation review. Ticket: `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md` (size M, protocol-rule change, MINOR release `v7.27.0`).

## Evidence

Files read in full this session (line counts): the ticket (45 before the plan note was appended) and its parent, `review-all-tests-for-fixed-phrases-and-keep-them-structural.md` (32), `ai-policy-code-review.md` (183), `ai-policy-issue-management.md` (183), `ai-policy-codebase-examination.md` (171), `ai-policy-thinking-modes.md` (86), `ai-policy-common.md` (719), `ai-policy-meta.md` (218), `ai-policy-design-docs.md` (172), `manage-issues.md` (18), `implement-plan.md` (13), `create-handoff.md` (14), `run-peer-review.md` (14), `tests/test-issue-policy.sh` (340), `tests/test-peer-review-policy.sh` (221), `docs/workflow-guide.md` (698), `docs/codebase-examination-guide.md` (132), `protocol-decisions.md` (813), `release-practices.md` (76), `docs/announcements/v7.26.0.md` (11), `ai-customization.md` (69).

Map: `codebase-skeleton-map-simple-ai-workflow.md` is `Last examined: 2026-12-14`. The freshness check reports changed (commits `3a65b25` and `ec6d242` touched mapped paths after that date). The map was used only as an index, and the user did not ask for a rebuild.

Measured (judgment from a parse of the `- [ ]` finding lines in `ai/code-review-reports/` since 2026-12-07): 170 reports, 31 Critical, 418 Major, and 60 Minor findings, and 10 reports with Minor findings only (77 reports had no parsed finding). Making Minor non-blocking therefore saves little. The narrow Major list does the work. The "after" numbers can only be measured after the change has been used for a while.

Findings of record:

- The gate lives in `ai-policy-code-review.md` (`## Severity Classifications`, `### Blocking Review Gate`, and the Correctness dimension, which classifies a broken core build or release gate as Critical). Nine other files cite the gate by name (`manage-issues.md`, `implement-plan.md`, `create-handoff.md`, `repair-knowledge-files.md`, `repair-user-settings.md`, `ai-policy-design-docs.md`, `ai-policy-knowledge-repair.md`, `ai-policy-user-settings.md`, `ai-policy-refactoring-and-upgrading.md`). They inherit the change (D7). The lines that say "fix every finding" or "resolve every finding" under the gate need the word "blocking": the three procedures, `ai-policy-user-settings.md` line 98, `ai-policy-knowledge-repair.md` line 147, `ai-policy-design-docs.md` line 49, and `docs/workflow-guide.md` line 391 (D7).
- Required updates found by the closing impact read: `manage-issues.md` `STEP-PLAN` says "at least one behavioral assertion per acceptance criterion" and `STEP-REVIEW-PLAN` reviews every plan; `implement-plan.md` `STEP-PREFLIGHT` says "Require an `APPROVED` plan"; `ai-policy-issue-management.md` says to review every plan, to announce the plan ready only after `APPROVED`, and to implement only a plan that passed the gate; `docs/workflow-guide.md` lines 287 to 295 and 427 restate the severities, the all-blocking rule, and the plan rules, and line 505 (section 19) says the closing read runs "before the plan review"; `docs/codebase-examination-guide.md` item 4 says "Before the first plan review"; `ai-policy-codebase-examination.md` `## Evidence Read` and `ai-policy-issue-management.md` `### Evidence Reads` run the closing impact read "before the first review".
- `tests/test-issue-policy.sh` pins four sentences of the old plan-template paragraph (lines 162 to 165). They must go. It also forbids the phrases "Critical and Major finding", "Critical or Major finding", "Fix every Critical finding.", and "Fix every Major finding." in the issue policy and three procedures, so the new text avoids them. `tests/test-peer-review-policy.sh` checks only headings, tokens, and the `Loop Cap` pointer on each looping step.
- `manage-issues.md` has six steps and a test pins their names, so the unreviewed-plan approval goes into `STEP-REVIEW-PLAN` and adds no step.
- `ai-policy-meta.md` says "the approved plan" in four places (lines 41, 50, 51, 57). It stays correct for a plan approved by the user, so it needs no edit.
- The parent ticket decided on 2026-12-14 that plans without plan review skip the closing impact read. The shipped text says the read runs for every plan. The user chose on 2026-12-14 to keep the shipped rule (D6).
- Three earlier ADR entries are amended: 2026-11-25 "The code-review policy owns the uniform blocking gate", 2026-11-25 "The deferred plan-quality rules land" (the assertion floor), and 2026-10-28 "Plans carry evidence and automatic peer review" (`APPROVED` before implementation). `protocol-decisions.md` is about 64 KB, over its 50 KB soft target; archiving is out of scope.
- No boot-loaded protocol file changes: `AGENTS.md`, `ai-policy-common.md`, `ai-policy-meta.md`, and `load-context.md` stay untouched. The code-review and issue-management policies load on demand.
- Out of scope by decision: the docs-only light path and the baseline commit (sibling tickets), and the slides (standing instruction). No end-user PowerShell script changes, so no `win11` check applies.
- Customization rules that apply: policy and procedure authoring, the 3-round cap and targeted re-verification, and the checkpoint checker after the checkpoint. The Windows rule and the checker-mutant rule do not apply.
- Closing impact read on this draft: `docs/announcements/v7.27.0.md` and the tag `v7.27.0` do not exist (the latest tag is `v7.26.0`). The reference search for "reviewed-file scope", "behavioral assertion", "Every Critical, Major, and Minor", and "APPROVED" in live files lists exactly the files in the Deltas, plus history (announcements, closed tickets, review reports, diaries) that stays. Each acceptance criterion below can fail: the `grep -c` checks fail while the old text remains, and the `awk` order checks fail when a label is missing or moved.

## Depth

Context plus acceptance criteria (size `M`). No HLD or LLD.

## Context

The ticket was grilled on 2026-12-14 (rounds 1 to 5) and its decisions are settled in the ticket. This plan carries them and does not reopen them. The v7.26.0 rule applies: the plan adds no rule for a remote edge case.

## Decisions (ADR)

- D1: Severities in `ai-policy-code-review.md`. Critical: security vulnerability or data loss risk. Major: a contradiction, a rule nothing can verify, a missed required update, a test that would break, or a defect that makes the change fail its purpose (a logic error, a broken caller, or a broken build or release gate). Minor: a non-blocking note for style, naming, minor duplication, and any finding that fits no Critical or Major case. Suggestion stays optional. The Correctness dimension classifies a broken build or release gate, CI config, or selector as Major, so "broken core functionality" and the Critical build gate leave the policy.
- D2: `### Blocking Review Gate` is rewritten. Critical and Major findings block; Minor findings and Suggestions are notes the author may fix, and no ticket is filed automatically. Only two scopes remain: the diff scope (the changed lines) and the ticket scope (the behaviors named in the ticket). The reviewed-file scope and its defer-to-a-ticket rule are removed. A Critical or Major finding inside either scope blocks approval; outside both it is a note, except a security or compliance finding (D3). The no-cap, no-demotion, read-only, false-positive, waiver, and later-round-note rules stay, with "every finding" becoming "every blocking finding"; the later-round note rule for unchanged text also exempts a security or compliance finding.
- D3: A security or compliance finding stays classified as Critical or Major, and it blocks approval anywhere in a file the review reads, until fixed or waived by the user. A compliance finding is a Major finding unless it is also a security or data loss case.
- D4: Plan review runs automatically when the plan changes `AGENTS.md`, a policy, or a procedure, when the ticket is `L` or `XL`, or when the change is architectural. An architectural change alters a boundary between components, a public interface, a data model, or infrastructure; the AI proposes the call and the user confirms it. The size follows the rule in `### Evidence Reads` of `ai-policy-issue-management.md`. Any other plan gets no plan review.
- D5: A plan with no plan review is not implementable until the user approves it. At the end of planning the AI records "plan review not required" with the reason in the Peer Review Log, says the plan is ready and unreviewed, and asks for the approval; the approval is recorded in the log. `implement-plan.md` accepts either an `APPROVED` plan review or that recorded approval. `STEP-REVIEW-PLAN` carries this, so `manage-issues.md` keeps its six steps.
- D6: The closing impact read still runs for every plan, reviewed or not. It runs on the draft plan before the first plan review or the user's approval.
- D7: Every caller of the gate inherits D1 to D3 with no per-caller variant. Each line that tells the author to fix or resolve "every finding" under the gate says "every blocking finding": `manage-issues.md` `STEP-REVIEW-PLAN`, `implement-plan.md` `STEP-REVIEW`, `create-handoff.md` `STEP-REVIEW-HANDOFF`, `ai-policy-user-settings.md`, `ai-policy-knowledge-repair.md`, `ai-policy-design-docs.md` (the document-chain review), and the matching sentence in `docs/workflow-guide.md` section 15.
- D8: The `### Plan Template` paragraph becomes bullets: each acceptance criterion names how it is proved; a criterion on text in `AGENTS.md`, a policy, or a procedure is proved by an existing structural check, a new structural check, or the implementation review; a criterion on a script, a validator, or a test is proved by an executable check that fails when the behavior is absent or wrong; a structural check tests a heading, its order, or a token inside its section. The sentence "Static policy text may assert exact clauses" goes. `STEP-PLAN` says each criterion names how it is proved.
- D9: Tests. Remove the four sentence pins at `tests/test-issue-policy.sh` lines 162 to 165 and add none. No new test script and no check of the words of a rule (2026-12-12 ADR). The implementation review judges the content of D1 to D5 and D8.
- D10: `review-all-tests-for-fixed-phrases-and-keep-them-structural.md` drops its open item on the "Static policy text may assert exact clauses" rule, and its Context line says that this ticket removed the sentence from `ai-policy-issue-management.md` and the plan-template pins from `tests/test-issue-policy.sh`, because this change removes them.
- D11: One ADR entry, "The review gate blocks on Critical and Major findings, and plan review is proportional", records D1 to D8 and amends the three entries named above. `v7.27.0`, MINOR. No end-user sync is needed.
- D12: The closed ticket's close note records the "before" numbers of the Evidence section under the label "Review-gate baseline (before)", above the `## Implementation Plan` heading. The "after" measurement is a follow-up item in `next-steps.md`, written at the checkpoint.
- D13: Final wording is set at implementation within these limits: one sentence per bullet, imperative mood, one action per bullet, no banned word, a defined term with a default action for every judgment rule, and no text that the `test-issue-policy.sh` absent checks forbid.

## Deltas

- `ai/policies/ai-policy-code-review.md`: rewrite `## Severity Classifications` and `### Blocking Review Gate` (D1 to D3), and the Correctness line that classifies the build gate (D1). Nothing else changes.
- `ai/policies/ai-policy-issue-management.md`: rewrite the plan-review and plan-ready bullets in `### Plan` (D4, D5), rewrite the paragraph under `### Plan Template` as bullets (D8), and change "before the first plan review" in `### Evidence Reads` to "before the first plan review or the user's approval" (D6).
- `ai/policies/ai-policy-codebase-examination.md`: in `## Evidence Read`, change "before the first review of every plan" to include "or the user's approval" (D6).
- `ai/procedures/manage-issues.md`: edit `STEP-PLAN` (D8) and `STEP-REVIEW-PLAN` (D4, D5, D7). Add no step. Keep the `Loop Cap` pointer on the `STEP-REVIEW-PLAN` line.
- `ai/procedures/implement-plan.md`: edit `STEP-PREFLIGHT` (D5) and `STEP-REVIEW` (D7).
- `ai/procedures/create-handoff.md`: edit `STEP-REVIEW-HANDOFF` (D7).
- `ai/policies/ai-policy-user-settings.md`, `ai/policies/ai-policy-knowledge-repair.md`, `ai/policies/ai-policy-design-docs.md`: change "every finding" to "every blocking finding" in the one line each (D7). Nothing else changes.
- `tests/test-issue-policy.sh`: remove the four pins (D9).
- `docs/workflow-guide.md`: rewrite the severity lines and the all-blocking sentence in section 12, the sentence on resolving every finding in section 15, the plan sentences in section 16, and the closing-read sentence in section 19 (D1 to D8, D6).
- `docs/codebase-examination-guide.md`: item 4 (D6).
- `ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md`: drop the open item and update the Context line (D10).
- The closed ticket `narrow-the-review-gate-and-scope-plan-review.md`: a close note with the "before" numbers (D12), written at the ticket close.
- `design-docs/protocol-decisions.md`: add the entry as the last heading and its `ADR-INDEX` line as the last index line (D11).
- `README.md`: update the banner to `v7.27.0`.
- `docs/announcements/v7.27.0.md`: new, drafted in a temp file and written only after the user approves the text.
- Order: load `protocol-decisions.md` in full, code-review policy, issue-management policy and examination policy, procedures, test, docs, related ticket, ADR, announcement and banner. Run the changed file's own check after each group.

## Acceptance Criteria

- AC1 (severities): the four severities are defined and the old build-gate rule is gone. Assertion: an `awk` range over `## Severity Classifications` finds the lines starting `- **Critical**`, `- **Major**`, `- **Minor**`, and `- **Suggestion**` in that order; `grep -c 'broken core' ai/policies/ai-policy-code-review.md` prints `0`; `bash support-files/validate-policy-authoring.sh` exits 0 on the policy; `bash tests/test-peer-review-policy.sh` exits 0. The content of the Critical and Major cases is judged by the implementation review against D1.
- AC2 (gate): the gate blocks on Critical and Major findings in two scopes. Assertion: `grep -c 'reviewed-file scope' ai/policies/ai-policy-code-review.md` prints `0`; `grep -c 'Treat every Critical, Major, and Minor' ai/policies/ai-policy-code-review.md` prints `0`; the `### Blocking Review Gate` heading is still present (the existing anchor in `test-peer-review-policy.sh` passes); an `awk` range over `### Blocking Review Gate` finds both `security` and `compliance`. The security and compliance rule (D3), the note rule, and the exemption in the later-round rule are judged by the implementation review against D2 and D3.
- AC3 (proportional plan review): the issue policy says which plans get a review and defines architectural. Assertion: `grep -c 'on every plan automatically' ai/policies/ai-policy-issue-management.md` prints `0`; an `awk` range over `### Plan` finds the word `architectural` and the phrase `plan review not required`; the authoring validator exits 0 on the policy.
- AC4 (unreviewed plan): an unreviewed plan needs the user's approval, and the procedures accept it. Assertion: `grep -c 'Peer Review Log' ai/procedures/implement-plan.md` prints at least `1`; an `awk` range over `### Plan` in the issue policy finds the phrase `plan review not required`; the `STEP-REVIEW-PLAN` line of `manage-issues.md` still contains `Loop Cap`; `bash tests/test-issue-policy.sh` exits 0 (it keeps the six step names of `manage-issues.md`); `bash tests/test-peer-review-policy.sh` exits 0 (it keeps the `Loop Cap` pointers).
- AC5 (callers): every "fix or resolve every finding" line says "blocking". Assertion: `grep -c 'every finding' ai/procedures/manage-issues.md ai/procedures/implement-plan.md ai/procedures/create-handoff.md ai/policies/ai-policy-user-settings.md ai/policies/ai-policy-knowledge-repair.md ai/policies/ai-policy-design-docs.md docs/workflow-guide.md` prints `0` for each file; the `absent` checks and the `blocking review gate` token checks of `test-issue-policy.sh` still pass.
- AC6 (plan template): the acceptance-proof rule replaces the assertion floor. Assertion: `grep -c 'at least one behavioral assertion' ai/policies/ai-policy-issue-management.md ai/procedures/manage-issues.md docs/workflow-guide.md` prints `0` for each file; `grep -c 'Static policy text may assert' ai/policies/ai-policy-issue-management.md` prints `0`; the `### Plan Template` heading and the eleven template headings still exist (the existing `line` checks in `test-issue-policy.sh` pass).
- AC7 (tests): only the four pins are removed. Assertion: `git diff master -- tests/test-issue-policy.sh` shows four removed lines (162 to 165 of the old file) and no added line, and `bash tests/test-issue-policy.sh` exits 0.
- AC8 (closing read wording): the closing impact read covers the user's approval. Assertion: `grep -c "or the user's approval" ai/policies/ai-policy-codebase-examination.md ai/policies/ai-policy-issue-management.md docs/codebase-examination-guide.md docs/workflow-guide.md` prints at least `1` for each file; `bash tests/test-codebase-examination.sh` exits 0.
- AC9 (docs): the guide states the new gate and plan rules. Assertion: `grep -c 'Every Critical, Major, and Minor finding blocks approval' docs/workflow-guide.md` prints `0`; `grep -c 'blocks commit (security, data loss, broken functionality' docs/workflow-guide.md` prints `0`; `markdownlint-cli2` reports 0 issues on every changed and new markdown file; `bash tests/test-docs-links.sh` exits 0 including the banner link.
- AC10 (related ticket): the other ticket drops the item and stays accurate. Assertion: `grep -c 'Whether to change the "Static policy text' ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md` prints `0`; `grep -c 'still says "Static policy text' ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md` prints `0`; `grep -c 'plan-template assertion sentences in' ai/issues/open/review-all-tests-for-fixed-phrases-and-keep-them-structural.md` prints `0`; the file still lints clean.
- AC11 (ADR): the entry and its index line exist and the index stays in sync. Assertion: the new title appears exactly twice in `protocol-decisions.md`, and `bash tests/test-docs-links.sh` exits 0.
- AC12 (scope and boot cost): nothing outside the Deltas changed and no boot-loaded file changed. Assertion: the branch diff against `master`, minus the closed ticket, the deleted plan file, the checkpoint files, and the state files, lists only the files named in the Deltas; it names none of `AGENTS.md`, `ai-policy-common.md`, `ai-policy-meta.md`, and `load-context.md`.
- AC13 (nothing else broke): `bash support-files/validate-protocol.sh` passes 8/8, and `bash tests/run-all.sh` passes every script.
- AC14 (before numbers): the closed ticket records the measured "before" numbers. Assertion: `awk '/^## Implementation Plan/{exit} /Review-gate baseline/{n++} END{print n+0}' ai/issues/closed/narrow-the-review-gate-and-scope-plan-review.md` prints at least `1` after the ticket close.

## Verification

- After each delta group, run `validate-policy-authoring.sh` on the changed policy or procedure and the matching test script.
- Scenario walk-through in the implementation review: a size `S` script fix (no plan review, the user's approval, then implementation), a protocol change (plan review runs), an architectural `M` ticket (the user confirms the call), a security finding in an untouched line (blocks), and a Minor finding (a note).
- Once the fixes converge, before the commit: `bash support-files/validate-protocol.sh`, `markdownlint-cli2` on changed and new markdown, `shellcheck` on the edited test script, and one `bash tests/run-all.sh`.
- After the checkpoint and before the commit: `bash tests/test-write-checkpoint-artifacts.sh --live --expect-checkpoint`.
- After the merge: `bash support-files/validate-protocol.sh` only, as the release checklist requires.
- Linux only. No Windows check: no end-user PowerShell script changes.

## Peer Review Log

- Round 1 of 3: CHANGES REQUESTED, 0 Critical, 4 Major, 3 Minor, 3 Suggestions (`ai/code-review-reports/2026-12-14_18-20_review-52.md`). Addressed in this revision: three more policies and one doc sentence that say "every finding" (D7, AC5), the exemption for security and compliance findings in the note rules and the Critical or Major classification (D2, D3), the full note and Context update for the related ticket (D10, AC10), the section 19 sentence (Deltas, AC8), a recorded-approval assertion in AC4, the "before" numbers (D12, AC14), the exact baseline list, the ticket line count, and the pointer for the size rule (D4).
- Round 2 of 3: CHANGES REQUESTED, 0 Critical, 0 Major, 3 Minor (`ai/code-review-reports/2026-12-14_18-40_review-53.md`); all four Majors of round 1 resolved. Addressed in this revision: the wording pin in AC4 removed, the stale pin example in the related ticket's Context added to D10 and AC10, and a label only the close note holds in D12 and AC14.
- Round 3 of 3: CHANGES REQUESTED, 0 Critical, 0 Major, 1 Minor (`ai/code-review-reports/2026-12-14_18-25_review-54.md`); the other two round 2 Minors resolved. The Minor (the AC14 label also appears in the attached plan) was fixed after the report: the close note sits above the `## Implementation Plan` heading and AC14 counts only above it. No re-review ran: the cap is reached and the user decides.
- Round 1 of 3 (count restarted by the user on 2026-12-14): APPROVED, 0 Critical, 0 Major, 0 Minor, 0 Suggestions (`ai/code-review-reports/2026-12-14_18-32_review-55.md`). The review-54 Minor is resolved and the log entry matches the report.

## Risks and Rollback

- The rules are text for the AI, so no script proves they are followed. The implementation review checks each decision against the text.
- A reviewer may call a real defect Minor to avoid a block. D1 limits that: any defect that makes the change fail its purpose is Major, and D2 forbids demoting a Critical or Major finding.
- An unreviewed plan relies on the user's approval and on the closing impact read (D6). A missed fact in a small plan now shows up in the implementation review.
- The gate narrowing lowers review strictness for every caller, including the repair and handoff reviews (D7). The content-loss case stays Critical (data loss).
- The effect on rounds and findings per round is not measured yet; the parent ticket keeps that follow-up.
- `protocol-decisions.md` stays over its soft target and grows by about 1.5 KB.
- Rollback: revert the squash commit on `master` and publish a patch release that restores the old gate. The tag `v7.27.0` stays as history. No data or state file is migrated.

## Close Sequence

- Repo: the project root (this repository). Base ref: `master`. Branch: `feature/narrow-review-gate-and-plan-review`. Merge mode: `direct` (`## Merge Policy` in `ai-customization.md`), squash merge, delete the branch, push `master`.
- Baseline: the baseline chore commit on `master` before the branch opens. Path list: every dirty tracked or untracked path under `ai/` that git reports at preflight; none outside `ai/`. Review reports are git-ignored, stay local, and are not in the baseline. Known at plan time: this plan, the edited ticket `narrow-the-review-gate-and-scope-plan-review.md`, `context.md`, `progress.md`, and the 2026-12-14 diary.
- Ticket: `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md` moves to `ai/issues/closed/` in the branch commit with this plan attached under `## Implementation Plan`, and the plan file is deleted.
- Review: implementation peer review under the blocking review gate and the 3-round cap before the commit.
- Release: `v7.27.0`. Draft the announcement, the banner text, and the GitHub release body in a temp file, show the user the exact draft, and write the final files and publish only after approval. Run the outbound scrub on the release body. Tag after the merge on `master`, push `master` and the tag, and publish the GitHub Release.
- Checkpoint on the branch before the commit. No post-merge commits.
- Evidence of done: the terminal gate (branch at least one commit ahead of `master`, clean tree), `validate-protocol.sh` 8/8 after the merge, and the tag and the GitHub Release exist.
