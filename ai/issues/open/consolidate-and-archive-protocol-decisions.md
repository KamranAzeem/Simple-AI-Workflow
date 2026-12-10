Reported: 2026-12-10
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P2)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Consolidate protocol-decisions.md, split superseded ADRs into an archive, and tighten the meta ADR rule

Description:

## Problem

`design-docs/protocol-decisions.md` has grown to `2,034` lines (`229,714` bytes, `279` dated entries, `17,996`-byte `ADR-INDEX`). Because Protocol Developer Mode in `AGENTS.md` requires reading `protocol-decisions.md` in full before any protocol change, every protocol-maintenance session loads ~57K tokens for one file, more than the entire ~140 KB project boot baseline.

The growth comes from two compounding sources:

- Multi-entry same-day bursts, superseded flip-flop chains (coding policy naming, knowledge size/split, init slug whitelist, checkpoint queue layout, verdict hash, auto-recovery), `11` mechanical policy-migration receipts, and `7` pure release-packaging entries stay inline as full entries.
- Recent entries include file inventories, exact counts, and spec detail already owned by live policies, procedures, and tests, raising average entry size from `257` bytes (`2026-05`) to `1,752` bytes (`2026-12`), while `ai-policy-meta.md` forces an ADR entry and `ADR-INDEX` line on every protocol or policy change.

## Scope

- Consolidate same-day bursts and superseded flip-flop chains in `design-docs/protocol-decisions.md` into concise active ADRs (decision, terse context, consequences), and remove pure release-packaging and mechanical-migration receipts covered by git history and release announcements.
- Move retired and superseded historical entries into `design-docs/protocol-decisions-archive.md` (with a clear archive header and cross-reference) so the active `design-docs/protocol-decisions.md` stays lean for mandatory full reads in Protocol Developer Mode.
- Update stale pre-v7.7.0 anchor names and dangling references (such as `ADR-002`) in retained active entries.
- Narrow the ADR entry rule in `ai/policies/ai-policy-meta.md` (`## Required Pre-action Checks`) so only architectural, behavioral, or contract changes require an ADR entry, exempting docs-only patches, count bumps, and mechanical rewrites.
- Confirm whether `AGENTS.md`, `ai/policies/ai-policy-design-docs.md`, `tests/test-docs-audit.sh`, and `support-files/validate-protocol.sh` need updates for the active-versus-archive boundary and `ADR-INDEX` scope.
- Leave `design-docs/specs/policy-loading-contract.md` and `design-docs/specs/spec-template.md` unchanged.

## Acceptance criteria

- Active `design-docs/protocol-decisions.md` size is reduced substantially (target to confirm during grilling, for example under `50 KB`) with zero loss of active architectural decisions.
- Retired and superseded historical ADRs are preserved in `design-docs/protocol-decisions-archive.md` rather than deleted silently.
- `ai/policies/ai-policy-meta.md` defines clear criteria for when a protocol change requires an ADR entry versus when it is exempt.
- `tests/test-docs-audit.sh`, `support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh`, `tests/run-all.sh`, and `markdownlint-cli2` all pass after the changes.

## Notes

- Audit findings recorded on `2026-12-10` across `design-docs/` (`3` files, `2,116` lines, `233,621` bytes total).
- Grill the split boundary, active size target, and `ai-policy-meta.md` ADR threshold before writing a plan (`plan the issue ai/issues/open/consolidate-and-archive-protocol-decisions.md`).

---
2026-12-10
Plan drafted at `ai/plans/consolidate-and-archive-protocol-decisions.md` after grilling settled the two-file split, receipt archiving, `50 KB` soft target, narrowed `ai-policy-meta.md` ADR rule, and `v7.21.2` PATCH release.
