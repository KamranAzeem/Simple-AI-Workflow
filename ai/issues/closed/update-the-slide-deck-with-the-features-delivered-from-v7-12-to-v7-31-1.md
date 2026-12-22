Reported: 2026-12-16
Reporter: Kamran Azeem
IssueType: Documentation
Severity: Human-to-decide (AI estimate: P3)
Size: Human-to-decide (AI estimate: M)
Label:
URL:
Blocked by:
Summary: Update the slide deck with the features and updates delivered from v7.12 to v7.31.1

Description:

Goal: bring `docs/simple-ai-workflow-slides.md` (and its diagrams and HTML build) in line with what v7.12.0 to v7.31.1 delivered. The documentation ticket `update-documentation-for-the-features-delivered-from-v7-12-to-v7-31-1.md` covers `README.md` and `docs/` and leaves the deck out, by the owner's direction.

Evidence (search of the slide Markdown on 2026-12-16; counts are line hits, so a hit can still be partial):

- No slide mentions these deliveries at all:
  - the docs-only light path and the `## Docs-Only Changes` section (v7.28.0);
  - the narrowed review gate (blocks only on Critical and Major) and proportional plan review (v7.27.0);
  - one-way `Blocked by:` gating, duplicate and trunk checks, and `URL:` sync (v7.17.0);
  - the Interactive Mode Guard and side-by-side contradiction re-asking (v7.16.1);
  - explicit security and compliance waivers in review reports (v7.16.0);
  - ticket shadows and the freeform `ai/notes/` and `ai/pending/` shapes (v7.18.2);
  - the "no remote edge cases" rule (v7.26.0);
  - the plain-words question rule (v7.23.2);
  - the handoff policy as a trigger plug-in (`handoff standards`, `claim and execute the handoff`) (v7.31.1);
  - the Bash 3.2 and PowerShell 7 rule for end-user helper scripts (unreleased).
- These are covered only in part and need a read against the current docs: the repair manifest shape (v7.18.2) and the five-files-per-run repair (v7.24.0, only "conservation manifest" appears), grilling and planning read the live files first (v7.25.0), the load-context release name (v7.30.0), the diary not read at boot (v7.23.0), the 15 KB full-read limit (v7.31.0), and the removal of the baseline commit (v7.29.0).
- Known stale wording: the slide line "Code-review policy: strict reviewer, full file set" and the speaker note about the old "full files" rule (v7.31.0); the "Coordination board" lines were updated in v7.31.1.

Acceptance criteria (draft, to be tightened when planned):

- Every delivery above is on a slide or is named as deliberately left out, with the reason.
- Stale wording is fixed.
- Slides follow `ai-policy-presentation.md`: body type at least 2.4rem, source-backed D2 diagrams, no speaker notes, and `bash support-files/audit-slides.sh` passes.
- The HTML deck is rebuilt only when the owner asks (on-request rule).

Notes:

- The owner does not want slide edits for now; this ticket waits for the owner to ask.
- Related open slide tickets: `multitool-vs-two-tools-slide.md` and `lost-in-the-middle-context-window-slide.md`. This ticket does not overlap them.

---
2026-12-16
Filed with the documentation update, from the owner's request to keep the slide deck out of that change and track it separately. Not planned.

---
2026-12-22
Completed (docs-only, no release tag, Markdown only; HTML deck not rebuilt per owner choice). Updated `docs/simple-ai-workflow-slides.md` through `v7.36.0` and post-`v7.36.0` ticket-move rule, updated `docs/slides/diagrams/src/project-brain.d2` (dropped `pending/`, marked `secrets/` ignored) and rebuilt `project-brain.svg`, folded in `lost-in-the-middle-context-window-slide.md` bullets on the compaction slide, and fixed stale reopen wording in `docs/workflow-guide.md`. Checks passed: `build-slide-diagrams.sh`, `markdownlint-cli2`, `test-docs-links.sh`, `test-docs-audit.sh`.
