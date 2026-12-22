| Announcement |
| --- |
| **v7.36.0 (2026-12-22).** Added standalone trigger-loaded documentation policy (`ai-policy-documentation.md`) with Diátaxis classification, Well-Architected workload documents, and short how-to/runbook guides. Read the announcement: [docs/announcements/v7.36.0.md](docs/announcements/v7.36.0.md). |

# Simple AI Workflow

**Stop improvising with AI. Work the same predictable way every time.**

Simple AI Workflow is a small set of plain files that gives your AI assistant a protocol: the policies to load, the procedures to follow, the state to keep, and the review gates to pass. It is not a platform or a service. It is a repeatable way to work.

## Contents

- [The pain](#the-pain)
- [The solution](#the-solution)
- [Quick start](#quick-start)
- [What you get](#what-you-get)
- [What it is not](#what-it-is-not)
- [Works with any assistant](#works-with-any-assistant)
- [Origin](#origin)
- [Docs and slides](#docs-and-slides)

## The pain

Starting with an AI assistant from scratch creates the same friction every time:

- **No starting point:** You do not know where to start or what your first prompt should be.
- **Role and guardrail guesswork:** You guess which roles to assign (`Your role is ...`) and which restrictions to list (`You are not allowed to do X, Y, Z`), without knowing where that list comes from.
- **Prompt uncertainty:** Writing long, detailed setup prompts gives no proof that you covered every base, set guardrails properly, or wrote accurate instructions.
- **Git confusion:** You have to decide every time how to handle a repository: commit to `main`/`master`, branch, open a PR, or merge to trunk.
- **Project and customer onboarding:** You have no standard way to onboard one project directory or an entire customer folder spanning multiple repositories.
- **Workflow and knowledge chaos:** You struggle to manage the work flow and capture the knowledge generated during a session.
- **Hidden AI state:** You do not know where AI-managed files live, whether you can inspect or move them, or how to make sense of them.
- **Inconsistent behavior and team drift:** You lack a clean way to control assistant behavior, work the same way as teammates, and use or contribute to a team knowledge store.
- **No confidence or speed to value:** Working confidently, securely, effectively, efficiently, and uniformly is impossible from scratch: building that understanding of you, your flow, and your file shapes takes days to weeks, and no company, team, or customer will wait that long.

For why fast Day-1 AI demos break down on Day 2 and how portable repository state avoids single-vendor lock-in, see [why use a structured AI workflow](docs/why-structured-ai-workflow.md).

## The solution

I built Simple AI Workflow so you can start working with an AI assistant in five minutes instead of spending days or weeks writing setup prompts. Every policy, procedure, guardrail, and file shape is already written and ready to load.

Here is how the pieces fit together:

- **One personal folder (`~/.ai/`):** Keep a single `user-settings.md` file with basic facts about yourself and the CLI tools installed on your computer.
- **One project or customer file (`ai-customization.md`):** Run `sync --init --role <slug>` in your project or customer root, adjust under five lines of configuration, and pick the roles (expertise) you want the AI to follow there.
- **Guardrails from minute one:** Because the workflow policies and procedures already live in your central clone, your project is ready for real work immediately. If your team shares a knowledge repository, `load context` checks it at the start of every session.
- **Think before you build:** Before writing a single line of code, use `brainstorm` to open up options when no design exists yet, and use `grill me` to challenge assumptions one decision at a time.

Once initialized, every session follows the same repeatable loop:

```text
You: "load context using AGENTS.md protocol"
AI:  proof-of-load, active policies, and pending tickets.

You: "plan the issue ai/issues/open/example.md"
AI:  evidence, sharp questions, a plan, and a close sequence.

You: "implement the plan"
AI:  branch, failing test first, code, peer review, checkpoint, commit.

You: "checkpoint"
AI:  the three state files, daily diary, and knowledge review.
```

You can find the full command list in the [workflow guide](docs/workflow-guide.md#25-common-instructions).

## Quick start

Follow these seven steps once to wire up a new project or customer directory:

1. Clone this repository to a central location on your machine, for example `~/Projects/Simple-AI-Workflow`.
2. Create your personal folders: `mkdir -p "$HOME/.ai/settings" "$HOME/.ai/knowledge" "$HOME/.ai/skills" "$HOME/.ai/backups"`.
3. Create `$HOME/.ai/settings/user-settings.md` with basic info about you and your local tools (see [user settings](docs/user-settings.md)).
4. Pick a project or customer folder and initialize it from the clone: `./support-files/sync-agents-md.sh --init --target-path <dir> --role <slug>` (run `--list-presets` to see available roles, or see [setup](docs/setup.md) for Windows commands and manual steps).
5. Adjust `ai-customization.md` in that root if needed (usually zero to four lines for compliance, merge mode, or team keys).
6. Open the directory in VS Code and run `"bootstrap using AGENTS.md protocol"`.
7. Start every session after that with `"load context using AGENTS.md protocol"`.

Note: always type the full load phrase. A bare `"load context"` reads the assistant's own hidden memory instead of `AGENTS.md`.

Remember: a typical work cycle is file an issue, plan it, implement the approved plan, and checkpoint. Asking to file a ticket never starts planning on its own. When you later say `"implement the plan"`, that request counts as your approval for the branch, commits, push, and the close steps listed in the plan's `## Close Sequence` (such as merging to trunk, tagging, and releasing).

Upgrading from v7.6 or earlier? Follow the [v7.7.0 migration map](docs/announcements/v7.7.0.md#migration-map) and [setup](docs/setup.md#updating-an-existing-project).

This page explains the workflow in plain language; the protocol files (`AGENTS.md`, the policies, and the procedures) are the authoritative rules.

## What you get

### Setup

- Bootstrap, `sync --init --role`, `ai-customization.md`, and git identity setup give the assistant your rules and identity from the very first turn.
- `load context` also prints the release of your workflow clone, for example `up to date (v7.31.1-0-gb985fd0)`, and tells you when a pull is available. It never pulls for you.
- The helper scripts run on Linux, macOS (Bash 3.2), and Windows (PowerShell 7); see [setup](docs/setup.md).
- Read [setup](docs/setup.md) and the [customization guide](docs/ai-customization-guide.md) to tailor a project.

### Daily loop

- Every task follows the same order: load context, brainstorm or grill, plan the issue, implement the plan, run peer review, and checkpoint.
- `grill me` and `brainstorm` ask numbered questions in plain words, with an example and one recommended answer, and stop to ask you to switch to interactive mode when an autopilot session would auto-decline them.
- Checkpointing often saves your progress, diary, and lessons before the session grows too long. See the [workflow guide](docs/workflow-guide.md).

### Memory

- Three state files (`ai/state/`), project and user knowledge (`knowledge/`), handoffs, and daily checkpoints carry your context cleanly from one session to the next.
- Knowledge files follow one flat shape; see [knowledge standards](docs/workflow-guide.md#23-knowledge-file-standards-and-repair).
- The AI reads the protocol, state, settings, knowledge, and review files in full, and any other file in full only under 15,000 bytes; larger files are read in parts. See [token rationing](docs/workflow-guide.md#13-token-rationing--jit-context-loading).

### Quality

- Codebase examination and map refresh (fixed-shape `codebase-skeleton-map-<repo>.md` with CI/build entrypoints), design docs, documentation standards (`ai-policy-documentation.md`, triggers include `documentation standards`, `workload documentation`, `write a how-to`, `write a tutorial`, `write a runbook`, `reference documentation`, `write an explanation`), test-first development, upgrade-before-refactor guardrails (`ai-policy-refactoring-and-upgrading.md`), strict peer review (checking caller blast radius, CI/CD pipelines, testing, PR checks, and explicit waivers), and on-demand `SKILL.md` packages ([skills](docs/workflow-guide.md#24-skills)) keep quality consistent without bloating your context window.
- A review blocks only on Critical and Major findings, and every review loop stops after 3 rounds with a report of where it is stuck. A plan is reviewed only for a protocol change, a large ticket (`L` or `XL`), or an architectural change; you approve any other plan yourself.
- Commands: `"peer review"`, `"codebase examination"`, `"codebase refresh"`, `"update design documents"`, `"grill me"`, `"brainstorm"`, `"refactor"`, `"upgrade"`.

### Triage

- Rank open pull requests (`"triage prs"`) and mixed local plus upstream issue backlogs (`"triage issues"`) read-only before reviewing or planning, using your configured provider CLIs (`gh`, `glab`, `az`).
- Checks targeted files and trunk history, puts verified security fixes and blocking dependencies first, flags stale, superseded, obsolete, or invalid items, and writes bulleted reports to `ai/artifacts/`. See [PR and open-issue triage](docs/workflow-guide.md#26-pr-and-open-issue-triage).

### Delivery

- Track work in local files or your external tracker, choose `direct` or `pr` merge mode, keep main/master branch-gated, and scrub outbound text before anything leaves the project.
- Before it files or plans a ticket, the AI checks open tickets, upstream issues, and recent trunk history for duplicates and work that already landed. A ticket with an unresolved `Blocked by:` prerequisite is not planned unless you override it.
- A change that touches only the docs files you list under `## Docs-Only Changes` in `ai-customization.md` needs no plan and no review; see the [customization guide](docs/ai-customization-guide.md#docs-only-changes).
- Hand work to a second assistant with a reviewed handoff. Only a session that works on a handoff uses the coordination board.
- Commands: `"file an issue: <summary>"`, `"list issues"`, `"close issue <file or #N>"`, `"create handoff"`, `"claim and execute the handoff at <path>"`.

### Maintenance

- Keep your stores healthy over months of work: repair state or knowledge files (a knowledge repair handles five files per run; run repairs and housekeeping outside focus time on a lower-cost model), run on-demand housekeeping over working files under `ai/` (`artifacts/`, `plans/`, `notes/`, review reports, and more — skipping state, knowledge, secrets, policies, procedures, and skills, and never deleting without approval), back up `ai/` with `"backup ai"`, recover deleted files with `"restore ai"`, or reload rules manually after compaction.
- Commands: `"repair state files"`, `"repair knowledge files"`, `"run housekeeping"`, `"run full cleanup"`, `"clean up ai directory"`, `"backup ai"`, `"restore ai"`, `"run post-compaction recovery procedure"`.

Compaction replaces a long session with a summary, and the rules can drop out of the window. Recovery loads them back from disk.

![Context window at the start, before compaction, after compaction, and after recovery](docs/slides/diagrams/compaction.svg)

### Team

- Teams can share an optional Git repository with `knowledge/` and `skills/` by setting `Team AI Directory` and `Team AI Knowledge Repository` in `ai-customization.md`.
- A one-reviewer PR gate is the trust boundary; contribute a lesson with `"update team knowledge"`. See [v7.1.0](docs/announcements/v7.1.0.md) and [v7.2.0](docs/announcements/v7.2.0.md).

## What it is not

- **Not a platform or a driver lock-in.** It is plain files. Any assistant can read them. VS Code is the recommended home; multi-assistant is a capability, not the pitch.
- **Not a replacement for your judgment or autonomy.** The AI follows the procedures; you decide, approve, and merge. It does not run in loops or choose goals.
- **Not a heavy install.** No service, no package manager, no admin rights. A clone, two files, and a command.

## Works with any assistant

The protocol is editor- and model-agnostic. The same files work with Copilot, Claude, Gemini, DeepSeek, ChatGPT, or a local model. That matters when a quota runs out, a project moves to another machine, or you change tools.

Think of a road trip with several drivers. One assistant drives, hits a limit, and checkpoints. The next reads the same state files and continues. Nothing is lost, because the state lives in the project, not in the assistant.

This is a design feature, not the main idea. The main idea is the fixed shape. For the full comparison, see [how the assistants store context and how this workflow fits](docs/simple-ai-workflow-compared-to-all-ai-assistants-out-there.md).

## Origin

I built this for myself, to stop improvising with AI. The idea started with my friend [Muddassar Muneer](https://github.com/mudassarmuneer), who showed me a workflow he had built for AI assistants. I kept two ideas from it, state management and handoffs, and built the rest as one self-standing protocol.

## Docs and slides

- [Why use a structured AI workflow](docs/why-structured-ai-workflow.md): Day-1 demos vs. Day-2 maintenance, silent regressions, and vendor independence.
- [Workflow guide](docs/workflow-guide.md): the reference manual.
- [AI Customization Guide](docs/ai-customization-guide.md): expertise, traits, compliance, merge policy.
- [Customization presets by role](docs/examples/customization-presets/): ready-to-copy starting points for the roles in the presets directory.
- [Setup](docs/setup.md): Windows paths, the manual steps, and updates.
- [Compliance guide](docs/compliance-guide.md).
- [How policies work](docs/how-policies-work-in-this-workflow.md).
- [Policy influence on AI work](docs/policy-influence-on-ai-work.md).
- [Custom policy how-to](docs/custom-policy-howto.md).
- [Mobile apps policy guide](docs/ai-policy-mobile-apps-guide.md).
- [Post-compaction reload trigger setup](docs/post-compaction-reload-trigger-setup.md).
- [Protocol validation](docs/protocol-validation-system.md).
- [Codebase examination](docs/codebase-examination-guide.md).
- [AI provider selection](docs/ai-provider-selection-guide.md): choosing a provider and the Kilo Code path.
- [Multi-agent runbook](docs/multi-agent-runbook.md): a three-assistant walkthrough.
- [Learning session runbook](docs/example-learning-session-runbook.md): a prompt-first walkthrough.
- [Personas](docs/personas/): example traits for an architect reviewer, a mentor, and a security specialist.
- [Skills example](docs/examples/skills/example-skill/SKILL.md).
- [Examples](docs/examples/): customizations, handoffs, knowledge, and skills.
- [Azure companion-architect exercises](docs/exercises/azure-companion-architect/index.md): six labs that teach the AI as a companion architect.
- [Full slide deck (Google Slides, live)](https://docs.google.com/presentation/d/1BC-nLimx3fASWiHohiTiNQSeTKolHDM_AJiCt-IrhKU/edit?usp=drive_link), under a Creative Commons license.
- [Markdown slides](docs/simple-ai-workflow-slides.md).
- [HTML slides](docs/slides/simple-ai-workflow-slides.html).
- [Release announcements](docs/announcements/).
