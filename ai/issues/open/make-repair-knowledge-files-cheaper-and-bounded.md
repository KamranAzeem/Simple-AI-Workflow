Reported: 2026-12-11
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P1)
Size: Human-to-decide (AI estimate: L)
Label:
URL:
Blocked by:
Summary: Make `repair knowledge files` repair five files per run and move the repair rules out of the boot-loaded knowledge policy

Description:

Problem: a friend's project had 58 knowledge files of 15 KB to 30 KB each, some with garbage in them. The checkpoint recommends a repair at 50 files. At 50 or more countable files every file becomes a Repair Candidate (`STEP-PRESCAN-KNOWLEDGE-CORPUS`), and every file over 15,000 bytes is one anyway, so one run reads, backs up, rewrites, verifies, and reviews all of them.

A second cost: `load-context.md` loads `ai-policy-knowledge.md` (17,569 bytes) in full at every boot. Most of it is repair detail (the conservation contract, the pre-scan, the manifest template) that only `repair knowledge files` uses.

Goal: a repair run that does a fixed, small amount of work however many files need repair, and a boot-loaded knowledge policy that carries no repair detail.

Decided (2026-12-13):

- Each run: a metadata pre-scan over the whole store, then a batch of five files, then a full-read audit of those five, then write, verify, review, and replace on those five. The full read is inevitable for a full repair, so it happens one batch at a time. A store with 50 or more files is not special-cased down to fewer candidates, because such a store has likely gone unrepaired for a long time; it is repaired over successive runs. The report lists the files still waiting.
- At 50 or more files every file is read in full, five per run, even when the pre-scan marks it clean, because a clean pre-scan cannot see garbage text or duplicate facts. Below 50 the pre-scan skip stays. `deep` forces a full read at any size.
- A richer knowledge file header (what to write and what not to write, like the state-file headers) is a separate ticket (`knowledge-file-header-says-what-to-write-and-what-not-to-write.md`), because changing the header makes every existing file fail the header check.
- Each run picks failing files first (files the pre-scan marks failing), then filename order, so related files travel together and duplicates can merge in one run.
- The pre-scan gains a shape check: the header on line 1, exactly one H1 right after the header, each of `## Context`, `## Rule or Fix`, `## Why`, and `## Verify` exactly once in that order, and no bullet nested deeper than one level. Extra sections such as `## Examples` stay allowed, except the bookkeeping markers the pre-scan already flags (such as `## Evidence`). Anchor the check on the end of the header block, not a fixed line number, because the header ticket may change the header length. A false flag, such as a `#` comment inside a code fence, only costs one extra full read.
- At 50 or more files, each run writes its five files into its manifest, with `kept` for a clean file. The next run reads the earlier manifests in `ai/artifacts/knowledge-repair-*/` and skips any file they list. When every file is listed, the run reports "pass complete", and the next trigger starts a fresh pass. The folder name needs a run suffix for two runs on one date. `ai/artifacts/` is git-ignored, so a fresh clone starts a new pass.
- The 50-file threshold stays at 50 here; the user may raise it in a separate ticket after real use.
- Add the manifest disposition `cannot be split`. A later run skips a file whose most recent recorded disposition, in any earlier manifest, is `aborted unchanged` or `cannot be split`, and reports it. The user can name that file explicitly to retry it, and a successful retry overrides the skip.
- This ticket moves the repair rules (conservation contract, pre-scan, manifest template) out of `ai-policy-knowledge.md` into a second policy that only the repair procedure loads (`Mode: procedure`, `Load in: repair-knowledge-files`), the way `ai-policy-design-docs.md` works. It absorbs `move-knowledge-repair-detail-out-of-boot-loaded-policy.md`, which closes with this ticket. The boot-loaded policy keeps the daily-use rules and everything the checkpoint and `STEP-PROJECT-KNOWLEDGE-UPDATE` need.
- Step 11 limits the reviewer to the five old and new file pairs, the manifest, and the rename search. Minor findings still block approval until `restore-lean-workflow-and-simplify-docs-rules.md` changes that.
- No cost estimate, no cost tracking, and no question before a run; the trigger stays the approval.
- No store-size ceiling: splitting may raise the file count. Remove "keep the store at the 50-file review threshold" from the repair, and remove the `count -le 50` assertion from `tests/test-knowledge-repair-fixture.sh`.
- Model advice stays advice to the human, already in the docs and Project Knowledge: run the repair off-peak, and on a lower-cost model if the human chooses. No policy or procedure step selects or switches a model.
- Acceptance criteria carry no wording or prose pins.

