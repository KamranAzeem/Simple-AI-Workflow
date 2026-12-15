Reported: 2026-12-15
Reporter: Kamran Azeem
IssueType: Improvement/Refactor
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: S)
Label:
URL: <https://github.com/KamranAzeem/Simple-AI-Workflow/issues/15>
Blocked by:
Summary: Show the active workflow release version in the load context proof of load

Description:

ITEM WORKFLOW-VERSION in the proof of load reports only short commit hashes, for example `up to date (80b0257)`. A user cannot tell which release they run. That makes it hard to tell a user who reports a problem, such as high token use, whether their clone has a given fix.

Proposal:

- Show the active release in ITEM WORKFLOW-VERSION, from `git describe --tags --always` in the workflow clone, for example `v7.29.0-4-g80b0257`.
- Keep the existing up to date, updates available, ahead, and diverged outcomes, and the skip reasons.
- Use the same read-only, bounded rules as STEP-WORKFLOW-VERSION-CHECK, and take the skip path with the existing reason string when no tag is readable.

Acceptance criteria:

- The proof of load prints the release tag next to the short commit hash.
- A clone with no tags prints the short commit hash only, with no error.
- No new network call is added.

Related: closed GitHub #3 (version check at load context).

Pulled from GitHub issue 15 on 2026-12-15; the issue has no comments and no labels.

---
2026-12-15
Pulled from GitHub. Not planned yet. Evidence from a user case today: his clone release could only be found by asking for `git log -1`, because the proof of load printed a hash.

2026-12-15
Plan attached below. It was approved by peer review in round 3 of 3 (reviews 79 to 81), built, and approved by the implementation review in round 1 (review 82). Shipped as v7.30.0.

## Implementation Plan

# Plan: Show the active workflow release in the load context proof of load

Max review rounds: 3

## Goal

- Make ITEM WORKFLOW-VERSION print the release the workflow clone runs, so a user report can be matched to a release without asking for `git log`.
- Source: this ticket, GitHub issue 15.

## Evidence

- Read in full: the ticket and GitHub issue 15 (no comments, no labels), `ai/procedures/load-context.md`, the `2026-11-07` ADR, the v7.29.0 announcement, and the README banner (line 3).
- Reference search: `STEP-WORKFLOW-VERSION-CHECK` is named by `support-files/validate-protocol.sh` (presence check only); `tests/test-load-context-boot.sh` anchors do not include the outcome lines; no doc, slide, or test repeats an outcome line such as `up to date (`.
- Command results: `git describe --tags --long --always --abbrev=7` prints `v7.29.0-4-g80b0257`; on the tagged commit it prints `v7.29.0-0-g3680565`; in a clone made with `--no-tags` it prints `80b0257` and exits 0.
- Map freshness: outcome `changed` (advisory).
- The ticket's proposal says to skip when no tag is readable, while its acceptance criteria say an untagged clone prints the hash only; the acceptance criteria win.

## Depth

- Size `S`. One procedure step changes. Context plus acceptance criteria; plan review ran because the plan changes a procedure.

## Context

- The version check already compares local `HEAD` with `origin HEAD` and prints a short hash. The change swaps the local hash for the `describe` string and adds no network call. The remote side stays a short hash.

## Decisions (ADR)

1. Read the local release with `git -C "$WORKFLOW_AI_DIRECTORY" describe --tags --long --always --abbrev=7` inside `STEP-WORKFLOW-VERSION-CHECK`.
2. Print the `describe` string wherever the outcome lines printed the local short hash (`<local release>`), and keep the remote short hash.
3. An untagged clone prints the short hash only and is not skipped. Only a failed `describe` takes the skip path, with the reason `revision unreadable`.
4. Add `describe` to the permitted read-only operations, and allow its stdout as the one captured value the outcome line prints.
5. Ship as `v7.30.0` with an announcement, the README banner, and a GitHub Release.
6. Add one ADR entry and its `ADR-INDEX` line.

## Deltas

- `ai/procedures/load-context.md`: the version-check step.
- `design-docs/protocol-decisions.md`: the ADR entry and index line.
- `docs/announcements/v7.30.0.md`: new.
- `README.md`: the banner.
- No test, validator, or script changes.

## Acceptance Criteria

1. The version-check step reads the local release with the `describe` command. Proof: implementation review and the structural validators.
2. Every outcome line that names the local clone uses `<local release>`, and the remote part is unchanged. Proof: implementation review.
3. A clone with no tag prints the short hash only, with no error and no skip. Proof: implementation review and the recorded command result.
4. No network call is added; `describe` is a permitted read-only operation, and its stdout is the only captured value printed. Proof: implementation review.
5. A failed `describe` takes the skip path with `revision unreadable`. Proof: implementation review.
6. The ADR heading and its `ADR-INDEX` line exist and match. Proof: implementation review and `bash tests/test-docs-links.sh`.
7. The README banner links to `docs/announcements/v7.30.0.md`, which exists and lints clean. Proof: implementation review, `bash tests/test-docs-links.sh`, and markdownlint.

## Verification

- `bash support-files/validate-protocol.sh`, `support-files/validate-policy-authoring.sh ai/procedures/load-context.md`, `bash tests/test-docs-links.sh`, `markdownlint-cli2` on the changed Markdown, and `bash tests/run-all.sh`.

## Peer Review Log

- Round 1 of 3: CHANGES REQUESTED (3 Major), `ai/code-review-reports/2026-12-15_22-41_review-79.md`.
- Round 2 of 3: CHANGES REQUESTED (2 Major open), `ai/code-review-reports/2026-12-15_22-42_review-80.md`.
- Round 3 of 3: APPROVED (0 findings), `ai/code-review-reports/2026-12-15_22-43_review-81.md`.
- Implementation review, round 1 of 3: APPROVED (0 findings), `ai/code-review-reports/2026-12-15_22-54_review-82.md`.

## Risks and Rollback

- Risk: the `describe` string prints a custom tag from a fork. It is read-only and informational.
- Rollback: revert the squash commit.

## Close Sequence

- Repository: the workflow clone, base ref `master`, merge mode `direct`.
- Branch: `feature/show-workflow-release-in-proof-of-load`.
- Ticket: this local ticket closes in the branch commit; GitHub issue 15 closes after the merge, with the user's approval.
- Release: annotated tag `v7.30.0` on `master`, `git push origin master && git push origin v7.30.0`, and the GitHub Release; the drafts were approved before the files were written.
- Evidence of done: validator, docs-links, and the full suite pass on the branch and again on `master` after the merge.
