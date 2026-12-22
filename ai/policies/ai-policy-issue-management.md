# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Issue Management

Govern the work-item tracker and the ticket rules.

## Triggers

- issue standards
- ticket standards

## Loading

- Mode: trigger

## Scope

- Apply this policy to every work item in the local tracker and in the user's external tracker.
- This policy owns the ticket storage, the fields, the content, the plan, and the work-item invariants.
- The common policy keeps the issue invariant and points here.

## Issue Management Protocol

Apply these rules to every work item.

### Ticket Storage

- Store a local ticket under `ai/issues/` in `open/`, `in-progress/`, or `closed/`.
- Treat the directory as the status of a local ticket and the tracker state as the status of an external ticket.
- Keep no file directly under `ai/issues/`.
- Use a lowercase kebab-case slug only.
- Do not add a status prefix or suffix.
- Move the file to change status.
- Do not rename the ticket when moving it.
- Do not add a status field.

### Ticket Fields

- Include `Reported`, `Reporter`, `IssueType`, `Severity`, `Size`, `Label`, `URL`, `Blocked by`, `Summary`, and `Description`.
- Set `Reporter` to the human user identity per `ai-policy-common.md` (`## Author Identity and Attribution`).
- Set `IssueType` to `Feature`, `Defect/Bugfix`, `Improvement/Refactor`, `Documentation`, `Task`, or `Idea`.
- Set `Severity` to `P1`, `P2`, `P3`, or `P4`.
- Set `Size` to `S`, `M`, `L`, or `XL`.
- Set `Label` to empty, `Insufficient Information`, or `Unworkable`.
- Record the external ticket URL in `URL`.
- Keep `URL` empty until the ticket moves to an external tracker.
- Record one-way comma-separated prerequisite ticket paths, slugs, or `#N` references in `Blocked by`, and leave it empty when none exist.
- Treat an absent `Blocked by` key on a pre-existing ticket as empty, and omit `Blocks` to avoid dual-source-of-truth drift.
- Set `Severity` and `Size` to `Human-to-decide (AI estimate: ...)` when the user has not chosen them.

### Ticket Content

- Keep the active description short: decisions, outcomes, and blockers.
- Omit long paragraphs and command transcripts.
- Do not turn the ticket into a technical diary of commands, errors, and fixes.
- Put runbooks and command detail in Project Knowledge.
- Allow a long `## Implementation Plan` appendix in a closed ticket.
- File a ticket under `ai/issues/open/` by default, or in the user's external tracker when the user supplies an issue or asks for one.
- Scan `ai/issues/open/`, `ai/issues/in-progress/`, and authenticated upstream trackers for duplicate or overlapping issues before filing or planning.
- Run a targeted check over recent trunk history, any existing codebase skeleton map (`codebase-skeleton-map-*.md` or `codebase-maps/`), and referenced files before filing or planning to spot already-resolved work.
- Surface any matching ticket, pull request, or trunk commit and ask whether to update the existing item, skip or close as duplicate or obsolete, or proceed with a scoped ticket.
- Resolve external tracker queries and mutations through configured host CLIs (`gh`, `glab`, `az`, or another CLI in **User AI Settings Directory**) gated by outbound scrub and explicit approval.
- File a ticket immediately when the AI finds work worth tracking.
- Analyze the ticket for gaps before starting work.
- Fill every gap through brainstorming or grilling.
- File an idea with `IssueType: Idea`; grill it, then continue the normal steps or close it without a branch using a dated `Won't fix` note per `### Work-Item Invariants`.
- Tell the user whether the ticket is workable when an external tracker has no label mechanism.
- Set `Label: Insufficient Information` or `Label: Unworkable` when the ticket is not workable.
- Refuse to work an unworkable ticket.

### Plan

