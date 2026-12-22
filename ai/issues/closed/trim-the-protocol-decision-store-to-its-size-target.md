Reported: 2026-12-14
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Trim the active protocol decision store back under its 50 KB target

Description:

Problem: `design-docs/protocol-decisions.md` is 74,053 bytes and holds 154 active entries, but its own rule (the 2026-12-10 entry on the 50 KB archive) sets a soft target of 50 KB. In Protocol Developer Mode the whole file is read before any protocol file changes, so each protocol change pays that cost (four reads in one session). The archive `design-docs/protocol-decisions-archive.md` is 88,564 bytes with 148 entries. The overage was found on 2026-12-14 while retiring the PowerShell checkpoint checker and was already there before that change.

Goal: bring the active store under 50 KB by moving entries that no longer govern the protocol to the archive, without losing any history.

Scope to settle while grilling:

- Which entries count as retired, superseded, or receipt-only: the entries that a later entry amends, and the early 2026-05 to 2026-09 entries that only restate a rule now owned by a policy.
- Whether to shorten long active entries (nine run over 1,500 bytes, the longest about 2,400) instead of, or as well as, moving them.
- Whether the 50 KB target stays soft or gets a check; the repository avoids live-count pins in tests, so a test is probably not wanted.
- Whether the change needs a release or ships like the test cleanup, with no tag.

Constraints already known: an entry moves unchanged (the meta policy); each `## YYYY-MM-DD:` heading keeps its matching `ADR-INDEX` line while it is active and loses it when it moves; `tests/test-docs-links.sh` fails on a stale index or a duplicate heading in either file.

Acceptance criteria:

- `wc -c design-docs/protocol-decisions.md` prints a size under 51,200.
- Every moved entry appears once in the archive, unchanged, and no entry is lost: the heading count of both files together equals the count before the change plus the entry this ticket adds, if any.
- `bash tests/test-docs-links.sh` and `bash support-files/validate-protocol.sh` pass.

Related: `design-docs/protocol-decisions.md`, `design-docs/protocol-decisions-archive.md`, `ai/policies/ai-policy-meta.md`.

## Implementation Plan

- Plan review not required (size `M`, no change to `AGENTS.md`, policies, or procedures).
- Strategy agreed with user (1 grilling round, 3 decisions): move the 51 `2026-05`–`2026-09` entries unchanged to `design-docs/protocol-decisions-archive.md` (dropping their `ADR-INDEX` lines), copy the 21 long `2026-12` entries verbatim to the archive with `(full original)` headings, replace the active copies with terse 1–2 sentence summaries, keep 50 KB a soft target (no test pin), and ship without a release tag.
- Result: `design-docs/protocol-decisions.md` dropped from `87,198` bytes (`161` entries) to `45,136` bytes (`110` entries). `design-docs/protocol-decisions-archive.md` holds `220` entries (`148` prior + `51` moved + `21` full originals).
- Verification: `tests/test-docs-links.sh` passed (index sync, zero duplicates) and `support-files/validate-protocol.sh` passed 8/8.