Settled in planning:

- Retirement candidates (Done ticket shadows, executed plans, finished artifacts) do not count against the five; each run deletes them first.
- Manifest and backup folders are named `knowledge-repair-<YYYY-MM-DD>_<HH-MM>`.
- Remove the 49, 50, and 51 file checks and the `count -le 50` assertion from the fixture.
- The cap of five applies per store for `user` and `both`, and also to `deep` and to a named file or topic.

Acceptance criteria:

- A run over a store with more than five files to process repairs five and lists the rest as waiting.
- At 50 or more files, a file the pre-scan marks clean is still read in full.
- The pre-scan flags a file whose headings break the shape check (a missing, repeated, or out-of-order required section, or an H1 that does not follow the header) or that has a bullet nested deeper than one level.
- A later run continues with the waiting files and skips files that the earlier manifests of the current pass list.
- No repair rule or fixture check enforces a maximum store size.
- The existing Loop Cap applies to the batch; no new cap is added.
- The boot-loaded `ai-policy-knowledge.md` is smaller than 14,500 bytes, and the repair procedure still has every rule it needs.
- A protocol ADR entry records the batch rule and the move.
- `tests/test-knowledge-repair-fixture.sh`, `tests/test-policy-load-paths.sh`, `tests/run-all.sh`, `support-files/validate-protocol.sh`, and `support-files/validate-policy-authoring.sh` pass, and any new check tests structure, not prose.

Evidence: `ai/artifacts/2026-12-11_19-15_token-usage-increase-investigation-v7-8-0-to-v7-21-2.md` (local report).

Related: `ai/issues/closed/cap-review-and-fix-loops-in-shipped-procedures.md`, `ai/issues/closed/reduce-repair-state-and-knowledge-time-and-token-cost.md`, `ai/knowledge/boot-baseline-token-cost-levers.md`, `ai/issues/open/investigate-token-usage-increase-over-recent-releases.md`, `ai/issues/open/move-knowledge-repair-detail-out-of-boot-loaded-policy.md` (absorbed, closes with this ticket), `ai/issues/open/restore-lean-workflow-and-simplify-docs-rules.md`.

---
2026-12-13
Rewritten after review. Removed as stale or decided against: the review loop cap and the repo-wide search narrowing (both shipped in v7.22.0), the metadata pre-scan before full reads (shipped in v7.19.0), the token estimate, the cost report, the question before a run, and the model recommendation inside the procedure.

2026-12-13
Settled in a second round: pre-scan, then a batch of five with a full-read audit; later runs skip aborted and unsplittable files; the repair rules move out of the boot-loaded policy under this ticket, which absorbs the move ticket (Size estimate raised from M to L).

2026-12-13
Third round: added the `cannot be split` disposition, limited the step 11 reviewer, and chose a second procedure-loaded policy for the moved rules. The user does not trust a clean pre-scan, so every file is processed; the scope and the progress memory are open.

2026-12-13
Fourth round: at 50 or more files every file is read in full, five per run, and below 50 the pre-scan skip stays. The richer header moves to a separate ticket.

2026-12-13
Fifth round: progress is remembered through the earlier manifests, the threshold stays at 50, and the header ticket is filed.

2026-12-13
Sixth round: failing files first, then filename order; the pre-scan gains an H1 check and a bullet-depth check. Grilling complete; ready to plan.

2026-12-13
Seventh round: the pre-scan check widened from one H1 to the full heading shape, with extra sections still allowed.

2026-12-13
Plan: `ai/plans/repair-five-knowledge-files-per-run-with-a-separate-repair-policy.md` (review `APPROVED` after the count was restarted on 2026-12-13).
