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

2026-12-15
Grilled in two rounds; the owner settled these decisions (they replace the open points and the draft criteria above where they differ):

- Rule: a file under 15,000 bytes is read in full to the end, as today. For a file of 15,000 bytes or more the AI reads only the relevant parts, by any method it chooses, until every fact the task needs from that file is found. It states the line ranges it read and never concludes anything about text it did not read.
- Bulk types: log-like bulk data (logs, dumps, large JSON, CSV) may be searched at any size, as the current rule already allows. Any other file under 15,000 bytes is a full read.
- Size check: the rule names no command. The AI checks the size with the harness's file-info tool when it has one, and otherwise with the active shell's own size command, so the rule works on any OS.
- Always full: files the protocol tells the AI to load at boot or recovery (`AGENTS.md`, policies, procedures, the three state files, the coordination file, user settings) stay full reads at any size.
- Where: rewrite the three bullets in `AGENTS.md` TIER READ-FIRST-RULES in place, adding no lines (the file has 157 of 160 allowed lines), and keep the names Full File Reads, No Sliced Evidence, and Auditable Reads, which `validate-protocol.sh` and `tests/test-policy-shape.sh` pin. Add one clause that the 15 KB rule governs every "in full" wording elsewhere except the boot loads, and reword two phrases: the review policy's "Examine the full file(s) the diff touches" and the evidence read's "reading in full every file the ticket names". Leave the common policy pointer lines alone.
- No Sliced Evidence keeps its ban on cutting command output that must be checked in full; Auditable Reads asks for the line ranges read on a partial read.
- Release: v7.31.0 (MINOR), with an ADR entry that amends the 2026-08-25 entry "Full file reads are an unconditional mandate", an announcement that tells users to run the sync because `AGENTS.md` changes, and the README banner. Drafts go to the owner before the final files are written.
- Proof: implementation review, `validate-protocol.sh`, and the policy-shape test. No new test pins the wording.
- Not covered: the boot step that measures state-file sizes with `wc -c` on POSIX stays as it is.

2026-12-15
Second grilling pass, settled by the owner. These replace the "Always full" and "Where" bullets above where they differ:

- Always read in full at any size: protocol files (`AGENTS.md`, policies, procedures, skills), the customization file, user settings, the three state files, the coordination file, handoffs, knowledge files in the three stores, review reports, notes, and any file a procedure step names for a full read (the boot and recovery loads, the repairs, and the decision store in developer mode). The knowledge lookup stays "read every matching file in full".
- The AI decides by the 15,000-byte rule for every other file it reads: source, docs, configs, logs, artifacts, daily checkpoints (their existing read-on-demand rule is unchanged), and a knowledge file stored outside the stores (an ordinary work file). No new checkpoint check is added; the existing housekeeping line already reports a knowledge file over 15,000 bytes.
- Three phrases are reworded, not two: the review policy's "Examine the full file(s) the diff touches", and both "read in full" phrases in `## Evidence Read` of the codebase-examination policy. The matching sentence in `docs/codebase-examination-guide.md` is updated.

2026-12-15
Plan attached below. Approved by peer review in round 3 of 3 (reviews 83 to 85). It also rewords the handoff item, the codebase-examination tier label, and three user-doc lines that promised a full read.

2026-12-15
Implemented for v7.31.0 on `feature/limit-full-reads-to-protocol-files-and-small-files`; implementation review 86 APPROVED in round 1; validator 8/8, suite 34/34. Closed with the merge.

## Implementation Plan

### Goal

- Cut the token cost of reading large work files, without changing how protocol, state, settings, knowledge, review, and notes files are read.

### Decisions (ADR)

