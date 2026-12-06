| Announcement |
| --- |
| **v7.12.6 (2026-12-04).** Both sync scripts now keep legacy `team-knowledge` and `lessons` backups in separate subdirectories so same-named files never overwrite each other. Read the announcement: [docs/announcements/v7.12.6.md](docs/announcements/v7.12.6.md). |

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

## The solution

Enter Simple-AI-Workflow. It gets you up and running in five minutes instead of days or weeks because every policy, procedure, guardrail, and file shape is already defined.

- **One personal folder (`~/.ai/`):** Keep one `user-settings.md` with basic facts about you and the tools on your machine.
- **One project or customer file (`ai-customization.md`):** Run `sync --init --role <slug>` in your project or customer root, adjust under five configuration lines, and pick the roles (expertise) the AI should use there.
- **Ready from minute one:** All guardrails and workflows are already in place. If you configure a team knowledge repo, `load context` checks it at every session start.
- **Think before building:** Use `brainstorm` to open options before a design exists, and `grill me` to pressure-test decisions before writing code.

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

The full command list is in the [workflow guide](docs/workflow-guide.md#25-common-instructions).

## Quick start

1. Clone this repository to a central path, for example `~/Projects/Simple-AI-Workflow`.
2. Create your user folders: `mkdir -p "$HOME/.ai/settings" "$HOME/.ai/knowledge" "$HOME/.ai/skills" "$HOME/.ai/backups"`.
3. Create `$HOME/.ai/settings/user-settings.md` with basic info about you and your local tools (see [user settings](docs/user-settings.md)).
4. Pick a project or customer folder and initialize it from the clone: `./support-files/sync-agents-md.sh --init --target-path <dir> --role <slug>` (run `--list-presets` to see roles, or see [setup](docs/setup.md) for Windows and manual copy steps).
5. Adjust `ai-customization.md` in that root (usually zero to four lines for compliance, merge mode, or team keys).
6. Open the directory in VS Code and run `"bootstrap using AGENTS.md protocol"`.
7. Start each session with `"load context using AGENTS.md protocol"`.

The full phrase matters: a bare `"load context"` reads the assistant's own memory, not `AGENTS.md`. Upgrading from v7.6 or earlier? See the [v7.7.0 migration map](docs/announcements/v7.7.0.md#migration-map) and [setup](docs/setup.md#updating-an-existing-project).

The implementation request is the approval for the branch, the commits, the push, and the close sequence named in the plan's `## Close Sequence`, including the trunk merge, tag, release, and external writes. This page describes the protocol. The protocol modules (`AGENTS.md`, the policies, and the procedures) are authoritative.

## What you get

### Setup

- Bootstrap, `sync --init --role`, `ai-customization.md`, and git identity so the assistant knows your rules from turn one.
- See [setup](docs/setup.md) and the [customization guide](docs/ai-customization-guide.md).

### Daily loop

- Load context, brainstorm or grill, plan the issue, implement the plan, peer review, and checkpoint in the same order every time.
- See the [workflow guide](docs/workflow-guide.md).

### Memory

- Three state files (`ai/state/`), project and user knowledge (`knowledge/`), handoffs, and daily checkpoints so the next session picks up cleanly.
- Knowledge files follow one flat shape; see [knowledge standards](docs/workflow-guide.md#23-knowledge-file-standards-and-repair).

### Quality

- Codebase examination, design docs, TDD, strict peer review, and on-demand `SKILL.md` packages ([skills](docs/workflow-guide.md#24-skills)).
- Commands: `"peer review"`, `"codebase examination"`, `"update design documents"`, `"grill me"`, `"brainstorm"`.

### Delivery

- Local or external tickets, merge policy (`direct` or `pr`), branch gating, and outbound content scrub before anything leaves the project.
- Commands: `"file an issue: <summary>"`, `"list issues"`, `"close issue <file or #N>"`.

### Maintenance

- Repair state or knowledge files (run repairs outside focus time on a lower-cost model), back up `ai/`, recover manually after compaction, validate, and lint.
- Commands: `"repair state files"`, `"repair knowledge files"`, `"backup ai"`, `"run post-compaction recovery procedure"`.

### Team

- Optional shared Git repo with `knowledge/` and `skills/` (`Team AI Directory` and `Team AI Knowledge Repository` in `ai-customization.md`).
- A one-reviewer PR gate is the trust boundary; contribute lessons with `"update team knowledge"`. See [v7.1.0](docs/announcements/v7.1.0.md) and [v7.2.0](docs/announcements/v7.2.0.md).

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

The 26 policies and 16 procedures are the fixed background. The 55 triggers in v7.12.2 include no temporary aliases.
