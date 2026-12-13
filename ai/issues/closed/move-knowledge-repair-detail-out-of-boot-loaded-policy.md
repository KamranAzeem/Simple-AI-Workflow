Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Move knowledge-repair detail out of the boot-loaded knowledge policy

Description:

Problem: `load-context.md` loads `ai-policy-knowledge.md` in full at every boot. It grew from 14,165 bytes (v7.18.0) to 17,449 bytes (v7.19.0), +3,284 bytes (about 820 tokens), mostly repair rules (the conservation contract, pre-scan, and templates) that only `repair knowledge files` uses.

Goal: keep the daily-use rules (lookup, header, thresholds) in the boot policy and load the repair detail only when a repair runs.

Decisions to settle while grilling:

- Move the repair contract and manifest template into `repair-knowledge-files.md` or a second policy loaded by that procedure.
- Keep every rule that `STEP-PROJECT-KNOWLEDGE-UPDATE` and the checkpoint need in the boot policy.
- Check `validate-policy-authoring.sh`, `test-knowledge-repair-fixture.sh`, and `test-policy-load-paths.sh` still pass.

Acceptance criteria:

- The boot-loaded knowledge policy is smaller than 14,500 bytes and the repair procedure still has every rule it needs.
- The repair fixtures and `tests/run-all.sh` pass; `validate-protocol.sh` passes.

Evidence: `ai/artifacts/2026-12-11_19-15_token-usage-increase-investigation-v7-8-0-to-v7-21-2.md` (local report).

Related: `ai/issues/open/make-repair-knowledge-files-cheaper-and-bounded.md`.

---
2026-12-13
Absorbed by `make-repair-knowledge-files-cheaper-and-bounded.md`, which now moves the repair rules out of `ai-policy-knowledge.md`. Do not plan this ticket separately; close it with that one.

---
2026-12-13
Closed with `make-repair-knowledge-files-cheaper-and-bounded.md` in `v7.24.0`. The boot-loaded knowledge policy is now 11,974 bytes (from 17,569), and the repair rules live in `ai-policy-knowledge-repair.md`.
