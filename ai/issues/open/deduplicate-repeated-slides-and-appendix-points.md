Reported: 2026-12-22
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL:
Blocked by:
Summary: Deduplicate repeated points across main slides and Appendix in `docs/simple-ai-workflow-slides.md`

Description:

Problem: a read-only audit of the `97`-slide deck on `2026-12-22` found repeated points across several main slides and Appendix sections.

Candidate groups to review with the owner before cutting:

1. **`ai/` out-of-band and not a vault** (slides `21`, `22`, `23`).
2. **Protocol, not a platform / one architect, one peer** (slides `24`, `28`, `29`, `30`).
3. **Not going faster / deliberate friction / no one-shot / no vibe coding** (slides `43`, `47`, `48`, `49`).
4. **JIT indexing / route the context** (slides `50`, `51`).
5. **Same proof message twice** (slides `55`, `57`).
6. **Appendix internal duplicates**:
   - `repair-knowledge-files`, `repair-state-files`, `post-compaction-recovery`, `Knowledge standards` in both `Appendix: Memory, 3 of 3` (`79`) and `Appendix: Maintenance, 1-2 of 3` (`87`, `88`).
   - `Design-docs policy` in both `Appendix: Memory, 2 of 3` (`78`) and `Appendix: Quality, 1 of 4` (`80`).
   - `Compliance` (`validation guard`, `evidence`, `not a certification`) in both `Appendix: Quality, 4 of 4` (`83`) and `Appendix: Compliance` (`91`).
   - `Coordination board` and `Handoff policy` in both `Appendix: Delivery, 2-3 of 3` (`85`, `86`) and `Appendix: Team` (`90`).

Acceptance criteria:

- Owner approves which groups to consolidate or drop.
- Approved cuts are applied in `docs/simple-ai-workflow-slides.md`, HTML deck is rebuilt, `support-files/audit-slides.sh` passes with `0` issues, and `markdownlint-cli2` + `tests/test-docs-links.sh` pass.

Related: `ai/issues/closed/fix-quality-discipline-inside-the-loop-and-dedupe-slides.md`, `docs/simple-ai-workflow-slides.md`.
