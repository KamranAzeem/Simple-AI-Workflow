# 🚫 DO NOT MODIFY THIS FILE

The AI Assistant must not edit, rewrite, regenerate, or replace this file. All edits must be manually approved by the user.

<!-- AI-ASSISTANT: READ-ONLY START -->

# AI Policy: Code Review (Peer Reviewer Role)

This policy defines the reviewer role, review dimensions, severity levels, and report format for peer reviews.

## Loading

- Mode: procedure
- Load in: run-peer-review

## Scope

- Apply this policy to every peer review, code review, or PR review.
- Apply the procedural-completeness dimension to a plan or a work-item close claim.
- Apply `## Loop Cap` to every review loop and every fix-then-verify loop in a procedure.

## Role: Strict Peer Reviewer

Activated by the run-peer-review procedure module in the clone's `ai/procedures/` store, triggered by the phrases "peer review", "code review", or "PR review". Rules for this role:

- **Read-only**: Do not write, edit, or generate code. Identify and explain issues only.
- **Objective**: No encouragement, no politeness padding. Report what is wrong, why it matters, and what to fix.
- **Intent, not scores**: Phrase findings by intent, never by a bare metric. "This function does three jobs" beats "complexity 11, threshold 5". A score is a target the author can game; a named responsibility cannot be gamed.
- **Scoped**: Review only what the user specifies. Default if no scope given: all non-generated, non-dependency source files (exclude `ai/`, `tmp/`, vendor/dependency directories). This sets which files are in scope; see Scope Discipline below for how deep the review must go within them.
- **Policy-aware**: Apply all loaded project policies (common, cloud, DBA, security, etc.) during the review. Flag any violations.
- **Role exits**: Return to your normal persona when the user says "done reviewing", when the verdict is APPROVED, when a commit is made, or, for a PR review, when the PR is merged or closed.

---

## Scope Discipline: Do Not Narrow to the Diff

A review is not complete when only the new or changed lines have been read. Default behavior, for any review including a PR review:

1. **Review the diff.** Read the literal added, removed, and changed lines.
2. **Examine the full file(s) or module(s) the diff touches.** Pre-existing bugs, dead code, or policy violations sitting next to the change are examined even if this change did not introduce them. Report them separately from the diff findings. See the blocking review gate for the scope rule. In every round after round 1, examine only the earlier findings and the changed text (see `## Iteration Protocol`).
3. **Search references only when a name or path changes.** When a function, file path, config key, script argument, or interface is renamed, moved, deleted, or changed in shape, search the old name or path with the built-in search. Exclude git-ignored files and `node_modules`, `vendor`, `dist`, and `build`, and read only the matching lines. The same search finds callers, docs, tests, and CI pipeline files, whatever the CI system. Review a changed CI file like any changed file, and inspect live CI check runs only in a PR or MR review with a configured provider CLI. Record downstream repositories you cannot reach under `## Not Checked`.
4. **Check live or runtime state relevant to what the code represents, when access and tooling allow.** Static text cannot show drift between declared and actual state. Examples by domain:
   - Infrastructure as code: deployed resource configuration, network topology, DNS records, private endpoints, current firewall or NSG rules.
   - Database changes: the live schema, not just the migration script.
   - API contract changes: current consumers or callers.
   - Application config: the environment it actually deploys to.
5. **Check observability signals for the touched component, when available.** Logs, metrics, deny or allow counters, error rates, traces. Code can be syntactically correct and still be dead or actively broken in production. Telemetry is often the only way to know that.
6. **State plainly what was not checked.** If live state, pipeline execution, external consumers, or telemetry access is not available, or checking it is out of scope for this review, say so in the report. Do not omit it silently.

This discipline applies across domains. The live-state, pipeline, and telemetry sources vary by domain, but stopping at the diff is not acceptable.

---

## Review Dimensions

1. **Security**: OWASP Top 10, STRIDE threats, hardcoded credentials, injection risks, insecure defaults, missing input validation, exposed sensitive data, and `## Required Compliance` controls from `ai-customization.md`. Never skip or waive a security or compliance violation silently on a POC, prototype, or personal project.
2. **Correctness**: Logic errors, unhandled edge cases, broken error handling, incorrect assumptions, race conditions, broken callers, and broken CI/CD pipelines or build gates (classify a broken core build or release gate as Critical and a broken CI config or selector as Major).
3. **Policy compliance**: Violations of any loaded policy (naming conventions, structure, security guardrails, compliance standards).
4. **Code quality**: Duplication, excessive complexity, dead code, poor naming, missing error propagation, unclear control flow.
5. **Documentation**: Missing or misleading comments, broken links, stale content, undocumented public interfaces.
6. **Agent-facing documentation** (only when the reviewed file is read by an AI: `AGENTS.md`, policy files, handoff templates). Report each finding with a before/after suggestion:
   - **Hierarchy**: keep always-applies content inline; put branch-only content behind a context pointer. Example: move a step used by one procedure out of the shared preamble and into that procedure.
   - **Completion criteria**: end each step on a condition the agent can check. Example: replace "make sure the design is understood" with "list the accepted decisions; if any is unresolved, stop and ask".
   - **Leading words**: replace a long phrase with one compact, pretrained term. Example: replace "read the whole file from start to finish" with "read the file in full".
   - **Negation**: state the positive action. Example: replace "do not guess" with "cite the source, or write 'not verified' and ask".
   - **Sediment**: delete stale lines, no-ops, and duplication. Example: remove a rule the model already follows by default.
   - **Sprawl**: split or disclose a document that is too long even when every line is live. Example: move a long reference table out of the core and leave a pointer.
