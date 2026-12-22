# Simple AI Workflow

## The Architect and the Peer

**You are the architect. The AI is your reliable peer. The work leaves a trail you can inspect.**

This session is about the design of the workflow, why to use it, and how to use it.

![The axe](slides/assets/axe.jpg)

[GitHub: KamranAzeem/Simple-AI-Workflow](https://github.com/KamranAzeem/Simple-AI-Workflow) | [azeemconsulting.com](https://azeemconsulting.com) | CC BY 4.0

<!-- Speaker notes: I want to open with the axe. This is a training session. I will explain the design of the workflow, why it exists, and how you use it. My goal is to help you join the wave, not fight it. The promise is a fixed shape: one person, one reliable peer, and a trail that outlives the session. -->

---

## About me

- 30+ years in IT; 25+ years teaching.
- Certifications: OCP-DBA, CCNA, RHCE, CEH, CISSP, CKA, AZ-104.
- Author: "Linux Pocket Reference for System Administrators" (2005); reviewer: "CentOS High Performance" (2016).
- Howtos on Linux, virtualization, security: [wbitt.com](https://wbitt.com)
- Training videos since 2006: [youtube.com/wbitt](https://youtube.com/wbitt)
- Consulting for SMBs: [azeemconsulting.com](https://azeemconsulting.com)
- Principal consultant, Oslo: [innofactor.com](https://innofactor.com)

![Kamran Azeem](slides/assets/kamran-azeem.jpg)

<!-- Speaker notes: Brief introduction so the audience knows the background behind this workflow: systems, security, consulting, and teaching. -->

---

## Quality is directly proportional to discipline

![Quality rises directly with discipline](slides/diagrams/quality-discipline.svg)

<!-- Speaker notes: The core idea behind the whole workflow in one sentence. The quality loop and "No vibe coding" later in the deck are how you practice this discipline every day. -->

---

![I am Winston Wolf. I solve problems.](https://media0.giphy.com/media/v1.Y2lkPTc5MGI3NjExN3J5ZzJ3MTJ2bzV4aWJiM3lnb2o4djgycG02eG13YWQ1NDhkZmpycCZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/3otPoCmoVM8gvKbAEo/giphy.gif)

![Do as I say, when I say it.](https://media1.giphy.com/media/v1.Y2lkPTc5MGI3NjExaGNvdmxxN25qMTlzbGxlcWdtbWZkcTFseTMzODBpangzNHJjYTcwbSZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/xUA7bebzsiDP5Jmati/giphy.gif)

[Watch the clip on YouTube](https://www.youtube.com/watch?v=yOZB6mNqhuA&t=0s)

---

## Part 1: The Pain

What happens when you start with an AI assistant from scratch.

- No starting map, no guardrails, and no proof.
- No standard way to use Git, onboard folders, or align a team.
- Days to weeks lost before real work starts.

<!-- Speaker notes: Before explaining concepts or rules, name the exact pain anyone feels on day one with a blank AI chat. Every point here is real friction, not theory. -->

---

## Starting from zero with AI has no map

- You do not know where to start.
- You do not know what your first prompt should be.
- You guess which roles to assign (`Your role is ...`).

<!-- Speaker notes: A blank chat gives you a cursor and no structure. You invent the opening prompt and role from memory every time. -->

---

## Guardrails and long prompts give you no proof

- You guess which restrictions to enforce (`You are not allowed to do X, Y, Z`) and where that list comes from.
- You write long, detailed setup prompts to convey your intent.
- You have no way to check if you covered every base, set guardrails properly, or wrote accurate prompts.

<!-- Speaker notes: Long prompts feel thorough, yet you still have no proof that nothing was missed or that the assistant will obey every restriction. -->

---

## Git, projects, and customer folders need rules

- You have to decide how to use any Git repo: commit straight to `main`/`master`, branch, open a PR, or merge to trunk.
- You have no standard way to onboard a project directory with AI.
- You have no standard way to onboard a customer folder spanning multiple projects.

<!-- Speaker notes: Without explicit rules, every repo and every multi-repo customer folder becomes a fresh round of guesswork. -->

---

## Session work, files, behavior, and teams drift

- You struggle to manage the work flow and the knowledge generated during a session.
- You cannot see where AI-managed files live, move them around, or make sense of what is written where.
- You cannot reliably control assistant behavior, work the same way as teammates, or use and contribute to a team knowledge store.

<!-- Speaker notes: Session knowledge evaporates, tool-specific dot-folders hide state, and teammates end up with incompatible habits. -->

---

## Backups, new machines, and deletion are guesswork

- When the time comes, what do you back up, from which directory, and how?
- If you change computers, what do you copy, where do you restore it, and how?
- How do you make sure your AI knowledge stores are backed up and recover from accidental deletion?

<!-- Speaker notes: Without clear boundaries, users either back up nothing or guess which hidden folders hold their AI history and knowledge. -->

---

## Backlogs hide security fixes, dependencies, and stale work

- Open PRs pile up without dependency order, so reviewers waste time on blocked or superseded changes.
- Security fixes sit buried when labels are missing or priorities are unset.
- Issues split across local folders and upstream trackers (`gh`, `glab`, `az`) lose track of what is already fixed or stale.

<!-- Speaker notes: In an active repository, picking the next PR or issue by guesswork burns review cycles on stale, blocked, or superseded work while real security fixes wait. -->

---

## The hidden cost is days to weeks lost

- You cannot work confidently, securely, effectively, efficiently, and uniformly from day one.
- Starting from scratch so the AI understands you, your flow, and your file shapes takes days to weeks.
- No company, team, or customer will wait days or weeks for you to align your AI.

<!-- Speaker notes: That delay is the real cost. Clients and teams expect delivery, not weeks of prompt engineering. -->

---

## Part 2: The Solution

Enter Simple-AI-Workflow. Ready in five minutes instead of days or weeks.

- Policies, procedures, guardrails, and file shapes are already defined.
- One personal store (`~/.ai/`) and one customization file per root.
- Concepts, the workflow, and proof live under one repeatable shape.

<!-- Speaker notes: Simple-AI-Workflow removes the multi-week setup tax up front. Everything below explains the concepts, the workflow loop, and the proof behind it. -->

---

## Every pain has an answer

Ready in five minutes instead of days or weeks.

- **No map**: seven steps take you from clone to your first task.
- **No proof**: guardrails, acceptance criteria, and peer review.
- **Git and folders**: branch gating and one customization file per root.
- **Drift**: state files, checkpoints, and knowledge stores.
- **Backups**: `"backup ai"`, `"restore ai"`, and one `~/.ai/` folder.
- **Backlogs**: `"triage prs"` and `"triage issues"` rank the work.

<!-- Speaker notes: Part 1 named six pains. This slide answers each one in a line, so you see the whole answer before the detail. The seven steps, the thinking modes, backups, and triage each get their own slide later, next to the work they belong to. Everything is already defined, so you are ready in five minutes instead of days or weeks. -->

---

## Solution: Concepts

The model is not the workflow. These are the pieces around it.

- What an AI assistant is made of.
- Why context is the whole game.
- Where the AI's memory lives.
- What this workflow is, and is not.

<!-- Speaker notes: I start with the mental model, not the product. You already use an assistant. This sub-section gives you the same vocabulary before the workflow asks you to change any habit. -->

---

## An AI assistant is a brain, a memory, and your tools

![Three parts of an assistant](slides/diagrams/ai-nutshell.svg)

<!-- Speaker notes: Every assistant is the same three parts. The model is rented. The memory and the tools are yours. The brain is the LLM. It reasons over what you give it, and you can swap it. The memory is the context window plus whatever you save on disk. The tools are files, search, shell, git, and the network. The model is rented. The memory and the tools are yours. So the workflow invests in memory and tools, not in a model. "AI in a nutshell" is still the right mental model. -->

---

## The assistant only knows what is in its context

![The context window](slides/diagrams/context-window.svg)

<!-- Speaker notes: The context window is bounded. Everything competes for it: rules, state, the ticket, the plan, the code, and the tests. Context costs tokens, latency, and attention. -->

---

## Web chat forgets; a local assistant reads disk

![Web chat vs local assistant](slides/diagrams/web-vs-local.svg)

<!-- Speaker notes: A web chat knows only what you paste and forgets when the tab closes. A local assistant reads your rules, state, work, and code from ai/ so it picks up where the last session stopped. -->

---

## A plain chat has no fixed shape

![The memory gap](slides/diagrams/memory-gap.svg)

<!-- Speaker notes: Ad-hoc chat improvises what to load and what to save. I think the model is fine. The shape around it is missing. The prompt tax is the briefing you repeat every time. Context loss is the next step that lived only in the chat. Scattered state is two assistants with two versions of the truth. So the same prompt tomorrow can produce a different process. This is the problem the workflow solves. -->

---

## The state is not a black box

![The black box and the fixed layout](slides/diagrams/blackbox-state.svg)

<!-- Speaker notes: Without a protocol, each assistant keeps its state in its own hidden place. This is the state problem behind the memory gap. Each assistant keeps its own hidden directory and its own format. You cannot audit the state, and a second assistant starts from scratch. My answer is the fixed ai/ layout: one visible place beside the code, with the same shape in every project. -->

---

## The ai/ directory is out-of-band memory, outside git

![Out-of-band memory](slides/diagrams/out-of-band.svg)

<!-- Speaker notes: `ai/` sits outside product git history in both single-repo and multi-repo solution layouts. -->

---

## Why ai/ stays out of band, and not a vault

- **Clean product tree:** no AI files inside app directories.
- **Clean git history:** no AI churn in product commits.
- **Local by default:** works with or without a Git repository.
- **Not a password vault:** keep long-lived secrets elsewhere.
- **Easy backup:** back up `ai/` with `"backup ai"`.

<!-- Speaker notes: Bootstrap adds ai/**, ai-customization.md, and AGENTS.md to .gitignore when the project root is a Git repository. Back up ai/ with "backup ai". -->

---

## The ai/ directory is the project's brain

![What lives in ai/](slides/diagrams/project-brain.svg)

<!-- Speaker notes: State, diary, knowledge, work, and inbox. All plain text, all local, all inspectable. State is where you are now: context, next steps, and progress. The diary is the daily checkpoint. Knowledge is the reusable project lesson. Work is the tickets, the plans, and the review reports. The inbox is notes, artifacts, parked work, and local secrets. Load context reads the index and opens a file only when a task needs it. Every file is plain text you can inspect, diff, and delete. -->

---

## What this is, and what it is not

![The boundary](slides/diagrams/is-isnot.svg)

<!-- Speaker notes: It is a protocol, not a platform. It is not a model, an agent swarm, or a replacement for your CI and review tools. Set expectations before the workflow. It is a protocol of plain files. It is one peer, local, and portable across assistants. It is not a model, a provider, or a local AI server. It is not an agent swarm or an autonomous robot. You stay in the loop. It is not a team coordination platform. The optional team store is a small shared layer. It does not replace CI/CD, tests, or code review, and it is not a secrets vault. This boundary still matches the current protocol. -->

---

## The AI ladder has six levels

![The AI ladder](slides/diagrams/ai-ladder.svg)

<!-- Speaker notes: Most work stops at copy-paste. I work at level two: the project assistant, with context, memory, and tools. This is the proficiency model from the original deck. Level 0 is no AI. Level 1 is a browser chat: copy, paste, and start over. Level 2 is the editor chat, where I work: the project assistant gets the AI context, the memory, and the OS tools, and it gets 100% of the work done. Level 3 is several assistants on one project. Level 4 adds MCPs and skills. Level 5 is agentic or swarm mode, where agents run tasks for you. Levels 3 to 5 are normal, unlabelled steps. The workflow is not a model upgrade. It is the shape that makes level 2 the daily default. -->

---

## Solution: The Workflow

The protocol, step by step.

- Load, plan, implement, review, checkpoint.
- One peer, one project, one memory.
- The same trail on every session.

<!-- Speaker notes: Now the protocol itself. The concepts were the why. This act is the how. It is the fixed shape that turns the pieces into a reliable peer. -->

---

## Two small files start the whole thing

![Two small files](slides/diagrams/root-files.svg)

<!-- Speaker notes: `AGENTS.md` points. `ai-customization.md` is the project dial. This is the anatomy of AGENTS.md, brought current. The root file is thin and read-only, and it points at the workflow directory. It never stores project context. The customization file is the project dial: expertise, traits, compliance, design docs, merge policy, and optional team keys. Bootstrap keeps both out of Git. The clone holds the rulebook, so syncing a new AGENTS.md is cheap. -->

---

## The workflow is a protocol, not a platform

Plain files give the work an explicit shape.

- **Load** the context and the rules.
- **Plan the issue** (with grilling / brainstorming) as a ticket.
- **Implement the plan** after review.
- **Review** the result.
- **Checkpoint** the state, the diary, and the knowledge.

The result is predictable, reproducible, and auditable.

<!-- Speaker notes: This is the whole promise on one slide. A platform locks you in. A protocol is a set of files and a fixed order. Any assistant can follow it. -->

---

## One architect, one peer

![The architect and the peer](slides/diagrams/architect-peer.svg)

<!-- Speaker notes: You set the vision and the definition of done. The AI executes, remembers, and reviews. You are the architect. The AI is your peer. You bring the vision, the definition of done, the design, the trade-offs, and the merge. The AI brings the context, the plan, the implementation, the review, and the checkpoint. Think pair programming, not an agent swarm. You keep judgment. The AI keeps the thread. -->

---

## The core case is one person, one project, one peer

A single repository, a single developer, and one AI assistant.

- `AGENTS.md` holds the always-on rules.
- `ai-customization.md` shapes this project.
- `ai/` holds the state, the knowledge, the plans, and the diary.
- Your code stays yours; no team store is required.

<!-- Speaker notes: I design for this case first. Team features are a later, optional layer. If you work alone in one repo, you should not pay for the team setup. -->

---

## One project folder keeps code and AI memory separate

```text
my-webapp/
├── AGENTS.md
├── ai-customization.md
├── ai/
├── design-docs/
└── src/
    ├── api/   (routes/, services/)
    └── web/   (components/, pages/)
```

<!-- Speaker notes: Two root files and the ai/ folder sit next to your code without mixing AI tracking into src/. -->

---

## The same protocol scales to a customer root

![The customer root](slides/diagrams/architect-solution.svg)

<!-- Speaker notes: For work that spans repositories, put `AGENTS.md` and `ai/` at `customer-joe/`. This is the multi-repo layout. I keep it as a second case, not the opening. One AGENTS.md and one ai/ sit above web-api, infrastructure, and static-website under customer-joe/. The assistant sees every project under the customer root, the memory spans the engagement, and each project keeps its own Git history. It is still scoped: the assistant works from the directory you open. Start with one project. Add the customer root when the work really spans repositories. -->

---

## When you implement an issue, the loop is the same

![The daily loop](slides/diagrams/daily-loop.svg)

<!-- Speaker notes: The loop is a fixed few steps, in the same order. Load context: read the rules, the state, and the index. Plan the issue: file the ticket, grill it, write the plan, review it. Implement the plan: branch, test first, build, review. Review: an objective peer review of the full file set. Checkpoint: the state, the diary, and the knowledge. The loop is the product. Each step has a clear exit. -->

---

## What happens inside the loop

![Inside the issue, plan, and implement loop](slides/diagrams/inside-the-loop.svg)

<!-- Speaker notes: Codebase examination feeds the map and surfaces gaps as tickets. Grilling and brainstorming fill gaps before planning. Planning writes the plan (HLD, LLD, acceptance criteria, risks) and runs up to 3 review rounds before approval unlocks implementation and closing the issue. -->

---

## Ticket, issue, or support request

The tracker uses three records, and they are not the same.

- **Ticket**: the container that tracks a task from start to finish. Example: "Ticket #4092: resolve the login outage."
- **Issue**: a code problem, bug, or new feature idea. Example: "The checkout button throws a 500 error on mobile."
- **Support request**: a request for help that rarely needs a code change. Example: "I forgot my password and the reset email is not arriving."

A support request can become an issue when it reveals a bug.

<!-- Speaker notes: The words are not interchangeable. A support request is user-facing help. An issue is engineering work in the codebase. A ticket is the container. A support request often enters as a ticket. If it reveals a bug, link it to an issue or convert it. -->

---

## A session is not one script

The work can start anywhere. The protocol makes the mode explicit.

- **Brainstorm**: widen the options before a design exists.
- **Grill**: challenge the plan before the code.
- **Examine**: read the codebase before the change.
- **Plan**: write the ticket and the plan.
- **Implement**: branch, build, review, checkpoint.
- **Change direction**: stop, record the reason, and re-plan.

The issue loop is the default for implementation. The modes are how a session starts.

<!-- Speaker notes: The fixed few-step loop is not every session. Brainstorming, grilling, examination, and a change of direction are explicit modes. The trail stays the same. -->

---

## Three roots: project memory, user settings, rulebook

![The three roots](slides/diagrams/three-roots.svg)

<!-- Speaker notes: The project's memory, the personal store, and the central rulebook. I keep the workflow, user, project, and optional team scopes. The project ai/ holds state, diary, issues, plans, knowledge, handoffs, policies, skills, notes, artifacts, reviews, secrets, and pending. The user root ~/.ai/ holds settings, knowledge, skills, and backups. The team root holds team knowledge and skills when configured. The clone holds policies, procedures, workflow skills, and docs. Load context reads the roots. The project tree is the memory. The clone is the rulebook. The user store is you. This clear layout is a core strength. State is visible, portable, and auditable. -->

---

## Two dials: one for you, one for the project

![The two dials](slides/diagrams/two-scopes.svg)

<!-- Speaker notes: User settings live in ~/.ai/settings/user-settings.md: identity, tools, shell, communication, and cross-project lessons. ai-customization.md holds the workflow directory, active expertise, traits, compliance, design docs, merge policy, and optional team keys. Load context reads both. The user file shapes the assistant. The project file shapes the work. -->

---

## Compliance is a dial, not a badge

![Compliance](slides/diagrams/compliance.svg)

<!-- Speaker notes: List a standard in `ai-customization.md`. The AI applies the controls and the evidence shows up in the work. This is the compliance registry, made current. You list the standards under Required Compliance. There are no compliance files to download and no compliance directory to scan. The AI applies the controls from its own knowledge: data handling, authentication, logging, encryption, and access control. The evidence shows up in the plans, the reviews, and the design documents. It is not a certification. Your auditor still audits. The workflow just leaves the evidence ready. An unrecognized name such as dora is rejected, not treated as a standard. -->

---

## Knowledge and skills: the roots and the precedence

![Knowledge and skills](slides/diagrams/knowledge-skills.svg)

<!-- Speaker notes: Knowledge has three scopes: project lessons, user lessons, and optional team lessons. Skills have four roots: project, team, user, and workflow. Precedence is project, then team, then user, then workflow. Both are indexed at boot and loaded only when a task needs them. The team column is dashed for a reason. A solo project stops at the project and user roots. -->

---

## Skills are a layer, not the workflow

![The three layers](slides/diagrams/skills-layers.svg)

<!-- Speaker notes: Policies and procedures are the rule layer. Knowledge is the memory. Skills are narrow task packages. A skill is a task layer. It sits beside the rule layer and the memory, not above them. If you rely on skills alone, you have no fixed shape, no durable state, and no review gate. Use skills inside the workflow. -->

---

## Quality is a loop, not a hope

![The quality loop](slides/diagrams/quality-loop.svg)

<!-- Speaker notes: Acceptance criteria, a test written first, a peer review, and a design chain. Every step leaves an artifact. This is the TDD slide, plus the review and design chain. Acceptance criteria say how done is proven. Where the project uses TDD, you write the test first and make the behavior executable. Otherwise the project's own test framework is the standard. Peer review checks the full file set, not just the diff. The design chain records the intent. The test proves the behavior. The review proves the change. The design docs prove the intent. -->

---

## No vibe coding

Vibe coding accepts code because it looks plausible. The result changes with the mood of the session.

- The quality loop defines the proof.
- Acceptance testing proves it every time.
- The result is repeatable, run after run.

<!-- Speaker notes: The opposite of the loop is vibe coding: accept what looks right, skip the proof, and hope. I do not accept it because the next run can produce a different answer. Acceptance criteria, a failing test, peer review, and the design chain make the result repeatable. -->

---

## Brainstorm and grill before you write code

- **Brainstorm (`brainstorm`)**: widen the option space before any design exists, collect alternatives, and cluster a shortlist.
- **Grill (`grill me`)**: challenge every assumption in rounds, one settled prerequisite at a time, with a recommended answer per question.
- **Result**: align on scope, trade-offs, and blind spots before creating tickets, plans, or code.

<!-- Speaker notes: Two explicit thinking modes prevent premature implementation. Brainstorm explores options freely; grilling converges on sound decisions before planning. They sit next to the quality loop because they decide what the acceptance criteria and the first test will be. -->

---

## Sharpening the axe is part of the job

Checkpoint, knowledge capture, repair, and backup are the sharpening.

- The protocol keeps the edge: state, knowledge, review, and backup.
- The work is not faster. It is straighter.

![The axe](slides/assets/axe.jpg)

> We sharpen your axe. We also chop wood.

<!-- Speaker notes: This is the wood-cutter's rule. The maintenance work makes the next session cheap. The axe photo is from azeemconsulting.com and belongs to me. -->

---

## Six jobs, one protocol

![Six jobs](slides/diagrams/six-jobs.svg)

<!-- Speaker notes: The lifecycle of a change, in six jobs. The appendix lists every policy and procedure under them. Six jobs cover the full lifecycle. The concepts act explained the pieces. These jobs are where the pieces become work. The main deck shows the shape. The appendix names every policy and procedure under each job. Team features are a separate, optional act. -->

---

## This is not about going faster

![A straight line](slides/diagrams/straight-vs-zigzag.svg)

<!-- Speaker notes: It is about fewer wrong turns. My own words: efficient, confident, precise, predictable. Not quick or fast. The protocol removes rework. It does not remove thinking. The zigzag is the re-brief, the re-decide, and the rework. The straight line is the same loop every time. -->

---

## A few commands, deliberate friction

- **Load context** at the start of every session.
- **Plan the issue** (with grilling / brainstorming) before the code.
- **Implement the plan**, then review.
- **Checkpoint** after each unit of work.
- **Repair** and **back up** when the workspace needs it.

The friction is the point: you always know what was saved, and why.

<!-- Speaker notes: This is the honest trade-off. A few deliberate commands buy you a state you can trust. The protocol is not invisible magic. -->

---

## One-shot prompts are not the goal

A one-shot prompt feels efficient. It skips the review, the checkpoint, and the proof.

- Small steps.
- A visible checkpoint.
- A review before the merge.

Aim for a result you can trust.

<!-- Speaker notes: One-shot pride is the wrong target. A fast answer that skips the loop is hard to trust and hard to repeat. The protocol asks for small steps, a checkpoint, and a review. The friction is the point. -->

---

## JIT indexing: load the index, not the world

The boot reads the thin `AGENTS.md`, the customization, the common policy, and the state. Everything else is indexed by name, path, and domain, and the body loads only when a task needs it.

- **JIT indexing**: knowledge, skills, and policies are indexed at boot; the body loads on demand.
- **Triggers and procedures on demand**: a phrase loads the procedure, a trigger loads the policy, and a skill description loads the skill.
- **A thin `AGENTS.md`**: the root file points at the clone and the dial; the protocols live in the clone.
- **Compact state and scoped reads**: the checkpoint is the archive; the boot skips secrets, archives, and the whole repository.

<!-- Speaker notes: JIT indexing is the token lever. The boot loads the thin AGENTS.md, the customization, the common policy, and the state. Knowledge, skills, and the other policies are indexed by name, path, and domain. The body loads only when a task needs it. A trigger loads a policy. A phrase loads a procedure. A skill description loads a skill. Scoped reads skip secrets, archives, notes, and the whole repository. A long session gets compacted. You then run post-compaction recovery to reload the rules without the transcript. The checkpoint is the archive. Use a cheap model for a cheap task. -->

---

## Route the context, do not load it all

![MoE-inspired context routing](slides/diagrams/moe-routing.svg)

<!-- Speaker notes: MoE-inspired conditional loading, not a literal MoE. A real Mixture-of-Experts model routes each token to a few experts. All parameters stay resident. Active parameters per token stay low. So it saves compute per token, not prompt or context tokens, and it costs memory and routing. The protocol routes a task to the relevant policy or skill instead of loading everything. That saves context tokens. The boot set is the common policy plus the Active Expertise. Knowledge is indexed with paths, filenames, and domains. Skills are indexed by name and a one-line description. The boot is scoped to the boot roots, the exclusion list, and the 16 KB cap. When a root exceeds the cap, print the counts and query the rest on demand. The state is compact, with three short bullets per item, 300-character lines, a 30,720-byte shared budget, and a 14-day progress window. So the daily checkpoints are the archive. The latest checkpoint is read once, and post-compaction recovery does not read the state files. The trigger index is rebuilt at load context, recovery, and checkpoint. It is not a cache. The release checks run at release time. The token-budget and JIT model keep the window lean, as the last slide shows. Team knowledge joins the index when a team store is configured. The router is you, a trigger, or the Active Expertise. It is not a learned gate. A wrong route can miss a rule, so the common policy is always on. Sparse activation is not sparse context. Sources: guide Section 13 for the token discipline, Section 14 for the state and the 14-day window, Section 7 for recovery, Section 23 for Team knowledge, Section 24 for skills, and the release practices for the release checks. -->

---

## When the context is compacted, the rules can vanish

![Context window at the start, before compaction, after compaction, and after recovery](slides/diagrams/compaction.svg)

- Around 50% full, the assistant has too much to process and cross-reference, so sharpness drops.
- Compact early and run post-compaction recovery to reload rules and list unloaded trigger policies.

<!-- Speaker notes: The window is the same size in all four boxes. Only what fills it changes. At the start the rules are loaded and there is room. Before compaction the work has filled almost everything. Compaction replaces the history with a summary. The task survives, but the rules, policies, and loaded knowledge can drop out, so the assistant keeps working with a thinner context. The recovery is manual, because no harness hook currently fires it. You run the phrase, the procedure reloads the rules from disk, and the first reply starts with the reload line. -->

---

## Git is your safety net

![Git safety](slides/diagrams/git-safety.svg)

<!-- Speaker notes: Branch first. Commit often. Review, squash-merge, and push when the checks pass. The AI drives; you approve. These are the Git steps, condensed. Open the branch before the first commit. Use conventional commits and no placeholder commit. Review the full change. Squash-merge to keep one feature as one commit, delete the branch, and push. The implementation request is the approval for the branch, the commits, the push, and the close sequence named in the plan's `## Close Sequence`, including the trunk merge, tag, release, and external writes. The branch approval alone covers only commits and pushes on the branch. Ask for a separate approval only when the plan does not name the action or the request is not an implementation request. In a team repository, the merge mode is pr and one reviewer merges. -->

---

## Solution: Proof

The claims are inspectable.

- The same task in two shapes.
- The repository as the case study.

<!-- Speaker notes: I have explained the pieces and the shape. Now I will show you that the shape leaves evidence you can check. -->

---

## Same task, two shapes

![Before and after](slides/diagrams/before-after.svg)

<!-- Speaker notes: Before: a chat with no state, no plan, no review, and no record. After: a ticket, a plan, a review, a checkpoint, and a project that remembers. Both can produce code. Only one can show you how it got there. The difference is the shape around the work. One leaves a trail. The other leaves a transcript. -->

---

## The repository is the proof

- It has policies, procedures, a test suite, and hundreds of review reports.
- It has a public issue tracker, daily checkpoints, and release notes.
- Every change went through the same plan, review, and checkpoint shape.

The proof is not a benchmark. It is the repository.

<!-- Speaker notes: The repository itself is the case study. -->

---

## Team features are not for everyone

![The team gate](slides/diagrams/team-gate.svg)

<!-- Speaker notes: This is a hard gate, not a soft suggestion. The solo story is complete, so you can stop here. The next two slides are optional. They cover the team knowledge store and the team skills root. The team layer is additive. It adds shared lessons, shared skills, and a one-reviewer gate. It never changes the daily loop. -->

---

## Team knowledge and team skills are optional roots

![Knowledge and skills](slides/diagrams/knowledge-skills.svg)

<!-- Speaker notes: This is the team column of the map. Team knowledge lives in knowledge/ and is indexed by filename. Team skills live in skills/ and are indexed by name and description. The root key is Team AI Directory; Team AI Knowledge Directory, Team AI Skills Directory, and Team AI Knowledge Repository are derived or configured. Precedence is project, then team, then user, then workflow. The team repository's one-reviewer PR gate and access control are the trust boundary. The protocol does not verify the review at boot. Repository access is the privacy control. -->

---

## Publish a lesson, copy a skill, one reviewer merges

![Publishing to the team](slides/diagrams/team-publish.svg)

<!-- Speaker notes: The team store is a Git repository, not a service. Contribution is deliberately manual at the gate. Say "update team knowledge", and the AI writes the lesson on a branch and opens a PR. A skill is a package under skills/. Copy it and open a PR. The AI never merges. One reviewer keeps the trust boundary. -->

---

## Multiple assistants, turn by turn

![The road trip](slides/diagrams/road-trip.svg)

<!-- Speaker notes: The protocol supports multiple assistants, turn by turn. The handoff policy spells out the independence. The state is the handoff. -->

---

## Five minutes to the first loop

![The first loop](slides/diagrams/first-loop.svg)

<!-- Speaker notes: Clone, create, copy, set, bootstrap, load. No install scripts. The quick start is deliberately small. The clone is the rulebook. The project gets two files. The state is created on boot. Set the two directory keys in ai-customization.md, bootstrap, then load context. Bootstrap also adds ai/**, ai-customization.md, and AGENTS.md to .gitignore. -->

---

## Seven steps from clone to your first task

1. Clone the workflow repository to a central folder on your PC.
2. Create `~/.ai/` with `settings/`, `knowledge/`, `skills/`, and `backups/`.
3. Create `user-settings.md` with basic facts about you and your tools.
4. Pick a project or customer directory and run `sync --init --role ...`.
5. Adjust `ai-customization.md` if needed.
6. Open VS Code in that directory and run `"bootstrap using AGENTS.md protocol"`.
7. You are set and ready to work.

<!-- Speaker notes: No package manager, no daemon, and no admin rights. Two small files in the target directory plus ~/.ai/ complete the setup. The first loop above is the picture; these are the seven steps behind it. -->

---

## Part 3: How to Use This Workflow

Day-to-day operations in practice.

- Start sessions, take notes, explore ideas, and plan work.
- Examine repos, update design docs, implement, and review.
- Checkpoint, update knowledge, switch tracks, and repair stores.

<!-- Speaker notes: This section walks through day-to-day commands and workflows. Screenshots of each live operation will be added to these slides later. -->

---

## Start a session and capture working notes

- **`"load context using AGENTS.md protocol"`**: loads rules, settings, active expertise, state files, and knowledge/skills indexes.
- **Create notes**: ask the AI to jot rough ideas or scratch thoughts into `ai/notes/` directly; no special trigger or policy is needed.

<!-- Speaker notes: Screenshot slot: load context proof-of-load summary in chat and a scratch note under ai/notes/. -->

---

## Intake issues, explore ideas, and build a plan

- **`"file an issue"` / `"file an idea"`**: captures bugs, features, or ideas under `ai/issues/open/` without jumping into code.
- **`"brainstorm"` / `"grill me"`**: explores alternatives and challenges assumptions before locking a design.
- **`"plan the issue <file or #N>"`** (with grilling / brainstorming): writes `ai/plans/<slug>.md` with evidence, ADRs, acceptance criteria, and automatic peer review.

<!-- Speaker notes: Screenshot slot: open ticket draft, grilling round with recommended answer, and an APPROVED plan. -->

---

## Triage open PRs and issues in one ordered queue

- **`"triage prs"`**: inspects open PRs read-only via `gh`/`glab`/`az`, groups Drafts apart unless one blocks a ready PR or fixes a security hole, and tells you which unblocked PR to `"PR review"` first.
- **`"triage issues"`**: ranks local `ai/issues/open/` and upstream issues together (with `in-progress/` as dependency context) and points to `"plan the issue"` (with grilling / brainstorming).
- **Ranking**: both are capped at 30 items; security fixes and blocking prerequisites come first, then priority and size (`S`/`M`/`L`/`XL`); stale (30d PR / 90d issue), superseded, obsolete, or invalid items are flagged.
- **Output**: a timestamped bulleted report in `ai/artifacts/`, with dependencies nested below each dependent item.

<!-- Speaker notes: Triage uses targeted checks of touched files and trunk history instead of a full codebase examination, and it never changes a remote PR or ticket. Screenshot slot: PR triage and issue triage bulleted reports in ai/artifacts/ showing security-first and dependency-ordered output. -->

---

## Examine code, update design docs, and review

- **`"examine this codebase"` / `"codebase refresh"`**: builds or refreshes fixed-shape `codebase-skeleton-map-<repo>.md` or nested `codebase-maps/<path>.md` maps (with CI/build entrypoints) read-only on disk.
- **`"update design documents"`**: updates `design-docs/` (`vision`, `prd`, `hld`, `lld`, `adrs`, `delivery-ledger`) with diff review.
- **`"implement the plan"` and `"peer review"` / `"PR review"`**: builds on a branch and runs strict read-only review, at most 3 rounds per artifact.

<!-- Speaker notes: Screenshot slot: codebase skeleton map, design-docs diff, and peer review report. -->

---

## Checkpoint, update knowledge, switch tracks, or hand off

- **`"checkpoint"`**: atomically updates `progress.md`, `next-steps.md`, `context.md`, and today's diary file.
- **`"update project knowledge"` / `"update user knowledge"` / `"update team knowledge"`**: captures reusable lessons in the right store.
- **Put a task on hold or hand off**: pause cleanly via `checkpoint` + `next-steps.md` (normal AI flow, no extra trigger), or run `"create handoff"` for an independent track.

<!-- Speaker notes: Screenshot slot: checkpoint summary report, knowledge file update, and handoff draft. -->

---

## Keep state and knowledge stores healthy

- **`"repair state files"`**: restores canonical headers, batch-archives entries older than 14 days, and condenses live context limits.
- **`"repair knowledge files"`**: pre-scans stores, skips compliant files in place, and backs up and reviews only repair candidates.
- Run repairs outside focus time and on a lower-cost model to save tokens.

<!-- Speaker notes: Screenshot slot: repair state files report and knowledge repair manifest. -->

---

## Backups, restore, and moving computers stay simple

- **`"backup ai"`**: zips your project's `ai/` folder and `ai-customization.md` into `~/.ai/backups/` with project names and timestamps (or run `backup-ai.sh` / `backup-ai.ps1` across all projects).
- **`"restore ai"`**: pulls the latest project backup from `~/.ai/backups/` and unpacks it back into the project root after accidental deletion.
- **Knowledge stores and new PCs**: cross-project knowledge and skills live in `~/.ai/` (`~/.ai/knowledge/`, `~/.ai/skills/`); periodically back up `~/.ai/` to a safe location and copy it plus your projects when moving computers.

<!-- Speaker notes: Project state is archived with "backup ai" and recovered with "restore ai". Keeping cross-project knowledge and skills under ~/.ai/ gives you one personal folder to back up and copy between machines. Screenshot slot: backup and restore command output. -->

---

## The trail is the same, even when the session is not

You are the architect. The AI is your peer.

- **Issue work** follows the loop: load, plan, implement, review, checkpoint.
- **Brainstorm, grill, examine, or change direction** are explicit modes.
- **A checkpoint** leaves the state, the diary, and the knowledge.
- **The trail** is what makes the next session cheap.

Stop improvising. Start leaving a trail you can inspect.

![The axe](slides/assets/axe.jpg)

[GitHub: KamranAzeem/Simple-AI-Workflow](https://github.com/KamranAzeem/Simple-AI-Workflow) | [azeemconsulting.com](https://azeemconsulting.com) | CC BY 4.0

<!-- Speaker notes: I close with the axe and the promise. The fixed shape is the product. You are the architect. The AI is the reliable peer. The concepts were the pieces. The workflow is how the pieces stay in place. -->

---

## Appendix: Setup, 1 of 2

Bootstrap once, then keep every project on the same rulebook.

- **`AGENTS.md`**: the thin, read-only pointer to the workflow clone; no project context.
- **`ai-customization.md`**: the project dial: expertise, traits, compliance, design docs, merge policy, and team keys.
- **bootstrap-project**: creates the project layer, the `.gitignore` entries, the state skeleton, and the first load.
- **sync script**: propagates the clone's `AGENTS.md` update to every project.
- **common policy**: the always-on guardrails: precedence, investigation, communication, git, compliance, and state.

<!-- Speaker notes: Each item here is a real policy, procedure, or root file. The setup layer is small: two root files, a bootstrap, a sync script, the common guardrails, and the user settings. The domain policies are the shelf behind Active Expertise. -->

---

## Appendix: Setup, 2 of 2

- **user-settings policy**: identity, tools, shell, and cross-project preferences.
- **repair-user-settings**: heals the user settings files when they drift.
- **Custom policy**: clone a domain policy, tailor it, and keep it in the central policy directory.
- **Active expertise**: load a domain policy: cloud, API, web, data, DBA, observability, Linux, Windows, or mobile.

<!-- Speaker notes: User settings and expertise policies complete the setup catalog. -->

---

## Appendix: Daily loop, 1 of 2

The fixed shape, one step at a time.

- **load-context**: reads the protocol, settings, policies, state, and indexes knowledge and skills.
- **manage-issues**: files, lists, closes, reopens tickets, and writes and reviews plans.
- **implement-plan**: branch, test-first, build, peer review, and checkpoint.
- **write-checkpoint**: writes the state, the diary, and the knowledge pass in one atomic transaction.

<!-- Speaker notes: This is the daily loop. Each procedure ends at its own step. A ticket request does not cascade into a plan, and a plan request does not open a branch. The full load phrase matters. A bare load context reads the assistant's own memory, not the protocol. -->

---

## Appendix: Daily loop, 2 of 2

- **Thinking-modes policy**: grill, brainstorm, examine, plan, and change direction as explicit modes.
- **issue-management policy**: the ticket shape, status folders, external trackers, and the plan gate.
- **The full load phrase**: `"load context using AGENTS.md protocol"`, not a bare `"load context"`.

<!-- Speaker notes: Modes, ticket rules, and the full load phrase complete the daily loop catalog. -->

---

## Appendix: Memory, 1 of 3

The project brain, written in plain text.

- **State files**: `context.md`, `next-steps.md`, `progress.md`; a 30 KB budget and a 300-character line cap.
- **Atomic writes**: the three files are written together at checkpoint, or not at all.
- **Daily checkpoints**: the diary and the only archive; one file per day, one section per checkpoint.
- **Knowledge policy**: the header, the Context/Rule/Why/Verify shape, 10/15 KB targets, and the 50-file threshold.
- **Project knowledge**: durable lessons, indexed at boot and read only when a task needs them.

<!-- Speaker notes: The memory layer is all plain text. The state files are summaries, not runbooks. The diary is the only archive. Knowledge is indexed at boot and read when a task needs it. The knowledge policy owns the header, the shape, the size targets, and the 50-file threshold. -->

---

## Appendix: Memory, 2 of 3

Design, recovery, and repair.

- **User knowledge**: cross-project lessons with identifying names removed.
- **Knowledge-publish**: writes one lesson to the team store on a branch and opens a PR.
- **Design-docs policy**: notes → vision → PRD → HLD → LLD → ADRs → delivery ledger.
- **Documentation policy (`ai-policy-documentation.md`)**: 7 triggers; Diátaxis classification (`tutorial`, `how-to`, `reference`, `explanation`), Well-Architected workload docs, and 6-part short guides.
- **update-design-docs**: writes or updates a document, shows a diff, challenges the design, and updates the ledger.
- **migrate-design-docs**: moves old design docs from knowledge into `design-docs/`.

<!-- Speaker notes: The design chain is the intent layer. User knowledge and team publishing sit alongside project knowledge. -->

---

## Appendix: Memory, 3 of 3

- **post-compaction-recovery**: reloads rules manually after a summary and lists unloaded `Mode: trigger` policies without auto-loading; no harness hook currently fires it.
- **repair-knowledge-files**: repairs 5 files per run with a conservation manifest under `<User AI Backups Directory>`.
- **repair-state-files**: reorders, trims, restores headers, and never drops an unfinished next step.
- **Knowledge standards**: one lesson in one place; a project, user, or team store; no pointers.

<!-- Speaker notes: The repair procedures are the maintenance layer. Run post-compaction recovery after a summary. It reloads the rules without the stale state. Knowledge standards keep one lesson in one place. -->

---

## Appendix: Quality, 1 of 4

Design, tests, and review.

- **Design-docs policy**: forces the design chain before code; small work gets context and acceptance criteria.
- **Acceptance criteria**: every plan says how done is proven, before the code is written.
- **TDD and testing standards**: test first, deterministic tests, failure modes, and the project's framework.
- **Code-review policy**: strict reviewer, blocks only on Critical and Major findings, 3-round cap, explicit waivers, "Not Checked", and a verdict.
- **Proportional plan review**: automatic for protocol, `L`/`XL`, or architectural changes; docs-only changes skip plans and reviews.
- **Grilling and thinking modes**: read live files first, interactive mode guard, side-by-side contradiction re-asking, plain-words questions, and no remote edge cases.

<!-- Speaker notes: The design chain and the acceptance criteria come before you write code. TDD makes the behavior executable. Peer review is a role, not a comment. -->

---

## Appendix: Quality, 2 of 4

- **Triage policy (`ai-policy-triage.md`), `triage-prs`, and `triage-issues`**: ranks open PRs and issues read-only by security and dependencies into `ai/artifacts/`.
- **Refactoring and upgrading (`ai-policy-refactoring-and-upgrading.md`)**: standalone `refactor`/`upgrade` triggers enforcing goal selection, test baselines, and upgrade-before-refactor order.
- **run-peer-review**: scans the diff and the files it touches, checks live state when possible, and writes a numbered report.
- **Coding-baseline policy**: the base layer for safe, consistent code; domain policies add the specifics.
- **Review rounds**: at most 3; later rounds re-check only earlier findings and changed text, then the AI stops and says where it is stuck.

<!-- Speaker notes: The coding baseline is the base layer. Reviews stop after three rounds and report where they are stuck. -->

---

## Appendix: Quality, 3 of 4

Examination, investigation, and compliance.

- **Codebase-examination policy**: disk-backed repo maps and JIT loading for large codebases.
- **examine-codebase**: builds the map, tiers the reads, and answers from evidence, not guesses.
- **Investigation contract**: investigate, verify, then assert; local-first; "not verified" when you cannot.
- **Compliance intelligence**: the standards in `ai-customization.md` applied from AI knowledge, not files.

<!-- Speaker notes: The codebase examiner never assumes the whole repo fits in context. The investigation contract is the evidence rule. -->

---

## Appendix: Quality, 4 of 4

- **Validation guard**: reject an unrecognized name such as `dora` and offer an annotation.
- **Evidence**: plans, reviews, and design docs show the controls.
- **Not a certification**: the workflow helps you apply the standard; your auditor still audits.

<!-- Speaker notes: Compliance comes from AI knowledge, and the evidence lives in the work. -->

---

## Appendix: Delivery, 1 of 3

Tickets, plans, and merge.

- **Issue-management policy**: local and external tickets (`PROJECT-123` keys in plan headers), duplicate checks, one-way `Blocked by`, `URL:` sync, and ticket shadows.
- **manage-issues**: file, list, close, reopen, and plan (broader plan triggers; create, reopen, and non-implemented local closes need no branch).
- **implement-plan**: branch, commits, push, and merge mode (no baseline commit; dirty `ai/` rides onto the branch).
- **Merge policy**: direct, PR, or auto; the implementation request approves the plan's close sequence.
- **Branch gating**: explicit approval before state-changing Git operations on main.
- **Git safety**: conventional commits, no placeholder commits, squash merge, and the PR path.

<!-- Speaker notes: A ticket request stops at the ticket. A plan request stops at the plan. The implementation request is the approval for the branch, the commits, the push, and the close sequence named in the plan's `## Close Sequence`, including the trunk merge, tag, release, and external writes. The branch approval alone covers only commits and pushes on the branch. Ask for a separate approval only when the plan does not name the action or the request is not an implementation request. The guide and README describe the protocol; the protocol modules are authoritative. -->

---

## Appendix: Delivery, 2 of 3

Scrub, handoffs, and multiple assistants.

- **Author identity**: your Git identity; never an AI signature or a generated email.
- **Release notes**: the changelog and tag follow the merge.
- **`outbound-content-scrub` policy**: Class A/B, secrets always removed, approval and category report.
- **Handoff policy**: objective, authorization, scope, starting facts, steps, binding rules, report back, review, verification.
- **create-handoff**: drafts and reviews a handoff, then writes the final file.

<!-- Speaker notes: The outbound scrub is the privacy gate for anything that leaves the project. The handoff policy is the authorization and verification contract. -->

---

## Appendix: Delivery, 3 of 3

- **Coordination board**: live handoff claims only, claimed and marked done by the receiver.
- **Multiple assistants**: turn by turn, with the state as the handoff.
- **Parallel handoffs**: only when the handoff is solid and completely independent.
- **Team merge mode**: a pull request and one reviewer; the AI never merges.
- **Presentation policy**: the slide standard for narrative, layout, type, diagram sources, and review.

<!-- Speaker notes: Multiple assistants work turn by turn. Parallel handoffs need real independence. -->

---

## Appendix: Maintenance, 1 of 3

State, knowledge, and settings.

- **repair-state-files**: reorders, trims, restores headers, and never drops an unfinished next step.
- **repair-knowledge-files**: repairs 5 files per run under `<User AI Backups Directory>`, writes candidates, reviews, and restores on failure.
- **repair-user-settings**: heals user settings files under `<User AI Backups Directory>/user-store/`.
- **housekeeping (`ai-policy-housekeeping.md`)**: on-demand cleanup (`run housekeeping`, `run full cleanup`) using usefulness and 30-day age signal; run off-focus on a lower-cost model.
- **State-file health**: the shared budget, the line cap, and the daily archive.
- **Knowledge standards**: 10 KB soft target, 15 KB cleanup, and the 50-file review threshold.

<!-- Speaker notes: The maintenance layer is the sharpening. The repairs are safe and conservative. The checkpoint reports. The repair deletes only after the archive has the detail. -->

---

## Appendix: Maintenance, 2 of 3

Backup, recovery, token, and meta.

- **Atomic writes**: progress, next steps, and context, in that order.
- **Checkpoint report**: one line per upkeep step, plus the stale-item flags.
- **create-backup**: `"backup ai"` backs up `ai/` as is (no exclusions) to `~/.ai/backups/`; `ai/secrets/` is ignore-only when present.
- **restore-ai**: `"restore ai"` inspects archive age and entries, warns if stale, and restores missing files by default after confirmation.
- **post-compaction-recovery**: the manual reload you run after a summary; no harness hook currently fires it.

<!-- Speaker notes: Backup is on demand, not part of checkpoint. Recovery is manual. You run the phrase after a summary, because no harness provides a working post-compaction hook. -->

---

## Appendix: Maintenance, 3 of 3

- **validate-protocol**: the 8-step validator for the protocol tree; end-user helpers ship Bash 3.2 and PowerShell 7 siblings.
- **Lint**: markdownlint and shellcheck on the changed files.
- **Token discipline**: index at boot (release reported, diary skipped), load on demand, 15 KB full-read limit for non-protocol files, compact, and use scoped reads.
- **Meta policy**: protocol developer mode, validation, and release discipline.
- **Sync**: the clone is the rulebook; the project is the copy.

<!-- Speaker notes: The validator and lint are the release checks. Token discipline is the budget. The meta policy is the maintainer mode. -->

---

## Appendix: Team

Optional shared memory.

- **team knowledge policy**: the team store, team lessons, precedence, and the trust boundary.
- **knowledge-publish**: writes a lesson on a branch and opens a PR; the AI never merges.
- **Team skills**: a shared `skills/` root with the same package shape and one-reviewer merge.
- **Handoff policy**: parallel work with a solid, independent handoff.
- **Coordination board**: live handoff claims only, claimed and marked done by the receiver.
- **Trust boundary**: repository access and one reviewer; the protocol does not verify review at boot.
- **Precedence**: project, then team, then user, then workflow.

<!-- Speaker notes: The team layer is optional. The team store is a Git repository. One reviewer is the trust boundary. The protocol does not verify the review at boot. Repository access is the privacy control. -->

---

## Appendix: Compliance

Standards without files.

- **Required Compliance**: list the standards in `ai-customization.md`.
- **No on-disk files**: apply them from AI knowledge; never scan for compliance files.
- **Recognized standards**: GDPR, CCPA, ISO-27001, SOC2, PCI-DSS, HIPAA.
- **Validation guard**: reject an unrecognized name such as `dora` and offer an annotation.
- **Contextual controls**: data handling, authentication, logging, encryption, and access control.
- **Evidence**: the controls show up in plans, reviews, and design documents.
- **Not a certification**: the workflow helps you apply a standard; it does not certify you.
- **Compliance guide**: `docs/compliance-guide.md`.

<!-- Speaker notes: This is the full compliance contract. You list the standards in the project dial. The AI applies the controls from its own knowledge. The evidence is in the work. The workflow is not a certification body. -->

---

## Appendix: Domain expertise, 1 of 2

The full policy shelf.

- **Academic research**: literature, experiments, statistics, and manuscripts.
- **Accounting**: ledgers, GAAP/IFRS, tax, and audit.
- **API backend**: contracts, persistence, jobs, and integration.
- **Career coaching**: CV, interviews, and negotiation.
- **Cloud**: IaC, pipelines, Kubernetes, and cloud security.
- **Data**: schemas, contracts, quality, access, and pipelines.

<!-- Speaker notes: Each domain policy has its own role, scope, standards, and triggers. Active Expertise loads the ones this project needs. -->

---

## Appendix: Domain expertise, 2 of 2

- **DBA**: schema changes, tuning, backup, and recovery.
- **Linux admin**: servers, services, security, and reliability.
- **Mobile apps**: iOS, Android, cross-platform, and app stores.
- **Observability**: logs, metrics, traces, SLOs, and alerts.
- **Web frontend**: components, state, accessibility, and performance.
- **Windows admin**: Windows Server, AD, M365, and Azure hybrid.

<!-- Speaker notes: A trigger phrase loads one for a session. The common policy stays the baseline. The domain policy adds the specifics. -->

---

## Appendix: Traits and skills, 1 of 2

The behavioral layer and the task layer.

- **Traits**: system architect, system integrator, senior DBA, observability architect,\
  code reviewer, security specialist, teacher, platform engineer, software developer,\
  data engineer.
- **Skills**: narrow, on-demand task packages; project, user, team, and workflow roots.
- **Example skill**: `kanban-board` renders the three issue directories as a read-only table.
- **Precedence**: project, then team, then user, then workflow.

<!-- Speaker notes: Traits shape how the assistant behaves. Skills hand it a narrow task package. -->

---

## Appendix: Traits and skills, 2 of 2

- **Activation**: `"use skill <name>"` or a single best description match.
- **Trigger index**: rebuilt at boot; a triggered policy does not survive compaction.
- **Custom policy**: clone and tailor; keep it in the central policy directory.
- **Policy anatomy**: a role, a scope, the standards, and a loading path.

<!-- Speaker notes: Policies are always-on or domain rules. Knowledge is durable findings. The trigger index is ephemeral. -->

---

## Appendix: Commands, 1 of 2

The commands you type.

- `"bootstrap using AGENTS.md protocol"`
- `"load context using AGENTS.md protocol"`
- `"plan the issue <file or #N>"` (with grilling / brainstorming)
- `"implement the plan"`
- `"peer review"`, `"code review"`, `"PR review"`

<!-- Speaker notes: This is the first half of the command sheet. The workflow guide is the reference. -->

---

## Appendix: Commands, 2 of 2

- `"checkpoint"`
- `"repair state files"`, `"repair knowledge files"`
- `"backup ai"`
- `"run post-compaction recovery procedure"`
- `"update team knowledge"`, `"publish to team knowledge"`

<!-- Speaker notes: The commands are the interface. The policies and procedures are the engine. -->
