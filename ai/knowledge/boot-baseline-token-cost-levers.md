> **Knowledge file.** This file stands on its own. Keep the facts, rules, reasons, and checks that belong to it; remove bookkeeping and duplicates. Run `repair knowledge files` when it passes 15 KB.

# Boot baseline token cost and where to trim

## Context

- Every session pays a fixed baseline before any task starts. It loads the entry file, the common policy, the load-context procedure, the knowledge policy, the three state files, the coordination file, the user settings, and every active expertise policy, all in full. Since v7.23.0 it does not read the latest daily checkpoint.
- The baseline is about 135 KB, roughly 34K tokens at 4 bytes per token. That is an estimate from byte sizes, not a tokenizer count.
- The largest items, in order: the common policy (about 46 KB), the progress file (about 27 KB), the load-context procedure (about 24 KB), the entry file (about 13 KB), the knowledge policy (about 12 KB, since the repair rules moved into a policy that only the repair procedure loads).
- Users on small subscription plans feel this baseline, and they feel the repair procedures more. One user asked for a slim edition of the protocol.

## Rule or Fix

- Do not fork or ship a slim edition. A second product needs its own tests, validators, sync script, docs, and decision records, and the common policy, procedures, and validators cross-reference each other.
- Do not trim the common policy for size alone. It was already cut about 35% (68.9 KB to 44.9 KB) by moving sections into on-demand policies and rewriting it rules-only. Later growth was 3%, all deliberate.
- Treat the remaining movable common material as not worth moving: the pre-work gate, the acceptance-criteria rules, and the linter list total about 4 KB, which saves about 1,000 tokens per session, and recorded decisions and pinning tests protect their place.
- Re-open the common policy only when a measured token count shows the baseline is the problem.
- Use these levers, largest first:
  - Shorten the progress file window. It holds 14 days of entries; about a third of its bytes are older than 7 days. Most entries are stubs that point to the diary, so shortening loses nothing. The original model let a small budget win over the window; the budget is now advisory, so age alone trims.
  - Keep the active expertise list short, because every listed policy loads in full.
  - Offer a minimal role preset and a short on-a-budget page in the docs.
- Advise users to run `repair state files` and `repair knowledge files` outside focus time and on a lower-cost model.
- Ask a requester what slim means before answering: fewer features, fewer tokens, or faster boot. Each has a different fix, and only the first one removes features.
- Look beyond the baseline when a user reports a cost spike. In one real case the baseline was the smaller cost; review rounds, whole-file reads of 70 to 90 KB source files, and a 115 KB product doc re-read per ticket dominated.
- Count a user's review reports first: the number of rounds, and which severities blocked approval.

## Why

- Procedures and domain policies load on demand, but the baseline does not. "It only activates what you need" is true for the first and false for the second.
- Education fixes confusion about features. It does not reduce tokens, so it does not answer a cost complaint.
- Trimming a file that is already rules-only and decision-pinned adds risk and gives a small saving.

## Verify

- Measure the baseline with `wc -c` over the boot files, then count tokens with a real tokenizer before deciding.
- Check the common policy's size history with `git log --follow` and `git show <rev>:<path> | wc -c`.
- Count progress file bytes older than the proposed window to size the saving.

## Caveats

- The byte figures are a snapshot and drift as the files change.
- Pulling a newer clone does not change a session that is already running, because the rules load when the session loads context. Judge a user's work by the version each session loaded.
