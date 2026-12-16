Reported: 2026-12-16
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Update README.md and docs/ for the features and updates delivered from v7.12 to v7.31.1, excluding the slide deck

Description:

Goal: make `README.md` and the prose under `docs/` describe what v7.12.0 to v7.31.1 delivered. The slide deck is out of scope by the owner's direction; `update-the-slide-deck-with-the-features-delivered-from-v7-12-to-v7-31-1.md` tracks it.

Evidence (read on 2026-12-16): all 34 announcements from `docs/announcements/v7.12.0.md` to `v7.31.1.md` were read, then `README.md`, `docs/workflow-guide.md` (sections 3 to 26), `docs/setup.md`, `docs/protocol-validation-system.md`, `docs/ai-customization-guide.md`, `docs/custom-policy-howto.md`, `docs/how-policies-work-in-this-workflow.md`, `docs/policy-influence-on-ai-work.md`, `docs/multi-agent-runbook.md`, and the heading structure of the other guides. Most deliveries (restore ai, triage, codebase refresh and maps, refactoring policy, repair at five files, docs-only path, review gate, 3-round cap, no remote edge cases, evidence read, handoff board) are already in the workflow guide. The gaps are:

- Full-read limit (v7.31.0): no doc says that protocol, state, settings, knowledge, review, and notes files are read in full and other files are read in full only under 15,000 bytes.
- Plain-words questions (v7.23.2) and numbered, titled grilling questions with one recommended answer (v7.12.0): not described.
- Interactive Mode Guard: the guide says it only inside the issue section; the README and the intent-alignment section do not.
- Release name printed by load context (v7.30.0): the update check is described without it.
- No baseline commit; dirty `ai/` files ride onto the branch; stop on a dirty file outside `ai/` (v7.29.0): not described.
- Handoff policy as a trigger plug-in (`handoff standards`, `claim and execute the handoff`, v7.31.1), and the policy trigger list in the customization guide, which also lacks `triage standards`, `presentation standards`, `refactor`, and `upgrade`.
- The common-instructions table lacks `"create handoff"`, `"claim and execute the handoff at <path>"`, `"codebase refresh"`, `"refactor"` and `"upgrade"`, `"file an idea"`, and `"implement issue #N"`.
- The README does not mention the docs-only path, the narrowed review gate, duplicate and `Blocked by` checks, handoffs, or the release name check.
- `setup.md`: the post-upgrade repair step says `global`, while the repair scope words are `user` and `both`; it does not say that an announcement tells you when a sync is needed; it has no platform note (Linux, macOS with Bash 3.2, Windows with PowerShell 7).
- `protocol-validation-system.md`: 12 test scripts are not listed, one bullet describes a legacy-phrase guard that no test has, and it has no maintainer note on the decision-entry rule and the decision store split (v7.12.1, v7.21.2).

Acceptance criteria:

1. `docs/workflow-guide.md` describes each gap above that belongs to it, in the section where a reader looks for it, and does not repeat a rule the guide already states.
2. `README.md` names the docs-only path, the review gate and round cap, duplicate and `Blocked by` checks, handoffs, and the release name check in the matching "What you get" groups, with the command phrases.
3. `docs/setup.md` uses `user` and `both`, says when a sync is needed, and gives the platform note.
4. `docs/ai-customization-guide.md` lists every policy trigger phrase that exists in `ai/policies/`.
5. `docs/protocol-validation-system.md` lists every script in `tests/` and holds the maintainer note.
6. No file under `docs/slides/`, `docs/simple-ai-workflow-slides.md`, `docs/ai-customization.md`, `docs/user-settings.md`, or `docs/examples/` changes.
7. `markdownlint-cli2` and `bash tests/test-docs-links.sh` pass on the changed files.

This is a docs-only change under `## Docs-Only Changes` in `ai-customization.md`: the ticket is the spec, with no plan and no review.

---
2026-12-16
Filed from the owner's request to go through v7.12 to the latest release, find the delivered features and updates, and update the documentation without the slide deck. The duplicate scan found no overlapping local ticket.

---
2026-12-16
Done on `feature/update-documentation-for-the-features-delivered-from-v7-12-to-v7-31-1` as a docs-only change (no plan, no review). `README.md`, `docs/workflow-guide.md`, `docs/setup.md`, `docs/ai-customization-guide.md`, `docs/custom-policy-howto.md`, and `docs/protocol-validation-system.md` changed. While reading, the same pass also fixed old "global" scope wording and the missing user skills root in the guide, a stale compliance sentence in the customization guide, and the stale team skills path. `markdownlint-cli2` and `tests/test-docs-links.sh` pass; no slide file, `docs/ai-customization.md`, `docs/user-settings.md`, or `docs/examples/` file changed. Closed with the merge; the slide deck is tracked in `update-the-slide-deck-with-the-features-delivered-from-v7-12-to-v7-31-1.md`.
