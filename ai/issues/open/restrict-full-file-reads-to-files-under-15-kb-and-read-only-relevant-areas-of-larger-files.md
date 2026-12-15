Reported: 2026-12-15
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: P1
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Restrict full file reads to files under 15 KB and read only the relevant areas of larger files

Description:

The protocol makes the AI read every file it reasons about in full, line 1 to the end. On a project with large source files and documents this is the biggest avoidable token cost. The owner marks this ticket P1 and urgent, and will polish the text before planning.

Requested change (owner's words, lightly edited):

- Allow a full read only for a file smaller than 15 KB.
- For a file of 15 KB or more, read only the relevant areas, and keep reading areas until the information the task needs from that file is correctly collected.

Assumption: "15 k" means 15,000 bytes, the same figure the knowledge policy uses for its file-size review. Confirm when polishing.

Where the rule lives today:

- `AGENTS.md`, `TIER READ-FIRST-RULES`: `Full File Reads` ("Read every file you reason about in full, line 1 to EOF"), `No Sliced Evidence` (never truncate investigation output with `head`, `tail`, or `-N`), and `Auditable Reads` (state the file and its line count when a read drives a decision).
- `ai-policy-common.md`: Non-Negotiables 2 and 3, and the Investigation Contract line "Follow the Full File Reads mandate for your reads".
- `ai-policy-code-review.md`: "Examine the full file(s) or module(s) the diff touches".
- `ai-policy-codebase-examination.md`, `## Evidence Read`: "reading in full every file the ticket or topic names", plus every live file a reference search finds.
- `PROCEDURE LOAD-CONTEXT`: "Never truncate an operational full read", and the policy files that load in full at boot.
- Checks that name these rules: `support-files/validate-protocol.sh` and `tests/test-policy-shape.sh`.

Evidence of the cost (a user case, 2026-12-15):

- One heavy day ran 27 peer reviews and 11 helper agents in one morning session, about 43M cache-read tokens.
- Reviewers read source files of 70 to 90 KB in full, and a 115 KB product document was re-read for every ticket.
- A reviewer that reads ten such files spends over 100k tokens before it writes anything.
- The saved investigation report is in `ai/artifacts/` (the friend token-use report).

Points to settle when polishing:

- Which files stay full reads whatever their size. Protocol files that the AI must follow whole (`AGENTS.md`, the common policy at 47 KB, and the loaded domain policies) and the three state files exceed or approach 15 KB, so the rule needs an explicit exemption or a different treatment for them.
- What "relevant areas" and "correctly collected" mean in a way a model can follow without guessing: for example a search for the named symbols first, then the surrounding sections, then more ranges until each fact the task needs is covered.
- How the rule changes `No Sliced Evidence`, which now forbids `head`, `tail`, and `-N` on investigation output, and `Auditable Reads`, which asks for a line count.
- How the review scope changes: the review policy asks reviewers to examine the full file the diff touches, and the evidence read asks for every referenced file in full.
- Whether the knowledge lookup ("read every matching file in full before acting") follows the same limit.
- Related tickets: `ai/issues/open/trim-the-protocol-decision-store-to-its-size-target.md` (the protocol decision store, now 74 KB, is read whole in Protocol Developer Mode).

Acceptance criteria (draft, to be tightened):

- The read rule states the 15 KB threshold, the full read below it, and the relevant-areas read above it, in one place; the other policies point to that place.
- The rule says when a partial read is complete enough to act on, and names the exempt files.
- The check scripts and tests that name the old rule are updated.
- The change reaches downstream projects through the sync of `AGENTS.md`, so the release notes say so.

---
2026-12-15
Filed from the owner's request. Not planned yet. Duplicate scan found no overlapping local or GitHub ticket; the related decision-store ticket is linked above.