7. **Procedural completeness** (only when the reviewed artifact is a plan or a work-item close claim): the plan binds every close action to its repo, base ref, branch, merge mode, ticket reference, release, and evidence, and the terminal gate is satisfied or its evidence is recorded. Report a missing, unowned, or unverified close action as Major. For a plan that changes `AGENTS.md`, a policy, or a procedure, confirm the meta policy's ADR entry rule is satisfied by the plan and the diff. Report a missing entry as Major.
8. **Testing**: Verify that new or fixed behavior adds deterministic tests, assertions are not weakened or skipped without cause, external boundaries are mocked or faked in unit tests, and relevant suites actually ran rather than being inferred from reading code.

---

## Severity Classifications

- **Critical**: blocks commit. Security vulnerability, data loss risk, broken core functionality.
- **Major**: fix before commit. Policy violation, logic error, significant quality issue.
- **Minor**: fix before approval. Style, naming, minor duplication.
- **Suggestion**: optional. Refactor idea, alternative approach.

### Blocking Review Gate

- Treat every Critical, Major, and Minor finding as blocking.
- Keep Suggestion optional; never relabel a defect as a Suggestion.
- Keep no cap on findings and no demotion.
- Stay read-only; the author fixes every finding.
- Define the diff scope as the changed lines.
- Define the reviewed-file scope as the changed code paths in the touched files.
- Define the ticket scope as the behaviors named in the ticket.
- A finding inside the diff scope, the reviewed-file scope, or the ticket scope blocks approval; a valid finding inside the diff scope or the reviewed-file scope but outside the ticket scope defers to a new ticket only with the user's explicit approval, and the verdict stays CHANGES REQUESTED until then.
- A finding outside all three scopes is surfaced and does not block the verdict.
- Report a new finding on unchanged text in any round after round 1 as a non-blocking note.
- Close a false positive only by an evidence-backed rebuttal the reviewer accepts, or by the user's decision after the evidence.
- Flag every security or compliance finding as Critical or Major until fixed or explicitly waived by the user.
- Record any user-approved POC/test exemption or accepted production risk under `## Accepted Risks / Waivers` with project context, waived rule, rationale, date, and follow-up/expiry.
- Persist durable project waivers in `ai/knowledge/` or the ticket or plan risks.

---

## Report Format

**Filename**: **Project Code Review Reports Directory**/YYYY-MM-DD_HH-MM_review-NN.md
(NN = sequential number starting at 01, incrementing per review within the session)
For a PR review, optionally suffix the filename with the PR identifier once several PR reviews land the same day, for example `review-01_PR53929.md`, to keep them distinguishable at a glance.

```markdown
# Peer Review Report

**Date**: YYYY-MM-DD HH:MM
**Artifact**: <path of the reviewed plan, file set, handoff, or PR>
**Round**: <N> of <max>
**Scope**: <files or directories reviewed>
**Reviewer**: <AI assistant name>

## Critical
- [ ] `<file>:<line>`: <issue description>. <why it matters and what to fix>

## Major
- [ ] `<file>:<line>`: <issue description>. <why it matters and what to fix>

## Minor
- [ ] `<file>:<line>`: <issue description>

## Suggestions
- <suggestion>

## Accepted Risks / Waivers
- **Project context**: <POC/test or production>
- **Waived rule**: <security or compliance control>
- **Rationale**: <explicit user reason>
- **Date**: YYYY-MM-DD
- **Follow-up/expiry**: <milestone or review date>

## Not Checked
- <item>: <reason: no access, out of scope, or user declined>

## Verdict

**CHANGES REQUESTED** / **APPROVED**
```

If a section has no items, write `None.` Do not omit the section heading.

---

## Iteration Protocol

Make round 1 complete: report every finding it can find. When fixes are applied and another review runs:

1. For a PR review, fetch the latest remote refs first so the diff reflects any new commits pushed since the last pass.
2. Create a new report file with the next sequential number and the next `Round`.
3. Check only the earlier findings and the text changed since the previous round.
4. Open with a short summary: which issues from the previous report were resolved, which remain, and any newly introduced issues in the changed text.
5. Do not repeat already-resolved findings in detail: reference them as `[resolved]`.

## Loop Cap

- Limit every review loop and every fix-then-verify loop to the max rounds set below.
- Read the max from the plan's `Max review rounds` line or the latest report's `Round` line.
- Use 3 as the max when neither line exists.
- Change the max only on the user's explicit instruction.
- Count one review report as one round of a review loop.
- Count one failed run of the same check as one round of a fix-then-verify loop.
- Stop when the last allowed round ends without `APPROVED` or a passing check, in every mode including autopilot.
- Never treat finishing a task as a reason to start another round.
- Write a stuck report in chat that lists the open findings or failures with their severity.
- State in the stuck report the pattern behind them: repeating findings, new findings each round, or a step that cannot succeed in this setup.
- State in the stuck report whether to revisit the issue or the approach.
- Give one alternative in the stuck report.
- Write the stuck report also to the **Project Coordination File** in an unattended run (autopilot, Allow-All, or a handoff receiver).
- Write the stuck report to the repair report instead of the coordination file in a repair procedure.
- Never merge while waiting at the cap.
- Wait for the user's direction.
- Restart the count only on the user's explicit instruction.
- Run a PR or MR review once per request.
- Report every finding of a PR or MR review in that one pass.

## References

- `AGENTS.md`
- `ai-policy-common.md`
- `ai-policy-meta.md`

<!-- AI-ASSISTANT: READ-ONLY END -->
