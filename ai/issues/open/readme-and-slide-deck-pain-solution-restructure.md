Reported: 2026-12-06
Reporter: Kamran Azeem
IssueType: Documentation
Severity: P2
Size: L
Label:
URL:
Summary: Restructure README and slide deck around Pain, Solution, and How-to-Use

Description:

## Problem

First-time visitors landing on `README.md` or opening `docs/simple-ai-workflow-slides.md` do not immediately see the Day-1 AI setup pain this workflow solves, how quickly they can onboard (`sync --init --role` and `bootstrap`), or how day-to-day operations look in practice. `README.md` also leads with a large `v7.7.0` migration table above the table of contents.

## Scope

- Restructure `docs/simple-ai-workflow-slides.md` into three main sections plus `Appendix`:
  - `Part 1: The Pain`: cover all 17 pain points clearly and without softening, split across 4 to 5 slides to respect the `2.4rem` body scale and zero-overflow rule:
    1. Where to start.
    2. What your first prompt should be.
    3. Which roles to assign (`Your role is ...`).
    4. Which guardrails to set (`not allowed to do X, Y, Z`) and where that list comes from.
    5. Writing long, detailed setup prompts with no way to verify coverage, guardrail accuracy, or prompt quality.
    6. How to work with a Git repo (commit to main/master, branching strategy, PR vs. direct merge).
    7. How to onboard a project directory with AI.
    8. How to onboard a customer (all customer-related projects) with AI.
    9. How to manage the workflow.
    10. How to manage information and knowledge generated during a session.
    11. Where AI-managed files live, whether you can inspect or move them, and how to make sense of them.
    12. How to manage the behavior of your AI assistant.
    13. How to work the same way across a team.
    14. How to use and contribute to a team knowledge store.
    15. How to work confidently, securely, effectively, efficiently, and uniformly.
    16. Why setting up AI from scratch (understanding you, flow, file shapes) takes days to weeks.
    17. Why companies, teams, and customers will not wait days or weeks for AI alignment.
  - `Part 2: The Solution`: open with "Enter Simple-AI-Workflow" (5-minute onboarding because policies, procedures, guardrails, and file shapes already exist; `~/.ai/` user settings + tools; `sync --init --role ...` customization in project/customer root; under 5 configuration lines + expertise/roles; ready in minutes instead of days/weeks; team knowledge repo scanned on `load context`), followed by a simple 7-step setup slide (clone workflow, create `~/.ai/` subdirs, create `user-settings.md`, run `sync --init --role ...`, adjust `ai-customization.md`, open VS Code and run `bootstrap using AGENTS.md protocol`, start working). Keep `Solution: Concepts`, `Solution: The Workflow`, and `Solution: Proof` as light transition sub-sections inside `Part 2`, and cover `brainstorm` and `grilling` prominently in `Part 2`.
  - `Part 3: How to Use This Workflow`: group the 14 day-to-day operations across 5 walkthrough slides with prompt-and-outcome bullets and screenshot slots noted in speaker notes for later:
    1. Start a session (`load context using AGENTS.md protocol`) and capture notes.
    2. Intake, ideas, `brainstorm`/`grill me`, and planning (`file an issue`, `file an idea`, `plan the issue`).
    3. Examine, design docs, implement, and review (`examine this codebase`, `update design documents`, `implement the plan`, `peer review`/`code review`/`PR review`).
    4. Checkpoint, update knowledge (`update project/user/team knowledge`), put a task on hold to start another, and handoff (`create handoff`).
    5. Keep the workspace healthy (`repair state files`, `repair knowledge files`).
    Frame `create notes` and putting a task on hold as normal AI-handled work without claiming dedicated external policy or procedure triggers.
  - Omit the boot-time indexing-vs-full-read detail for team knowledge in the intro framing.
- Simplify `README.md` (keeping the 250-line cap) into an intuitive landing page following Pain -> Solution -> Quick Start (`sync --init --role`), covering `brainstorm` and `grilling`, tightening `## What you get` (`### Setup` through `### Team`) to concise two-bullet summaries linking to `docs/workflow-guide.md`, and replacing the `v7.7.0` migration table with a one-line pointer to `docs/announcements/v7.7.0.md` and `docs/setup.md`.
- Rebuild `docs/slides/simple-ai-workflow-slides.html` and update `ai/knowledge/slide-deck-visual-system.md`.
- Update affected tests (`tests/test-readme-shape.sh`, `tests/test-scope-migration.sh`, `tests/test-docs-audit.sh`) to replace `README.md` migration-table checks and remove heading/prose ceremony for `README.md` and `docs/simple-ai-workflow-slides.md`, keeping only mechanical checks (line cap, link verification, HTML rebuild sync, manifest/32px checks, derived counts, and retired/banned-token checks); `tests/test-slides.sh` retirement into `tests/test-docs-audit.sh` is already completed on `master` in `4d438e8`, and broader doc-test prose cleanup is tracked in `ai/issues/open/retire-ceremonial-prose-assertions-in-doc-tests.md`.
- Merge directly to `master` as a docs-only update with no release tag or announcement.

## Acceptance criteria

- `README.md` stays at or under 250 lines, covers all 17 pain points, "Enter Simple-AI-Workflow", `brainstorm`, `grilling`, and `sync --init --role` Quick Start, replaces the `v7.7.0` migration table with a pointer to `docs/announcements/v7.7.0.md` and `docs/setup.md`, and all local links resolve.
- `docs/simple-ai-workflow-slides.md` uses blue `section-slide` dividers only for `Part 1: The Pain` (4 to 5 slides covering all 17 pain points), `Part 2: The Solution` (5-minute value pitch, 7-step setup slide, `brainstorm`/`grilling`, and light `Solution: Concepts`, `Solution: The Workflow`, `Solution: Proof` sub-sections), and `Part 3: How to Use This Workflow` (5 grouped walkthrough slides with speaker-note screenshot slots).
- `ai/knowledge/slide-deck-visual-system.md` reflects the three-part structure and light `Solution:` sub-sections without breaking `ai-policy-knowledge.md` rules.
- `docs/slides/simple-ai-workflow-slides.html` matches a fresh `support-files/build-slides-html.sh` build, `support-files/audit-slides.sh` reports 0 overflow, and changed/new slide PNGs from `support-files/render-slides-preview.sh` pass visual inspection.
- `tests/test-readme-shape.sh`, `tests/test-scope-migration.sh`, `tests/test-docs-audit.sh`, `markdownlint-cli2`, `support-files/validate-protocol.sh`, and `bash tests/run-all.sh` pass.

---
2026-12-06
Plan drafted at `ai/plans/readme-and-slide-deck-pain-solution-restructure.md` after 5-round grilling.