1. Rewrite the three bullets Full File Reads, No Sliced Evidence, and Auditable Reads in `AGENTS.md` in place. Keep their names, add no lines, and leave the common policy untouched.
2. Always read in full at any size: protocol files (`AGENTS.md`, policies, procedures, skills), the customization file, user settings, the three state files, the coordination file, handoffs, knowledge files in the project, user, and team stores, review reports, notes, and any file a procedure step names for a full read.
3. Read every file outside that list in full when it is under 15,000 bytes, except log-like bulk data. At 15,000 bytes or more, or for log-like bulk data, read only the parts the task needs, by any method, until every fact the task needs is found. State the line ranges read. Draw no conclusion from text not read.
4. The size comes from the harness's file-info tool, or else from the active shell's own size command. The rule names no command.
5. Keep the ban on truncating command output with `head`, `tail`, or `-N` when it must be checked in full.
6. Reword the conflicting phrases: the review policy, the codebase-examination policy and its guide, the handoff policy, `docs/workflow-guide.md`, and the slide Markdown. The HTML deck is not rebuilt, as the on-request rule allows.
7. Add no test that pins the wording, no new checkpoint check, and no change to the boot size step.
8. Ship as `v7.31.0` (MINOR), with an ADR entry that amends 2026-08-25, an announcement that tells users to run the sync, the README banner, and a GitHub Release.

### Deltas

- `AGENTS.md`: the three bullets, in place.
- `ai/policies/ai-policy-code-review.md`: step 2 of `## Scope Discipline` examines the file or module the diff touches under the `AGENTS.md` rule.
- `ai/policies/ai-policy-codebase-examination.md`: the two "read in full" phrases in `## Evidence Read` reworded; the tier label is "Level 2: File Contents".
- `ai/policies/ai-policy-handoff.md`: item 3 reads "List the files to read, in order."
- `docs/codebase-examination-guide.md`, `docs/workflow-guide.md`, `docs/simple-ai-workflow-slides.md`: the lines that promised a full read reworded.
- `design-docs/protocol-decisions.md`: new `## 2026-12-15: Full file reads cover protocol files and work files under 15 KB` entry and its `ADR-INDEX` line.
- `docs/announcements/v7.31.0.md` new; `README.md` banner on line 3.

### Acceptance Criteria

1. The Full File Reads bullet names the always-full set, the named-step reads, and the under-15,000-byte rule with the log-like exception.
2. The No Sliced Evidence bullet states the partial read at 15,000 bytes or more, the size source with no command named, the no-conclusion rule, and the command-output ban.
3. The Auditable Reads bullet asks for the line count on a full read and the line ranges on a partial read.
4. The three bullet names stay, `AGENTS.md` stays within its caps, and the pinned pointer lines are unchanged.
5. No policy or procedure still forces a full read of a work file.
6. The guide, the workflow guide, and the slide Markdown no longer promise a full read of a work file.
7. The ADR heading and its `ADR-INDEX` line exist and match.
8. The README banner links to `docs/announcements/v7.31.0.md`, which exists and tells users to run the sync.

### Peer Review Log

- Plan review round 1 of 3: CHANGES REQUESTED (6 Major), review-83; all six fixed.
- Plan review round 2 of 3: CHANGES REQUESTED, review-84; fixed or accepted as recorded.
- Plan review round 3 of 3: APPROVED (0 findings), review-85.
- Implementation review round 1 of 3: APPROVED (0 findings), review-86.

### Risks and Rollback

- Risk: a partial read can miss a fact outside the parts read; the stated line ranges and the no-conclusion rule limit it, and nothing proves the rule is followed.
- Risk: a project that has not run the sync keeps the old `AGENTS.md` rule; the announcement says to run the sync.
- Risk: the committed HTML slide deck keeps the old "full files" phrase until the user asks for a rebuild (accepted lag).
- Rollback: revert the squash commit.

### Close Sequence

- Repository: the workflow clone, base ref `master`, merge mode `direct`; branch `feature/limit-full-reads-to-protocol-files-and-small-files`.
- Release: v7.31.0 after the user approves the drafts; annotated tag on `master`, push `master` and the tag, publish the GitHub Release.
