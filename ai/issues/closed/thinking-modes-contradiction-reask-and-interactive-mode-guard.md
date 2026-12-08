Reported: 2026-12-08
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Summary: Re-ask contradicting answers in brainstorming/grilling and guard against Autopilot mode during interactive Q&A

Description:

## Problem

1. During `brainstorm` (and `grill me`), if a user's answer contradicts an earlier answer, the contradiction is not explicitly required to be called out and re-asked until resolved, leaving conflicting design inputs.
2. When the user's AI assistant is running in an autonomous mode such as Autopilot or Allow-All tool calls during brainstorming, grilling, or interactive issue/idea refinement, the assistant may assume the user is away and invent answers instead of letting the user decide.

## Scope

- **Contradiction detection and structured brainstorming**: take inspiration from `## Grilling` (clear rounds or numbered convergence checks, explicit assumptions challenge, and structured handoff) and update `ai-policy-thinking-modes.md` (`## Grilling` and `## Brainstorming`) so whenever a new answer contradicts an earlier answer or settled decision, the AI flags the exact conflict and re-asks the question until resolved with zero conflicting decisions remaining.
- **Interactive mode guard for Q&A sessions**: update `ai-policy-thinking-modes.md` and `ai-policy-common.md` (`## Thinking Modes`) so when the AI detects it is operating in Autopilot / Allow-All / autonomous mode at the start of brainstorming, grilling, or interactive issue/idea work, it alerts the user that autonomous mode conflicts with interactive Q&A, asks the user to switch to an interactive mode before continuing (or avoids assuming answers on the user's behalf), and never fabricates user decisions.
- Update `design-docs/protocol-decisions.md`, `tests/test-thinking-modes-policy.sh`, and `docs/workflow-guide.md` during implementation.

## Acceptance criteria

- `ai-policy-thinking-modes.md` explicitly requires flagging contradictions against prior answers and re-asking until resolved in both `## Brainstorming` and `## Grilling`.
- `ai/policies/ai-policy-thinking-modes.md` and `ai/policies/ai-policy-common.md` require checking for Autopilot / Allow-All autonomous execution before Q&A and asking the user to switch to Interactive mode instead of assuming answers.
- `tests/test-thinking-modes-policy.sh`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `markdownlint-cli2`, and `tests/run-all.sh` pass.

---
2026-12-08
Plan attached below. Implemented on `feature/thinking-modes-contradiction-reask-and-interactive-mode-guard`; `review-14` (`APPROVED`). Ready for squash merge and `v7.16.1` release.

## Implementation Plan

# Plan: Thinking modes contradiction re-ask, structured brainstorming, and interactive-mode guard

## Goal

Update [ai-policy-thinking-modes.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-thinking-modes.md) and [ai-policy-common.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-common.md) (`## Thinking Modes`) without changing `AGENTS.md` or triggers so that: (1) autonomous execution modes (Autopilot, Allow-All, or auto-declining `ask_user`) trigger an immediate stop and mode-switch request instead of fabricated user decisions; (2) `## Brainstorming` adopts Grilling-inspired structured rounds, between-round assumption checks, and shortlist confirmation; and (3) both modes detect contradictions against prior answers or settled decisions, show both statements side by side, and re-ask until resolved with zero conflicts remaining.

## Evidence

- [thinking-modes-contradiction-reask-and-interactive-mode-guard.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/issues/open/thinking-modes-contradiction-reask-and-interactive-mode-guard.md): defines the contradiction detection, structured brainstorming, and interactive-mode guard requirements (`P2`, `S`).
- [ai-policy-thinking-modes.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-thinking-modes.md): currently `Mode: trigger` (`grill me`, `brainstorm`); `## Grilling` and `## Brainstorming` lack an interactive-mode stop guard, lack contradiction detection/re-asking, and `## Brainstorming` is a single unstructured pass.
- [ai-policy-common.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/ai/policies/ai-policy-common.md): `## Thinking Modes` currently has two bullets (`Reach shared understanding...`, `Use the thinking-modes contract...`) and no always-on interactive-mode stop guard.
- [test-common-prose-shape.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-common-prose-shape.sh): enforces one sentence per bullet, no banned normative words, max one nesting level, no `ai-policy-*.md` filenames, and preserves `## Thinking Modes` and `the thinking-modes contract` in `ai-policy-common.md`.
- [test-thinking-modes-policy.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-thinking-modes-policy.sh): asserts triggers, `Mode: trigger`, `## Grilling`, `## Brainstorming`, `manage-issues.md`, and `implement-plan.md` loads; can be extended in place without changing the `39` test-script count.
- [test-docs-audit.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-docs-audit.sh) and [test-readme-shape.sh](/home/kamran/Projects/Personal/Simple-AI-Workflow/tests/test-readme-shape.sh): check the `README.md` announcement link and `ADR-INDEX` sync in [protocol-decisions.md](/home/kamran/Projects/Personal/Simple-AI-Workflow/design-docs/protocol-decisions.md).

## Depth

Light plan (`Context` plus `Acceptance Criteria`) per `ai-policy-issue-management.md` for an `S` (`P2`) ticket.

## Context

Grilling Round 1 (interactive `ask_user`) locked five design decisions with the user:

1. **Interactive Mode Guard behavior**: when Autopilot, Allow-All, or an auto-declining `ask_user` response is detected during grilling, brainstorming, or interactive issue/idea refinement, stop immediately, warn the user that autonomous mode blocks interactive Q&A, ask them to switch to interactive mode (or answer in plain chat), and never invent or settle decisions on their behalf.
2. **Guard placement**: add a one-sentence always-on guard under `## Thinking Modes` in `ai-policy-common.md` (compliant with `test-common-prose-shape.sh` and containing no policy filenames) plus the full rule in `ai-policy-thinking-modes.md`.
3. **Structured Brainstorming**: run structured rounds (`problem framing -> option dimensions -> clustering -> shortlist check`), gently challenge hidden scope assumptions between divergence and clustering (never rejecting raw ideas mid-list), and confirm with the user before handing off the shortlist to Grilling or a design document.
4. **Contradiction resolution**: whenever a user's answer in grilling or brainstorming contradicts an earlier answer or settled decision, pause advancing, show both conflicting statements side by side, explain the conflict concisely, and re-ask the user to resolve which decision stands until zero conflicts remain.
5. **Severity, size, and release**: `P2` / `S`, releasing `v7.16.1` (`PATCH`) upon implementation.

## Decisions (ADR)

Add one dated decision entry to `design-docs/protocol-decisions.md` (and mirror it in `ADR-INDEX`):

- **2026-12-08: Thinking modes guard interactive Q&A, re-ask contradictions, and structure brainstorming**
  - Adds an always-on one-sentence interactive-mode stop guard to `ai-policy-common.md` (`## Thinking Modes`) and full rules in `ai-policy-thinking-modes.md` (`## Interactive Mode Guard`, `## Contradiction Resolution`, `## Grilling`, and `## Brainstorming`) without modifying `AGENTS.md` or triggers.
  - Structures brainstorming into numbered rounds (`problem framing`, `option dimensions`, assumption check between divergence and clustering, `clustering`, and `shortlist confirmation` before handoff) while keeping raw ideation judgment-free.
  - Requires pausing and re-asking side-by-side whenever a new answer contradicts an earlier answer or settled decision, and ships as `v7.16.1` (`PATCH`).

## Deltas

- `ai/policies/ai-policy-common.md` (`## Thinking Modes`):
  - Keep the two existing bullets verbatim (`the thinking-modes contract` anchor preserved) and add one single-sentence rule compliant with `test-common-prose-shape.sh`: `- Stop and ask the user to switch to an interactive mode when autonomous execution blocks Q&A, and never fabricate user decisions.`
- `ai/policies/ai-policy-thinking-modes.md`:
  - Rewrite touched sections (`## Grilling`, `## Brainstorming`) and add `## Interactive Mode Guard` and `## Contradiction Resolution` following `ai-policy-meta.md` (`### Rule Structure`, `### Normative Language`: imperative mood, one sentence per bullet, one action per sentence, no banned words, no prose lines outside rules).
  - `## Interactive Mode Guard`: detect Autopilot, Allow-All, or auto-declining Q&A prompts before or during `grill me`, `brainstorm`, or interactive issue/idea refinement; stop immediately, warn the user, ask to switch to interactive mode (or reply directly in chat), and never mark a decision settled on the user's behalf.
  - `## Contradiction Resolution`: compare every new user answer against prior answers and settled decisions; on any conflict, stop advancing, present both statements side by side with a brief conflict explanation, and re-ask until resolved with zero conflicts remaining.
  - `## Grilling`: preserve all core mechanics (interviewer role, recommended answer per question, settled-prerequisite frontier rounds, numbered format, facts-by-AI / decisions-by-user, one-paragraph gist, stop condition) in authoring-standard rule bullets, cross-referencing `## Interactive Mode Guard` and `## Contradiction Resolution`.
  - `## Brainstorming`: preserve generative, judgment-free raw ideation, and structure execution into rounds (`problem framing`, `option dimensions`, between-round assumption check without rejecting raw ideas, `clustering`, and `shortlist confirmation` before handing off to Grilling or a design document).
- `tests/test-thinking-modes-policy.sh`:
  - Keep all existing checks and add structural/behavioral assertions for: the `ai-policy-common.md` interactive-mode guard bullet, `## Interactive Mode Guard` and `## Contradiction Resolution` in `ai-policy-thinking-modes.md`, structured brainstorming rounds (`problem framing`, `option dimensions`, assumption check, `shortlist`), and `validate-policy-authoring.sh` passing on `ai-policy-thinking-modes.md` plus `test-common-prose-shape.sh` passing on `ai-policy-common.md`.
- `design-docs/protocol-decisions.md`: append the `2026-12-08` ADR and `ADR-INDEX` line.
- `docs/workflow-guide.md`: add concise user-facing guidance near `"grill me"` / `"brainstorm"` (Section 16 / Section 25) describing structured brainstorming, contradiction re-asking, and switching out of Autopilot/autonomous mode for interactive Q&A.
- `docs/announcements/v7.16.1.md` and `README.md`: add `v7.16.1` announcement (first-person voice, outbound-scrubbed) and update `README.md` top banner (`v7.16.1`) and bottom version label (`v7.16.0` -> `v7.16.1`, `<= 250` lines).
- `tests/test-docs-audit.sh` and `tests/test-readme-shape.sh`: update `v7.16.0` banner assertion to `v7.16.1` and assert `docs/announcements/v7.16.1.md` exists and records its release URL.

## Acceptance Criteria

1. **AC-1 (Interactive Mode Guard)**: `ai-policy-common.md` (`## Thinking Modes`) and `ai-policy-thinking-modes.md` (`## Interactive Mode Guard`) require stopping immediately, alerting the user, and asking to switch to interactive mode whenever Autopilot, Allow-All, or an auto-declining Q&A prompt is detected during grilling, brainstorming, or interactive issue/idea work, and forbid inventing user answers.
   - *Behavioral assertion*: `tests/test-thinking-modes-policy.sh` fails if either `ai-policy-common.md` or `ai-policy-thinking-modes.md` lacks the interactive-mode stop guard or the ban on fabricating user decisions.
2. **AC-2 (Contradiction detection and re-asking)**: `ai-policy-thinking-modes.md` requires checking every new user answer against prior answers and settled decisions in both `## Grilling` and `## Brainstorming`, presenting both conflicting statements side by side, and re-asking until resolved.
   - *Behavioral assertion*: `tests/test-thinking-modes-policy.sh` fails if `## Contradiction Resolution` or its application to both grilling and brainstorming is absent.
3. **AC-3 (Structured Brainstorming)**: `ai-policy-thinking-modes.md` (`## Brainstorming`) structures brainstorming into rounds (`problem framing`, `option dimensions`, between-round assumption check without rejecting raw ideas, `clustering`, and `shortlist confirmation` before handoff).
   - *Behavioral assertion*: `tests/test-thinking-modes-policy.sh` fails if the structured brainstorming round stages, assumption check, or shortlist confirmation are missing.
4. **AC-4 (Authoring standard, prose shape, docs, and suite integrity)**: `ai-policy-common.md` passes `tests/test-common-prose-shape.sh`, `ai-policy-thinking-modes.md` passes `support-files/validate-policy-authoring.sh`, docs/README checks pass, and `tests/run-all.sh` passes `39/39`.
   - *Behavioral assertion*: `bash tests/test-common-prose-shape.sh`, `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-thinking-modes.md`, `bash support-files/validate-protocol.sh`, `markdownlint-cli2`, and `bash tests/run-all.sh` all exit `0`.

## Verification

- `bash tests/test-common-prose-shape.sh` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh ai/policies/ai-policy-thinking-modes.md` (expect exit `0`)
- `bash support-files/validate-policy-authoring.sh --triggers AGENTS.md $(find ai/policies ai/procedures -name '*.md' -print)` (expect `0` conflicts)
- `bash support-files/validate-policy-authoring.sh --index ai/policies/ai-policy-*.md ai/procedures/*.md` (expect `modules=46|policies=27|procedures=19|triggers=64|conflicts=0|errors=0`)
- `bash support-files/validate-protocol.sh` (expect `8/8`)
- `npx markdownlint-cli2` on changed markdown files (expect `0` issues)
- `bash tests/test-thinking-modes-policy.sh` (expect exit `0`)
- `bash tests/run-all.sh` (expect `PASSED: 39 test scripts`)

## Peer Review Log

- Round 1 (`2026-12-08_15-16_review-13.md`): **APPROVED**.

## Risks and Rollback

- **Risk**: Adding a bullet to `ai-policy-common.md` (`## Thinking Modes`) could violate `tests/test-common-prose-shape.sh` (multi-sentence rule, banned normative word, or policy filename).
  - **Mitigation**: keep the addition to one short imperative sentence with zero banned words and zero policy filenames, and run `bash tests/test-common-prose-shape.sh` immediately after editing.
- **Risk**: Rewriting `## Grilling` and `## Brainstorming` in `ai-policy-thinking-modes.md` could drop existing `## Grilling` mechanics or fail `validate-policy-authoring.sh`.
  - **Mitigation**: preserve every existing grilling rule as single-sentence imperative bullets and verify with `validate-policy-authoring.sh` and `tests/test-thinking-modes-policy.sh`.
- **Rollback**: all edits live on `feature/thinking-modes-contradiction-reask-and-interactive-mode-guard` before squash merge; revert the single squash commit on `master` if post-merge rollback is needed.

## Close Sequence

- **Repo**: `/home/kamran/Projects/Personal/Simple-AI-Workflow` (`KamranAzeem/Simple-AI-Workflow`)
- **Base ref**: `master`
- **Baseline chore commit (on `master` before opening feature branch)**: `ai/state/progress.md`, `ai/state/context.md`, `ai/daily-checkpoints/2026-12-08.md`, `ai/issues/open/thinking-modes-contradiction-reask-and-interactive-mode-guard.md`, `ai/plans/thinking-modes-contradiction-reask-and-interactive-mode-guard.md`
- **Feature branch**: `feature/thinking-modes-contradiction-reask-and-interactive-mode-guard`
- **Merge mode**: `direct` (squash merge to `master`, delete feature branch, push `master`)
- **Ticket**: move `ai/issues/open/thinking-modes-contradiction-reask-and-interactive-mode-guard.md` -> `in-progress/` -> `closed/` with `## Implementation Plan` attached and plan file deleted on the branch before squash merge
- **Release**: `v7.16.1` (`PATCH`) annotated tag on `master` after squash merge, push tag, publish GitHub Release `v7.16.1` after outbound scrub check
- **Checkpoint**: run `PROCEDURE WRITE-CHECKPOINT` on the feature branch before the branch commit
- **Evidence**: `test-common-prose-shape.sh` exit `0`, `validate-policy-authoring.sh` exit `0`, `validate-protocol.sh` `8/8`, `markdownlint-cli2` `0` issues, `tests/run-all.sh` `39/39`