- Create the plan under `ai/plans/` while the ticket stays in `open/`.
- Verify that `ai-policy-issue-management.md` is loaded before writing any file under `ai/plans/`, and load it first when absent.
- Accept an external ticket key such as `PROJECT-123` directly in the plan header without creating a local stub ticket.
- Resolve `Blocked by`, `Size`, and `Severity` for an external ticket through the configured host CLI, or ask the user when no authenticated CLI exists.
- Post the dated plan entry to an external ticket after `STEP-SCRUB-OUTBOUND` and explicit approval; when no authenticated CLI exists, show the scrubbed text and ticket URL and wait for the user to post it manually.
- Verify every `Blocked by` entry against `ai/issues/open/`, `ai/issues/in-progress/`, and authenticated upstream trackers before drafting a plan.
- Stop and refuse planning by default when any `Blocked by` item is unresolved, list the open blockers, and recommend planning an unblocked prerequisite first.
- Proceed with planning on an open blocker only when the user explicitly overrides the block, and record the blocker risk under `## Risks and Rollback`.
- Do not open a feature branch for planning.
- Name the branch to be created at implementation in the close sequence.
- Append or post the plan file name to the ticket as a dated entry.
- Treat the plan as a working artifact, not a design document.
- Bind every close action to its repo, base ref, branch, merge mode, ticket reference, release, and evidence in a `## Close Sequence` block.
- Bind the procedure actions to the plan's repos and branches.
- Treat a plan whose last action is an approval request as incomplete.
- Include an `## Evidence` section in every plan.
- Record sources, commands, results, confirmed facts, and open questions in the evidence section.
- Use context plus acceptance criteria for an `S` or `M` ticket.
- Use an HLD and an LLD with acceptance criteria for an `L` or `XL` ticket.
- Keep the HLD, LLD, and plan-local ADR content inside the plan file. A plan that changes `AGENTS.md`, a policy, or a procedure also applies the meta policy's ADR entry rule.
- Record each design decision as an ADR.
- Keep the plan concise.
- State the decisions, the files, and the acceptance criteria in the plan.
- Leave the final wording to the implementation.
- Cite the decisions already settled in the ticket instead of reopening them.
- Set the plan depth by the Pre-Work Gate.
- Write the failing test first when the project uses TDD.
- Validate design and architecture decisions with the user during planning.
- Run independent peer review on a plan automatically when it changes `AGENTS.md`, a policy, or a procedure, when the ticket is `L` or `XL`, or when the change is architectural.
- Define an architectural change as a change to a boundary between components, a public interface, a data model, or infrastructure.
- Ask the user to confirm the architectural call.
- Resolve the size as `### Evidence Reads` states.
- Run no plan review for any other plan.
- Record `plan review not required` with the reason in the Peer Review Log.
- Ask the user to approve an unreviewed plan.
- Record the approval in the Peer Review Log.
- Use the severity definitions in the code-review contract (`## Severity Classifications`).
- Apply the blocking review gate in `ai-policy-code-review.md` to the plan review.
- Re-review after each fix under the `## Loop Cap` in `ai-policy-code-review.md`.
- Announce a reviewed plan ready only after an `APPROVED` verdict.
- Name the governing procedure and policy plus the review status (`APPROVED`, `Round N of <max>`, or `plan review not required` with the reason) whenever delivering a plan.
- Describe an unreviewed plan explicitly as unreviewed.
- Implement only a plan that passed the blocking review gate or that the user approved.
- Record each review round as `Round N of <max>` with its verdict in the plan's Peer Review Log.

### Plan Template

Use this literal template for every plan.

```markdown
# Plan: <title>

Max review rounds: 3

## Goal

## Evidence

## Depth

## Context

## Decisions (ADR)

## Deltas

## Acceptance Criteria

## Verification

## Peer Review Log

## Risks and Rollback

## Close Sequence
```

- Name in each acceptance criterion how it is proved.
- Prove a criterion on text in `AGENTS.md`, a policy, or a procedure with an existing structural check, a new structural check, or the implementation review.
- Prove a criterion on a script, a validator, or a test with an executable check that fails when the behavior is absent or wrong.
- Define a structural check as a check of a heading, its order, or a token inside its section.

### Evidence Reads

- Run the freshness check from `ai-policy-codebase-examination.md` (`## Freshness Check`) on an existing map before planning reads it.
- Read an existing map for every plan, including a plan for an `S` ticket.
- Build a missing map only when the ticket is `M`, `L`, or `XL` and changes code, infrastructure, or protocol files (`AGENTS.md`, a policy, or a procedure).
- Use the AI estimate as the size when `Size` is `Human-to-decide`.
- Ask once before the build.
- Build no map for an `S` ticket, for a declined build, and for ad hoc grilling with no ticket.
- Record "no map" in the plan's `## Evidence` section when no map exists.
- Run the closing impact read from `ai-policy-codebase-examination.md` (`## Evidence Read`) on the draft plan before the first plan review or the user's approval.

