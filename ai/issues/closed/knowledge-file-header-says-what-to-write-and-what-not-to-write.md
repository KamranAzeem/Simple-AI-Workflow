Reported: 2026-12-13
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Make the knowledge file header say what to write and what not to write

Description:

Problem: a weaker model writes knowledge files in the wrong shape, with garbage, bookkeeping, or missing sections. The knowledge file header today is one line. The state files carry a richer header with "Write only" and "Never write" bullets, copied verbatim from the policy.

Goal: a knowledge file header, copied verbatim from the knowledge policy, that lists in short bullets what to write and what not to write, so a weaker model writes the file correctly the first time.

Decisions to settle while grilling:

- The header text: which bullets it carries and how short it stays.
- How existing files get the new header cheaply. Changing the header makes every existing file fail the header check, and the rule says writes stop until a repair runs. A header-only replacement may avoid a full repair of every file.
- Whether the repair pre-scan gains structure checks tied to the new header.

Acceptance criteria:

- Every knowledge file starts with the new header.
- A bounded way exists to refresh the header in existing stores.
- Any new check tests structure, not prose.

Related: `ai/issues/open/make-repair-knowledge-files-cheaper-and-bounded.md`, `ai-policy-common.md` (`### Canonical State-File Headers`).

---
2026-12-13
Filed from the grilling of the repair ticket, where the user asked for a header that tells a weaker model what to write and what not to write. Kept out of that ticket because a header change makes every existing file fail the header check.

---
2026-12-22
Won't fix: no observed weaker-model failure justifies changing the canonical header and invalidating every existing knowledge file across user and project stores.
