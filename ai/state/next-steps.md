<!-- STATE-FILE-HEADER: next-steps.md START -->
**State-file header. Source: `ai-policy-common.md`, section `## State File Ownership Protocol`, subsection `### Canonical State-File Headers`. Canonical; copy verbatim; do not edit.**

- **Write only:** open items only, oldest first, one item per line; no commands, implementation steps, investigation notes, or rationale.
- **Delete on done:** remove each item when it is finished; never keep completed items or history.
- **Never drop:** an unfinished item stays until it is done.
- **Brevity:** at most three short bullets per item.
- **Size:** counted in the shared state-file budget in `ai-policy-common.md`. Delete completed items; if open items still exceed the budget, keep them and report the overage. Never drop an unfinished item.
- **Writer:** only the project-root orchestrator writes this file; other agents report on the coordination board.
- **Repair:** if this block is missing or does not match the policy, run `repair state files`. Never rewrite it by hand.

<!-- STATE-FILE-HEADER: next-steps.md END -->

## Pending

- Parked by the user (ignore for now): decide whether the prose anchors in `support-files/validate-protocol.sh` (for example "six or fewer hyphen-separated segments") stay; they are validator checks, outside the test cleanup.
- Rebuild the HTML slide deck when you next ask for it; after the full-read change it still says "full files", and after v7.31.1 it still has the old board line (an accepted lag).
- Plan the slide update when the owner asks for slide edits. `ai/issues/open/update-the-slide-deck-with-the-features-delivered-from-v7-12-to-v7-31-1.md`
- Consider lightweight C4 diagram levels (`Context`, `Container`, `Component`) inside `hld` and `lld` if architecture diagram consistency becomes a pain point.
