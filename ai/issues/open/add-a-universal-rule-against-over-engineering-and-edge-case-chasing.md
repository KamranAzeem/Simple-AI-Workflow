Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Idea
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Add a universal rule against unnecessary rules, over-engineering, ceremony, and edge-case chasing

Description:

Problem: while building the evidence-read change (v7.25.0), the map refresh rules went through about 25 review reports. Each safety rule the author added created new edge cases for the next review to find. The user ended the loop by choosing the smallest design and stating that the protocol and its end-users should not carry unnecessary rules, over-engineering, ceremony, or edge-case handling. Today the common policy has only a one-line YAGNI rule for functionality.

Idea (to grill before planning):

- Add one or two short bullets to `ai/policies/ai-policy-common.md` next to the YAGNI rule in `## Universal Engineering Standards`, so the rule covers every end-user task. Draft: "Do not add a rule, step, or check for a remote edge case. State the limit and leave the decision to the user."
- Add one bullet to `ai/policies/ai-policy-meta.md` under `## Procedure and Policy Authoring` for protocol authors. Draft: "Add a rule only when a real failure needs it. Condense or remove a rule that guards a case no one has hit."
- Decide whether reviewers need a matching line (skip remote what-if cases that a plan lists as non-goals) or whether that belongs to `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md`. Settled in grilling below.

Decisions settled in grilling (2026-12-14):

- Scope: the common rule covers process and protocol only (rules, steps, checks, review gates). Code and tests for end-users keep the existing testing and secure-development rules unchanged.
- The meta policy gets one bullet. It tells authors to add a rule only when a real failure shows the need, and to condense or remove a rule that guards a case no failure has shown.
- The reviewer line is not part of this ticket. `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md` owns it, because it rewrites the same severity text in `ai-policy-code-review.md`.
- Defined term: a remote edge case is a case that no failure, ticket, or user request has shown. Default action: state in one line what the process does not cover, for the user to decide.
- The exemptions sit inside the rule: the third bullet keeps code, tests, and every security, data-loss, or compliance case outside it.
- Placement: three short bullets right after the YAGNI bullet in `## Universal Engineering Standards` in `ai/policies/ai-policy-common.md`, one action each (changed from two on 2026-12-14 at the user's choice after the plan review).
- Required update found by the evidence read: `docs/workflow-guide.md` section 10 mirrors the YAGNI line and must list the new rule. The `tests/test-common-prose-shape.sh` check rejects a two-sentence bullet, which is why the rule is split into short single-action bullets.
- Evidence read: `ai/policies/ai-policy-code-review.md` line 57 flags "unhandled edge cases" as Correctness. That conflict is deliberately left to the review-gate ticket.

Decisions already made by the user (2026-12-14):

- The preference applies to the protocol and its end-users, not only to this repository.
- It does not live in an external memory store; AI state stays under `ai/` (`AGENTS.md`, Local State Creation).
- Security and data-loss cases stay covered by the Critical severity tier; the new rule never waives them.

Constraints:

- The common policy loads at every boot and is read-only; a change needs a plan, a review, and the user's approval. Keep the added text to the minimum bytes.
- Policy rules need one sentence per bullet and no rationale in the bullet; the reasoning goes in the ADR.
- A new check, if any, tests a heading or token, not the wording of the rule.

Acceptance criteria (draft):

- The common policy states the rule in at most three short bullets (the user chose three over two on 2026-12-14 to keep one action per bullet) and the meta policy in one bullet.
- The authoring validator passes on both policies and the boot-loaded size grows by under 450 bytes (raised from 400 on 2026-12-14 after the plan drafts measured 418 bytes with the code-and-tests scope in the rule text).
- An ADR entry records the decision and amends none of the existing rules.

Related: `ai/policies/ai-policy-common.md`, `ai/policies/ai-policy-meta.md`, `ai/issues/open/narrow-the-review-gate-and-scope-plan-review.md`, `ai/issues/closed/read-live-files-before-grilling-and-before-the-plan.md`.