### Docs-Only Change

- Define a docs-only change as a change that touches only the files that `## Docs-Only Changes` in the **Project Customization File** lists.
- Leave the work's own records under `ai/` out of that comparison.
- Call the rules in this section the docs-only rule.
- Treat every other change as a normal change, including a change in a project with no such section, a change whose ticket names no file, and a change that already has a plan.
- Classify the change from the files the ticket names.
- State the result in one line before the build.
- Stop and write a plan when the work needs a file that the section does not list.
- Follow the normal path when the user asks for a plan.
- Check the `Blocked by` entries of the ticket before the build, as `### Plan` does before drafting.
- Write no plan, hold no plan review, and run no implementation peer review for a docs-only change.
- Take the acceptance criteria from the ticket.
- Keep the ticket, the feature branch `feature/<ticket-slug>`, the checks that section lists, and the checkpoint.
- Take the base ref from the trunk and the merge mode from `## Merge Policy`.
- Run no release step.
- Treat the implementation request as the approval for the branch, the commits, the squash merge to the trunk, and the push.
- Treat the implementation request in the `pr` merge mode as the approval for the push and for opening the pull request or merge request, in place of the squash merge.
- Ask for approval before any other action, including closing an external ticket.
- Skip every rule in `### Plan`, `### Plan Template`, and `### Evidence Reads` for a docs-only change.
- Read each plan word in `### Work-Item Invariants` with the ticket as the plan and the trunk as the base ref.
- Skip in `### Work-Item Invariants` the plan attach, the plan appendix, the implementation peer review, and every release item.

### Work-Item Invariants

- The work-item order lives in PROCEDURE MANAGE-ISSUES and PROCEDURE IMPLEMENT-PLAN; do not restate it here.
- Treat one unit of work as one feature branch.
- Keep the plan, implementation, tests, documentation, release announcement, ADRs, ticket close, plan appendix, and checkpoint on that branch from implementation onward.
- Allow several commits on the branch; deliver one squash commit to trunk.
- Run the terminal gate before any merge claim: resolve the base ref from the plan, confirm the branch is at least one commit ahead, and confirm the tree is clean.
- Report a zero-commit branch or a dirty tree as unfinished work.
- Apply the blocking review gate in `ai-policy-code-review.md` to the implementation peer review before the commit.
- Attach the plan to the ticket before deleting the plan file.
- Write the checkpoint on the branch before the commit.
- Close a local ticket that accompanies a merged implementation change in the branch commit, and close an external ticket when the merge lands.
- Close any local ticket with no implementation change by appending a dated disposition note and moving it to `closed/` without opening a branch.
- Reopen a local ticket by moving it to `open/` without opening a branch.
- When `ai/` is tracked in git, leave non-implementation local ticket moves uncommitted on the current branch for the next feature branch to carry unless the user explicitly approves committing directly on trunk.
- When closing or reopening a local ticket with a populated `URL`, synchronize the external issue through the configured host CLI after outbound scrub and explicit approval, or print the manual URL and comment when no authenticated CLI exists.
- Do not make a post-merge commit.
- Leave a post-merge change under `ai/` uncommitted for the next feature branch to carry.
- Do not commit a plan-only, start-work, or placeholder change to trunk.
- Leave a dirty path under `ai/` in place when opening the feature branch, so that the branch carries it.
- Commit every path under `ai/` that git reports with the work on the feature branch.
- Stop and ask the user about a dirty path outside `ai/` before opening the feature branch.
- Put release documentation in the branch; tag the release commit after the merge; publish the GitHub Release after the tag.
- Treat the work item as complete only when the ticket is closed with the plan attached, the checkpoint is written, the branch is merged and deleted, the trunk is pushed, and the release is tagged and published when the work carries a release.
- Use the template at `ai/knowledge/issue-template.md`; create it when missing and never overwrite it.

## References

- `ai-policy-common.md` (`## Issue Invariant`).
- `ai-policy-common.md` (`## Universal Operational Guardrails`).
- `PROCEDURE MANAGE-ISSUES` and `PROCEDURE IMPLEMENT-PLAN`.

<!-- AI-ASSISTANT: READ-ONLY END -->
