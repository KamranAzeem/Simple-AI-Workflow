Reported: 2026-12-13
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Make every plan detailed enough that a weaker model can implement it without mistakes

Description:

Problem: the plan standard says a plan states decisions, files, and acceptance criteria and leaves the final wording to the implementation (`ai-policy-issue-management.md`, `### Plan`). A weaker model then has to decide the layout of new files, the step lists, the wording of rules, and the exact edits per file. Those are the places where it makes mistakes.

Goal: a plan standard that carries the detail a weaker model needs, without a long plan for every change.

Decisions to settle while grilling:

- Which plans need implementation notes: by size, or by what the change touches (for example protocol rules, policies, procedures), with none for docs-only or small changes.
- What the notes hold: the section layout of each new file, the step list after the change, the exact text of any literal that must be copied verbatim, the edit per file (what moves, what is removed, what is added), the order of edits, and the check to run after each file.
- Where the notes live: a section inside the plan template or an appendix, and how the plan review covers them.
- How the standard fits with "leave the final wording to the implementation", with plan cost, and with the proportional plan review in `restore-lean-workflow-and-simplify-docs-rules.md`.
- How to judge that the detail is enough, for example one trial implementation of a real plan by a weaker model.

Acceptance criteria:

- The plan policy says what implementation notes hold and when a plan needs them.
- A plan for a protocol-rule change carries them, and a docs-only plan does not.
- Any new check tests structure, not prose.

Evidence: the user's note of 2026-12-13, and the plan for `make-repair-knowledge-files-cheaper-and-bounded.md`, which left four gaps for a weaker model: the layout of the new policy, the procedure step list, the fixture edits, and the doc paragraphs.

Related: `ai/issues/closed/restore-lean-workflow-and-simplify-docs-rules.md` (split on 2026-12-14; see its four child tickets), `ai/policies/ai-policy-issue-management.md`.

---
2026-12-14
Won't fix, on the user's decision after a grilling round. The ticket records no case where a weaker model implemented a plan and got it wrong; the four gaps were found by reading the repair plan, and the idea came up in passing. A longer plan means a longer plan review, and review loops are a known cost driver. A user who hands a plan to a cheaper model can ask for a more detailed plan in the request, so no protocol rule is needed. Reopen with a real failure as evidence if a weaker model gets a plan wrong. The sibling ticket `knowledge-file-header-says-what-to-write-and-what-not-to-write.md` has the same premise and should face the same question when it is planned.
