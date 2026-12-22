# Protocol Design Decisions

Curated active record of the protocol's design decisions, oldest first (soft target `<= 50 KB`). Superseded, retired, and receipt entries live in `design-docs/protocol-decisions-archive.md`. Each entry states a terse decision, context, and consequences.

<!-- ADR-INDEX:START -->
- 2026-05-21: Knowledge loading is a dedicated load-context step
- 2026-05-21: Checkpoint always updates project knowledge
- 2026-05-21: Backup is a native command, not a script
- 2026-05-21: User-facing docs avoid internal protocol labels
- 2026-05-21: Triggered procedures live with their peers
- 2026-05-21: Settings live only in the user directory
- 2026-05-21: code-review is a triggered mode, not an expertise
- 2026-06-18: No AI metadata comment headers in files
- 2026-06-18: READ-ONLY guards on every policy file
- 2026-06-18: Settings are full-loaded; knowledge is just-in-time indexed
- 2026-06-19: No markdown hyperlinks in policy files
- 2026-06-19: Protocol Developer Mode loads the decision store first
- 2026-06-19: Configuration anchors are the single source of path truth
- 2026-06-22: Descriptive file naming for AI-generated artifacts
- 2026-06-22: Codebase examination is a triggered procedure
- 2026-06-22: The shared directory is tracked in git
- 2026-06-30: State files have a single writer, and checkpoints write memory to disk
- 2026-07-04: The customization file lives at the project root
- 2026-07-04: Humanized Output rules in the common policy
- 2026-07-04: Flexible expertise-name resolution
- 2026-07-04: No boilerplate duplication across domain policies
- 2026-07-04: Load context reports missing items; bootstrap creates them
- 2026-07-04: Archive and backup exclusions
- 2026-07-25: Career coaching is one consolidated policy
- 2026-07-25: The academic-researcher policy is international and domain-neutral
- 2026-07-28: "PR review" triggers the peer-review procedure
- 2026-07-28: Reviews do not narrow to the diff
- 2026-08-08: State files live in `ai/state/`
- 2026-08-22: Protocol Developer Mode loads only active-expertise policies
- 2026-08-24: External system mutations need explicit approval
- 2026-08-24: The state-file model is per file, not global append-only
- 2026-08-25: Pre-Work Gate before any work item
- 2026-08-25: Acceptance criteria are the work-item contract
- 2026-08-25: Full file reads are an unconditional mandate
- 2026-08-25: Quality findings are phrased by intent, not metrics
- 2026-08-25: Root-only protocol files
- 2026-08-31: Ubiquitous language and ontology are dropped
- 2026-08-31: Evidence-based investigation is default behavior
- 2026-08-31: `AGENTS.md` is a router, not a catalog
- 2026-08-31: The design-document chain has a review gate
- 2026-08-31: The protocol's own design docs are deferred
- 2026-09-09: The checkpoint procedure writes the daily checkpoint file
- 2026-09-17: Issue status is the directory location
- 2026-09-19: The Investigation Contract has a self-consistency check
- 2026-09-19: Ticket background lives in Project Knowledge
- 2026-09-19: Agent document review folds into the peer-review policy
- 2026-09-19: Policy instructions are concise and what-focused
- 2026-09-20: Call-a-friend and help-a-friend decisions
- 2026-09-21: "Untried is not impossible"
- 2026-09-22: Bounded boot-time staleness heuristic
- 2026-09-22: No pre-work commits
- 2026-10-06: User Knowledge returns to just-in-time indexing
- 2026-10-06: Procedures, steps, and tiers have stable names
- 2026-10-06: Friendly release announcements live in `docs/announcements`
- 2026-10-12: ADR entries are self-contained
- 2026-10-12: Markdown Output policy consolidated
- 2026-10-12: Author identity and identifying names
- 2026-10-12: Design documentation standards
- 2026-10-12: Design docs location and boot indexing
- 2026-10-13: A plan is not a design document
- 2026-10-13: Markdown lint ignores local-only directories
- 2026-10-13: pull.rebase is a recommendation; defaultBranch is never overridden
- 2026-10-13: Universal writing rules live in the common policy
- 2026-10-13: One "checkpoint" runs all upkeep
- 2026-10-15: User-facing docs explain why the full trigger phrase is required
- 2026-10-15: The update design documents procedure
- 2026-10-18: Procedure and policy authoring standard
- 2026-10-21: The coding baseline policy defaults telemetry on for production code
- 2026-10-21: The observability policy absorbs the emission rules
- 2026-10-21: The common policy and coding-baseline state their ownership boundary
- 2026-10-27: Canonical state-file headers are visible, exact, and repairable
- 2026-10-27: Designated literal runtime blocks are normative artifacts
- 2026-10-27: AGENTS.md opens with a visible protocol banner
- 2026-10-28: Plans carry evidence and automatic peer review
- 2026-10-29: Knowledge files share one standard and one visible header
- 2026-10-29: One knowledge capture pass feeds both stores
- 2026-10-29: Knowledge repair is conservation-gated
- 2026-10-29: Knowledge standards exempt non-lesson artifacts
- 2026-10-29: Knowledge files are self-standing
- 2026-10-29: Sensitive names are scoped by store
- 2026-10-31: Work items have a terminal state and a bound close sequence
- 2026-10-31: AI state lives only under the project root ai/
- 2026-10-31: Reviews check procedural completeness on plans and close claims
- 2026-10-31: Planning does not open a feature branch
- 2026-11-03: Policy references resolve from the Workflow AI Policies Directory
- 2026-11-03: Work-item delivery lives in two procedures, with merge modes
- 2026-11-07: Load context reports workflow-clone freshness
- 2026-11-08: Policy trigger declarations, index, and dispatch
- 2026-11-08: Procedure modules, session semantics, and thin AGENTS.md
- 2026-11-08: Trigger model invariants and change rule
- 2026-11-09: Load-context boot discovery is targeted, bounded, and OS-agnostic
- 2026-11-09: Knowledge stores use topic files, a 50-file review threshold, evidence deletion, retirement, and a lookup rule
- 2026-11-09: Skills are a separate on-demand layer with drop-in packages
- 2026-11-13: Outbound content scrub uses two destination classes and an unconditional secret rule
- 2026-11-13: Handoffs use a dedicated policy, a creation review, and a single-writer-safe autonomy
- 2026-11-16: Policy loading is a declared, checked contract
- 2026-11-16: The common policy never names a policy file
- 2026-11-16: Core domain protocols extract into declared plug-in policies
- 2026-11-16: The universal engineering and testing standards stay in the common policy
- 2026-11-18: The common policy becomes rules-only and keeps its rationale in the ADR ledger
- 2026-11-19: The checkpoint records a discussed idea in next-steps
- 2026-11-19: The user directory and the default shell are configurable
- 2026-11-19: The user settings get a repair procedure
- 2026-11-19: The tool ladder forbids a runtime for file operations
- 2026-11-19: The boot builds its own index and the helper is optional
- 2026-11-19: Out-of-band backup scripts complement the native backup
- 2026-11-20: State files share one 30 KB budget and live items are condensed
- 2026-11-20: Backup scripts stream progress, prune heavy trees, and gate permission checks by platform
- 2026-11-22: Team Knowledge store is a reviewed Git repository with procedure-loaded policy
- 2026-11-22: Team Skills reuse the Team Knowledge repository with four-scope precedence
- 2026-11-24: Post-compaction recovery is manual, not automatic
- 2026-11-24: The implementation request approves the plan's close sequence
- 2026-11-24: The docs describe the protocol and the modules govern
- 2026-11-24: A tracked customization is valid
- 2026-11-25: The code-review policy owns the uniform blocking gate
- 2026-11-25: The deferred plan-quality rules land
- 2026-11-25: Four scopes replace the global wording
- 2026-11-26: Checkpoint report separates Current position, plain Next steps, and delta log
- 2026-11-26: The verification runbook and the verdict-hash rules are retired
- 2026-11-26: The repository records executable bits explicitly
- 2026-11-26: Slides use a code-driven diagram pipeline and a presentation policy
- 2026-11-26: Role customization presets live in docs/examples/customization-presets/
- 2026-11-26: Sync script init mode resolves roles from the live presets directory
- 2026-11-26: Docs-only changes may land without a release
- 2026-11-26: The ADR store carries a checked index
- 2026-11-26: Grilling uses a frontier, numbered questions, and a facts-decisions split
- 2026-11-26: The Non-Negotiables index has no fixed count
- 2026-12-07: Restore ai inspects backup age and restores missing files by default
- 2026-12-08: PR triage uses a shared trigger policy and read-only provider CLIs
- 2026-12-08: Issue triage combines local and upstream open tickets read-only
- 2026-12-08: Peer review checks pipeline impact, caller blast radius, testing, and explicit waivers
- 2026-12-08: Thinking modes guard interactive Q&A, re-ask contradictions, and structure brainstorming
- 2026-12-08: Issue management adds duplicate checks, one-way Blocked by gating, and tracker CLI parity
- 2026-12-08: Codebase examination uses fixed-shape per-repo maps, codebase refresh triggers, and CI entrypoints
- 2026-12-08: Nested multi-repo codebase maps live under ai/knowledge/codebase-maps/ with knowledge exemptions
- 2026-12-08: Coordination boards, ticket shadows, repair manifests, freeform directories, and announcements carry explicit shapes
- 2026-12-08: Knowledge repair pre-scans and skips compliant files, retires dry run, and state repair batch-archives old progress
- 2026-12-08: Refactoring and upgrading ships as a standalone trigger policy enforcing baseline-first sequential execution
- 2026-12-09: Slide deck readability is enforced by a rendered-size gate
- 2026-12-10: All slide diagrams are source-backed and the legacy gate exemption is removed
- 2026-12-10: Active protocol decisions stay under 50 KB with an archive and narrow meta ADR trigger
- 2026-12-10: Checkpoint artifacts use an LLM-free acceptance spec and git-range checker
- 2026-12-11: Documentation is checked for links only, not for wording or counts
- 2026-12-12: Review and fix-and-verify loops stop after 3 rounds, and the reference search replaces the CI provider list
- 2026-12-12: Load context does not read the diary, and diary sections stay short
- 2026-12-13: Questions to the user are written in plain words with an example
- 2026-12-13: Knowledge repair runs five files per run with its own policy
- 2026-12-14: Grilling and planning read the live files first, and map freshness has two outcomes
- 2026-12-14: Rules are added only for cases that have happened
- 2026-12-14: The review gate blocks on Critical and Major findings, and plan review is proportional
- 2026-12-14: A docs-only change has no plan and no review, and its definition lives in the customization file
- 2026-12-14: The baseline chore commit is dropped, and dirty ai/ paths ride onto the feature branch
- 2026-12-14: Tests check structure and behavior, never prose or live counts, and the policy floor is removed
- 2026-12-14: The PowerShell 7 checkpoint checker is retired because development tooling runs on Linux only
- 2026-12-14: End-user helper scripts need a Bash and a PowerShell 7 version, and maintainer tools stay Linux only
- 2026-12-14: The HTML slide deck is rebuilt only when the user asks, and no test compares it with a fresh build
- 2026-12-15: Load context reports the workflow release
- 2026-12-15: Full file reads cover protocol files and work files under 15 KB
- 2026-12-16: The handoff policy is a trigger plug-in that owns a fixed-shape coordination board
- 2026-12-22: Planning requests route through the issue contract, external keys work directly, and recovery lists unloaded trigger policies
- 2026-12-22: Repair procedures write manifests, candidates, and backups only under User AI Backups Directory
<!-- ADR-INDEX:END -->

## 2026-05-21: Knowledge loading is a dedicated load-context step

Project-knowledge loading is its own numbered step in load-context, marked "do not merge" with the earlier step, because a trailing sentence is silently skipped.

## 2026-05-21: Checkpoint always updates project knowledge

The checkpoint procedure requires a project-knowledge review and update on every run, confirming even when nothing changed.

## 2026-05-21: Backup is a native command, not a script

Interactive backup uses a native one-liner embedded in `PROCEDURE CREATE-BACKUP`; the standalone single-project backup script was removed.

## 2026-05-21: User-facing docs avoid internal protocol labels

`README.md` and `docs/` describe behavior in plain language and never expose internal tier or procedure labels such as `PROCEDURE LOAD-CONTEXT` or `TIER CONFIGURATION`.

## 2026-05-21: Triggered procedures live with their peers

Every triggered procedure lives in `ai/procedures/` under `TIER TRIGGERED-PROCEDURES`; none sit outside the procedure directory.

## 2026-05-21: Settings live only in the user directory

User settings live only at `~/.ai/settings/` (the **User AI Settings Directory**); a `settings/` directory at project root is invalid.

## 2026-05-21: code-review is a triggered mode, not an expertise

`code-review` is never listed under Active Expertise; it loads on the `"peer review"` trigger so reviewer mode is not active permanently.

## 2026-06-18: No AI metadata comment headers in files

Files carry no `Created-by`, `Updated-by`, `Last modified`, or `Intent` headers; Git history is the authoritative record.

## 2026-06-18: READ-ONLY guards on every policy file

Every policy file opens with `DO NOT MODIFY`, carries `READ-ONLY START` and `READ-ONLY END` markers verified by validation, and references `ai-policy-common.md` consistently; `"robust"` is permitted prose.

## 2026-06-18: Settings are full-loaded; knowledge is just-in-time indexed

User settings load in full at boot because they are small and needed immediately; User Knowledge and Project Knowledge are indexed at boot and loaded on demand.

## 2026-06-19: No markdown hyperlinks in policy files

Policy files and `AGENTS.md` contain no `[text](path)` hyperlinks, using bold configuration anchors or backticks instead because files are read from user project roots. Link checkers skip policy files and `AGENTS.md`.

## 2026-06-19: Protocol Developer Mode loads the decision store first

When PWD matches the **Workflow AI Directory**, the AI reads `design-docs/protocol-decisions.md` in full before editing any protocol file (`AGENTS.md`, `ai-policy-meta.md`).

## 2026-06-19: Configuration anchors are the single source of path truth

No hardcoded inline path accompanies a configuration anchor; the anchor resolves the path so definitions cannot drift.

## 2026-06-22: Descriptive file naming for AI-generated artifacts

AI-generated knowledge, documentation, and workflow artifacts under `ai/` and `docs/` use descriptive kebab-case names; source code, tests, configs, and fixed protocol names are exempt.

## 2026-06-22: Codebase examination is a triggered procedure

`ai-policy-codebase-examination.md` activates via `"examine this codebase"` or `"codebase examination"`, uses disk-as-memory and a four-phase workflow, and bans vector databases and external indexers.

## 2026-06-22: The shared directory is tracked in git

The protocol repo's `.gitignore` tracks `ai/shared/` and `ai/knowledge/`, while user project templates keep `ai/` private by default.

## 2026-06-30: State files have a single writer, and checkpoints write memory to disk

Boot reads state files fresh and reports line/byte proof; only the project-root orchestrator session writes `ai/state/` (ownership is by session identity, not role label). Checkpoints read on-disk state files fresh, reconcile board and handoffs first, serialize memory to disk, and stop on same-item conflicts.

## 2026-07-04: The customization file lives at the project root

`ai-customization.md` sits at project root beside `AGENTS.md` and holds **Workflow AI Directory**, keeping `AGENTS.md` read-only across projects.

## 2026-07-04: Humanized Output rules in the common policy

`ai-policy-common.md` owns `## Humanized Output`: short active sentences, everyday words, senior-engineer tone, and no em dashes, AI-tell vocabulary, rule-of-three padding, or hedging stacks.

## 2026-07-04: Flexible expertise-name resolution

Boot resolves each Active Expertise token by checking `ai-policy-<name>.md` first and `<name>.md` second recursively under **Workflow AI Policies Directory**.

## 2026-07-04: No boilerplate duplication across domain policies

Domain policies do not duplicate bootstrap-entry or path-resolution boilerplate; one note in `ai-policy-common.md` covers all of them.

## 2026-07-04: Load context reports missing items; bootstrap creates them

`load-context` is read-only except for deterministic `ai/` directory and `issue-template.md` creation; `bootstrap` owns full workspace initialization.

## 2026-07-04: Archive and backup exclusions

All `find` and `list` commands exclude `.tar*` and `.zip` files, and the **User AI Backups Directory** is never scanned, listed, or read at boot.

## 2026-07-25: Career coaching is one consolidated policy

`ai-policy-career-coaching.md` consolidates resume, interview, and job-search coaching under the single expertise token `career-coaching`.

## 2026-07-25: The academic-researcher policy is international and domain-neutral

`ai-policy-academic-researcher.md` uses international ethics and integrity frameworks (Singapore Statement, ALLEA, ORI, COPE, ICMJE, FAIR, GDPR) with vendor-neutral placeholders.

## 2026-07-28: "PR review" triggers the peer-review procedure

`"PR review"` triggers `PROCEDURE RUN-PEER-REVIEW`, fetching latest refs, diffing source against target, re-fetching on re-review, and exiting on merge or close.

## 2026-07-28: Reviews do not narrow to the diff

Reviews inspect the diff, full touched files, caller blast radius, CI/CD pipelines, live state, and observability signals, and list unchecked items under `## Not Checked`.

## 2026-08-08: State files live in `ai/state/`

`context.md`, `progress.md`, and `next-steps.md` live in `ai/state/` under the **Project AI State Files** anchor.

## 2026-08-22: Protocol Developer Mode loads only active-expertise policies

In Protocol Developer Mode, `load-context` and `post-compaction-recovery` skip scanning `ai/policies/` (the distribution tree) and load only `ai-policy-common.md` plus `## Active Expertise` policies; ordinary projects still load all custom policies in `ai/policies/`.

## 2026-08-24: External system mutations need explicit approval

Propose exact text and wait for human approval before modifying any external tracker, code host, wiki, or chat system.

## 2026-08-24: The state-file model is per file, not global append-only

`next-steps.md` is forward-only with delete-on-done; `progress.md` is chronological completed history; `context.md` is edited in place for present state.

## 2026-08-25: Pre-Work Gate before any work item

Before coding, run scope discovery, acceptance-criteria review, shared understanding (grilling/brainstorming), proportional design depth, removal safety, optional pre-work announcement, and framework alignment.

## 2026-08-25: Acceptance criteria are the work-item contract

Review acceptance criteria before design for ambiguity or untestability, and trace every criterion to an LLD item or behavioral assertion.

## 2026-08-25: Full file reads are an unconditional mandate

Read every file reasoned about from line 1 to EOF (re-reading from disk as needed), state the filename and line count for decision-driving reads, and never truncate investigation output except when filtering log-like bulk data.

## 2026-08-25: Quality findings are phrased by intent, not metrics

Describe code-quality issues by responsibility and intent rather than bare numeric thresholds that models can game.

## 2026-08-25: Root-only protocol files

`AGENTS.md` and `ai-customization.md` are honored only at the project root and ignored in subdirectories.

## 2026-08-31: Ubiquitous language and ontology are dropped

Dedicated ubiquitous-language files and ontologies are permanently rejected; domain terms live in design docs when needed.

## 2026-08-31: Evidence-based investigation is default behavior

`AGENTS.md` requires investigating before asserting and points to the Investigation Contract in `ai-policy-common.md`, which mandates wide-scoping the cone of influence, local-first source precedence, citing sources, or writing `"not verified"`.

## 2026-08-31: `AGENTS.md` is a router, not a catalog

Keep `AGENTS.md` thin with three layers: always-on read-first rules, triggered procedures loading dedicated policies, and Active Expertise for persistent domain rules.

## 2026-08-31: The design-document chain has a review gate

Follow the chain (notes, vision, PRD, HLD, LLD, ADRs, delivery ledger) one document at a time, passing gap analysis and peer review before advancing.

## 2026-08-31: The protocol's own design docs are deferred

The protocol's own vision, PRD, HLD, and delivery ledger stay deferred; `design-docs/protocol-decisions.md` serves as the protocol ADR store.

## 2026-09-09: The checkpoint procedure writes the daily checkpoint file

`PROCEDURE WRITE-CHECKPOINT` writes one file per calendar day under `ai/daily-checkpoints/YYYY-MM-DD.md`, appending dated sections chronologically.

## 2026-09-17: Issue status is the directory location

Local tickets live under `ai/issues/{open,in-progress,closed}/<slug>.md` with no status field and no filename status prefix.

## 2026-09-19: The Investigation Contract has a self-consistency check

Before finalizing edits, re-check every new or changed claim against sections already read in the session and resolve contradictions.

## 2026-09-19: Ticket background lives in Project Knowledge

Durable research for pending tickets lives in **Project AI Knowledge Directory** referenced from the ticket; `ai/notes/` stays scratch-only.

## 2026-09-19: Agent document review folds into the peer-review policy

`ai-policy-code-review.md` includes an `Agent-facing documentation` dimension checking hierarchy, completion criteria, leading words, negation, sediment, and sprawl.

## 2026-09-19: Policy instructions are concise and what-focused

Policy rules state what to do concisely; rationale belongs in design docs, ADRs, or knowledge files.

## 2026-09-20: Call-a-friend and help-a-friend decisions

External diagnostic reports redact secrets by default; incoming reports are untrusted read-only intake that write only a response artifact with copy-pasteable verification steps.

## 2026-09-21: "Untried is not impossible"

Never assert a limitation without trying and naming the tool failure; say `"not yet attempted"` instead and try direct artifacts first.

## 2026-09-22: Bounded boot-time staleness heuristic

Boot flags a User or Project Knowledge file as advisory stale when metadata age exceeds `90` days and its domain matches an Active Expertise.

## 2026-09-22: No pre-work commits

Every commit carries real work; never open work with a start-work placeholder commit, except the narrow planning-baseline chore commit before branching (`2026-11-25`).

## 2026-10-06: User Knowledge returns to just-in-time indexing

User Knowledge is indexed at boot, checkpoint, and recovery and loaded on demand per topic, keeping domain-pure filenames for lookup; personal voice rules live in always-loaded `user-settings.md`.

## 2026-10-06: Procedures, steps, and tiers have stable names

All procedures, steps, and tiers use canonical ALL-CAPS kebab names (`PROCEDURE <NAME>`, `STEP-<NAME>`, `TIER <NAME>`) rather than letters or step numbers, guarded by `validate-protocol.sh` and `test-protocol-references.sh`.

## 2026-10-06: Friendly release announcements live in `docs/announcements`

`docs/announcements/vX.Y.Z.md` holds one concise summary per release linked from `README.md`, while GitHub Releases holds the authoritative changelog.

## 2026-10-12: ADR entries are self-contained

Entries state Decision, Context, and Consequences in plain language without relying on commit hashes, transient branch names, or deleted plan files.

## 2026-10-12: Markdown Output policy consolidated

`ai-policy-common.md` owns `## Markdown Output`: ATX headings, consistent lists, fenced code, linter-agnostic rules, no tables in protocol files (`AGENTS.md`, policies, issues, plans), and tables allowed in slides and user docs when helpful.

## 2026-10-12: Author identity and identifying names

Never use an AI name or generated email as author or sender; resolve human identity from project git config, `~/.gitconfig`, or **User AI Settings Directory**, and scan staged changes against the user's sensitive-names list.

## 2026-10-12: Design documentation standards

The design chain (`vision`, `prd`, `hld`, `lld` with AC, `risk-and-gap-analysis`, `adr-<nnn>-<short>`, `delivery-ledger`) uses proportional depth, sequential unique IDs, and lives in `design-docs/` beside code.

## 2026-10-12: Design docs location and boot indexing

Boot, recovery, and checkpoint re-affirmation index every `design-docs/` directory up to five levels deep (pruning heavy trees), while `"migrate design docs"` is the sole cross-location mover from `ai/knowledge/`.

## 2026-10-13: A plan is not a design document

Plans live under `ai/plans/` (never `design-docs/`), hold transient implementation HLD/LLD/AC/ADRs, and fold into the closed ticket.

## 2026-10-13: Markdown lint ignores local-only directories

`.markdownlint-cli2.jsonc` ignores `ai/secrets/`, `ai/code-review-reports/`, `ai/artifacts/`, `ai/daily-checkpoints/`, and `ai/notes/`, while linting `ai/policies/`, `ai/procedures/`, `ai/issues/`, `ai/plans/`, `ai/state/`, `ai/knowledge/`, `docs/`, and root markdown.

## 2026-10-13: pull.rebase is a recommendation; defaultBranch is never overridden

Git config templates recommend `pull.rebase = true` without enforcing it in adequacy checks, and suggest `defaultBranch = main` only for new configs.

## 2026-10-13: Universal writing rules live in the common policy

Universal prose and markdown rules stay in `ai-policy-common.md`; `user-settings.md` keeps only personal voice, greetings, sign-offs, and personal word preferences.

## 2026-10-13: One "checkpoint" runs all upkeep

`PROCEDURE WRITE-CHECKPOINT` runs atomic state writes, daily diary append, state-file trimming, project and user knowledge capture, report-only housekeeping, and grouped reporting; single-step aliases run only knowledge steps.

## 2026-10-15: User-facing docs explain why the full trigger phrase is required

Docs explain that `"load context using AGENTS.md protocol"` prevents assistants from falling back to hidden memory instead of reading `AGENTS.md`.

## 2026-10-15: The update design documents procedure

`PROCEDURE UPDATE-DESIGN-DOCS` (`ai-policy-design-docs.md`) gates design-doc writes behind change-set proposal, challenge questions, and per-document diffs, updating the delivery ledger; in Protocol Developer Mode, protocol ADR entries ship directly with approved changes.

## 2026-10-18: Procedure and policy authoring standard

`ai-policy-meta.md` enforces policy structure (`DO NOT MODIFY`, `READ-ONLY` markers, title, purpose, `## Triggers`, `## Loading`, `## Scope`, `## References`), imperative one-sentence rules, banned modals/qualifiers, and procedure headers via `validate-policy-authoring.sh`.

## 2026-10-21: The coding baseline policy defaults telemetry on for production code

`ai-policy-coding-baseline.md` (`coding-baseline` expertise) stays opt-in, defaults Four Golden Signals telemetry on for production services (asking before adding dependencies), keeps non-production scripts telemetry-free, and dispatches to domain policies.

## 2026-10-21: The observability policy absorbs the emission rules

`ai-policy-observability.md` owns structured logs, trace context, bounded labels, health/readiness, and Four Golden Signals; `coding-baseline` keeps code-level export safety rules.

## 2026-10-21: The common policy and coding-baseline state their ownership boundary

`ai-policy-common.md` owns universal engineering principles (SOLID, DRY, YAGNI, TDD, file validation); `ai-policy-coding-baseline.md` owns code-construction operations.

## 2026-10-27: Canonical state-file headers are visible, exact, and repairable

`ai-policy-common.md` defines verbatim HTML-comment-delimited visible rule headers for `context.md`, `progress.md`, `next-steps.md`, and daily checkpoints, verified at boot and repaired only via `repair state files`.

## 2026-10-27: Designated literal runtime blocks are normative artifacts

Fenced blocks explicitly designated by an owning policy as normative literal artifacts (such as canonical headers and `## Triggers` lists) are exempt from `### Rule Structure`.

## 2026-10-27: AGENTS.md opens with a visible protocol banner

`AGENTS.md` follows its raw HTML read-only comment with a visible blockquote protocol banner while keeping `# AI Bootstrap Entry Point` as the sole H1.

## 2026-10-28: Plans carry evidence and automatic peer review

Every plan includes `## Evidence`, passes automatic independent peer review (`APPROVED` verdict required before implementation), and logs every review round.

## 2026-10-29: Knowledge files share one standard and one visible header

Both User and Project Knowledge files open with the verbatim `> **Knowledge file.**` blockquote header and use `Context`, `Rule or Fix`, `Why`, and `Verify` sections without tables or session bookkeeping.

## 2026-10-29: One knowledge capture pass feeds both stores

`PROCEDURE WRITE-CHECKPOINT` classifies findings once as project, user, or both (where "both" means a cross-project lesson plus a distinct project application, never a verbatim duplicate).

## 2026-10-29: Knowledge repair is conservation-gated

`PROCEDURE REPAIR-KNOWLEDGE-FILES` (`repair knowledge files` trigger equals approval) uses item manifests, backups, temporary candidates, independent `APPROVED` review, and preserve-on-conflict aborts.

## 2026-10-29: Knowledge standards exempt non-lesson artifacts

`issue-template.md`, `tickets/` shadows, `codebase-maps/`, and legacy unmigrated design docs under `ai/knowledge/` keep their own schemas and are exempt from lesson headers.

## 2026-10-29: Knowledge files are self-standing

Knowledge files carry needed context inline without pointers to other knowledge files, docs, policies, artifacts, backups, or state files.

## 2026-10-29: Sensitive names are scoped by store

Project Knowledge may retain identifying project/client names when untracked (scanning tracked files before commit); User Knowledge strips all identifying names; raw secrets are banned in both.

## 2026-10-31: Work items have a terminal state and a bound close sequence

Plans carry `## Close Sequence` binding repo, base ref, branch, merge mode, ticket, baseline, and release; work is complete only when closed with plan attached, checkpointed, merged/deleted, pushed, and tagged/released if applicable.

## 2026-10-31: AI state lives only under the project root ai/

Multi-repo work stores state and checkpoints only under project-root `ai/`, never inside secondary repositories.

## 2026-10-31: Reviews check procedural completeness on plans and close claims

`ai-policy-code-review.md` verifies `## Close Sequence` binding, terminal-gate evidence, and meta ADR compliance on plans and close claims (missing items block as Major).

## 2026-10-31: Planning does not open a feature branch

Tickets stay in `open/` and plans stay untracked on trunk during planning; code/config edits wait for `"implement the plan"` to commit the baseline and open the branch.

## 2026-11-03: Policy references resolve from the Workflow AI Policies Directory

Policy files are named without directories and resolved from **Workflow AI Policies Directory** (with `support-files/` and `design-docs/protocol-decisions.md` resolved from **Workflow AI Directory**), eliminating hardcoded protocol-tree paths.

## 2026-11-03: Work-item delivery lives in two procedures, with merge modes

`PROCEDURE MANAGE-ISSUES` owns ticket operations and planning; `PROCEDURE IMPLEMENT-PLAN` owns branch delivery and release (`## Merge Policy`: `direct`, `pr`, or `auto`). Local tickets close in the branch commit before one squash-merge to trunk; external tickets close when merged.

## 2026-11-07: Load context reports workflow-clone freshness

`STEP-WORKFLOW-VERSION-CHECK` compares **Workflow AI Directory** local `HEAD` with `origin HEAD` read-only (no fetch, no credential helper, ~3s cap) and reports a non-blocking skip or status in `ITEM WORKFLOW-VERSION`.

## 2026-11-08: Policy trigger declarations, index, and dispatch

Policies and procedures share one normalized whole-word trigger namespace via `## Triggers` (`#N` placeholder allowed only in procedure triggers), indexed ephemerally in working context by `STEP-PROTOCOL-INDEX` and gated by Directive versus Inquiry (`"use policy <name>"` bypasses the gate, not Level 0 rules).

## 2026-11-08: Procedure modules, session semantics, and thin AGENTS.md

Procedure bodies live in `(Workflow AI Directory)/ai/procedures/` (`# PROCEDURE <NAME>: ...`), leaving `AGENTS.md` a thin router (`<= 160` lines, `<= 2,400` words, `<= 24,900` bytes). Triggered policies are session-scoped and do not survive compaction.

## 2026-11-08: Trigger model invariants and change rule

- INV-001: one declaration format (`## Triggers`, one literal phrase per bullet).
- INV-002: one shared namespace; cross-module duplicates and containment collisions are invalid; same-module variants deduplicate.
- INV-003: case-, whitespace-, hyphen-, and punctuation-insensitive whole-word matching; ASCII-only phrases.
- INV-004: policy triggers optional; procedure modules require at least one; empty sections invalid.
- INV-005: one shared index step (`STEP-PROTOCOL-INDEX`) in `AGENTS.md`.
- INV-006: ephemeral index (no cache/state file); optional read-only helper allowed; authoring validator stays dev-time.
- INV-007: deterministic candidate match plus Directive versus Inquiry gate; distinct triggers run once each in order.
- INV-008: static violations fail validation; runtime violations report and skip; fixed 10-term error vocabulary.
- INV-009: index records metadata and `index-source` only, never body text.
- INV-010: procedure bodies live only in `(Workflow AI Directory)/ai/procedures/`; no project procedure directory.
- INV-011: workflow and project policies dedupe by path; recursive policies, flat procedures; hidden/archive/escaping symlinks skipped.
- INV-012: same-name project module replaces workflow module; replaced triggers stay reserved.
- INV-013: triggered policies stay session-scoped; procedures run once; no unload command.
- INV-014: thin `AGENTS.md` targets enforced by `validate-protocol.sh`.
- INV-015: staged delivery; skills reuse module model without `## Triggers`.
- INV-016 (amended 2026-11-09): `#N` suffix is the only pattern syntax, retained in procedure `## Triggers`.

Change rule: invariant, module-type, syntax, scope, lifecycle, or failure-behavior changes require an ADR amendment and matching validator/test updates.

## 2026-11-09: Load-context boot discovery is targeted, bounded, and OS-agnostic

Boot scans only named boot roots under `Boot Scan Exclusions` (16 KB bound), states outcomes/constraints before shell commands, and uses standard OS-agnostic tools (`pwsh` 7+ if on Windows). Since 2026-12-12 boot no longer reads the daily checkpoint (see the 2026-12-12 diary entry).

## 2026-11-09: Knowledge stores use topic files, a 50-file review threshold, evidence deletion, retirement, and a lookup rule

Knowledge files use `<= 6` hyphenated topic segments, split only by task topic, merge files under `3,000` bytes into nearest topics, review stores at `50` files (excluding `tickets/`, `codebase-maps/`, `issue-template.md`), delete incident evidence during repair, keep one lesson in one store, and read matching files in full at task start.

## 2026-11-09: Skills are a separate on-demand layer with drop-in packages

`ai/skills/<name>/SKILL.md` packages (`name`, `<= 200`-char `description`, matching kebab dir) are indexed by `STEP-SKILLS-INDEX` (16 KB bound, no body read at boot), activated via `"use skill <name>"` or single best description match, never override Level 0-3 rules, and require explicit approval for helpers.

## 2026-11-13: Outbound content scrub uses two destination classes and an unconditional secret rule

Artifacts leaving the project pass `## Outbound Content Scrub`: Class A (internal/same-audience) keeps names and infra detail; Class B (external) strips names, internal hosts, URLs, IDs, and paths; secrets/credentials are removed unconditionally in all classes, with chat-only category counts and visual/metadata checks for non-text exports.

## 2026-11-13: Handoffs use a dedicated policy, a creation review, and a single-writer-safe autonomy

`ai-policy-handoff.md` and `PROCEDURE CREATE-HANDOFF` draft under `ai/artifacts/handoffs/`, require `APPROVED` peer review before writing `ai/shared/handoffs/`, allow receiver branch merges under valid authorization without touching `ai/state/`, and update `validate-policy-authoring.sh` to ignore headings inside fenced blocks.

## 2026-11-16: Policy loading is a declared, checked contract

All workflow policies declare an optional `## Loading` section (`Mode: boot|trigger|procedure|expertise`, with `Load in: <procedure-stem>` for `procedure`, `## Triggers` required only for `trigger`) except `ai-policy-common.md`, which stays undeclared because `STEP-WORKFLOW-ACCESS` loads it unconditionally; verified by `validate-policy-authoring.sh` and `design-docs/specs/policy-loading-contract.md` (exempt from design-doc rules).

## 2026-11-16: The common policy never names a policy file

`ai-policy-common.md` (`# AI Policy: Common Guardrails`) names no `ai-policy-*.md` file outside its canonical state-file header literal blocks, and its `## References` lists only `AGENTS.md` and the procedure layer.

## 2026-11-16: Core domain protocols extract into declared plug-in policies

Outbound content scrub, knowledge standards, issue management, design docs (`ai-policy-design-docs.md`, `Mode: procedure`), and thinking modes live in dedicated plug-in policies loaded on trigger or procedure, keeping thin invariants in `ai-policy-common.md`.

## 2026-11-16: The universal engineering and testing standards stay in the common policy

`ai-policy-common.md` retains `## Universal Testing Standards`, `## Universal Engineering Standards`, and `### Git Configuration` because delivery/TDD rules apply across all work, while `ai-policy-coding-baseline.md` remains opt-in.

## 2026-11-18: The common policy becomes rules-only and keeps its rationale in the ADR ledger

`ai-policy-common.md` uses one-sentence imperative bullets with rationale kept here: Goodhart's Law on metrics, SOLID/YAGNI for maintainability, Trunk-Based Development and Conventional Commits for CI/releases, verbose names for JIT lookup, Humanized Output against AI tells, real human git identity, verified CLI flags, risk-scaled Pre-Work Gate, and pre-review linter validation.

## 2026-11-19: The checkpoint records a discussed idea in next-steps

`PROCEDURE WRITE-CHECKPOINT` adds one `next-steps.md` item for each potential problem or solution raised in discussion even when scope is unsettled; mid-session state writes remain forbidden.

## 2026-11-19: The user directory and the default shell are configurable

`ai-customization.md` supports **User AI Directory** (default `[HOME]/.ai/`) and `**Default Shell**`, and `user-settings.md` supports `Default Shell Path`, read at boot before running shell commands.

## 2026-11-19: The user settings get a repair procedure

`PROCEDURE REPAIR-USER-SETTINGS` (`ai-policy-user-settings.md`) consolidates `~/.ai/settings/` (`Identity` split from `Profile`, verified tool paths, redacted secrets) using manifests, dry-run, backups, and `APPROVED` review.

## 2026-11-19: The tool ladder forbids a runtime for file operations

`## Tool Selection` unconditionally forbids Python or other runtimes for searching, creating, appending to, or editing files; built-in tools run first.

## 2026-11-19: The boot builds its own index and the helper is optional

Boot builds `STEP-PROTOCOL-INDEX` inline via built-in reader, glob, and search (`index-source=builtin`); `support-files/index-protocol.sh` and `validate-policy-authoring.sh --index` are dev/release tools only.

## 2026-11-19: Out-of-band backup scripts complement the native backup

`support-files/backup-ai.{sh,ps1}` provide unattended multi-project backups alongside interactive `PROCEDURE CREATE-BACKUP`, archiving `ai/` (secrets opt-out via `--exclude-secrets`) and `ai-customization.md` to `$HOME/.ai/backups/`.

## 2026-11-20: State files share one 30 KB budget and live items are condensed

`context.md`, `progress.md`, and `next-steps.md` share a `30,720`-byte advisory budget; lines over `300` chars condense to `<= 3`-line stubs preserving all identifiers after copying full text to the daily checkpoint, with number-free canonical headers.

## 2026-11-20: Backup scripts stream progress, prune heavy trees, and gate permission checks by platform

Out-of-band backup scripts stream progress, prune heavy build/vendor trees, enforce mode `600` on POSIX, and warn without deleting archives when POSIX mode checks are unavailable on Windows/Git Bash.

## 2026-11-22: Team Knowledge store is a reviewed Git repository with procedure-loaded policy

Team Knowledge is an optional Git-backed third scope (`Team AI Directory`, `Team AI Knowledge Repository`) storing flat lessons under `knowledge/` (`ai-policy-team-knowledge.md`, `Mode: procedure` with `STEP-TEAM-KNOWLEDGE-INDEX` boot exception), Class A scrubbed, filename-indexed offline with `[PENDING]` degradation, precedence `project > team > user`, and PR-only publishing (`PROCEDURE KNOWLEDGE-PUBLISH`).

## 2026-11-22: Team Skills reuse the Team Knowledge repository with four-scope precedence

Team skills live at `<Team AI Directory>/skills/` (read-only consumption via PR review trust boundary, no separate publish trigger or tombstone fields, `project > team > user > workflow` precedence in `STEP-SKILLS-INDEX`, personal skills root deferred), with rules owned by `ai-policy-common.md` `## Skills`.

## 2026-11-24: Post-compaction recovery is manual, not automatic

`PROCEDURE POST-COMPACTION-RECOVERY` is user-invoked because no harness hook fires reliably after compaction to inject rules; it stays additive, reads no state files or daily checkpoints, matches syntactic compaction signals, and opens with `**[Reloading key files into context...]**`.

## 2026-11-24: The implementation request approves the plan's close sequence

`"implement the plan"` authorizes the branch, commits, push, and every close action named in `## Close Sequence` (trunk merge, tag, release, external writes); branch approval alone covers commits and pushes on the branch.

## 2026-11-24: The docs describe the protocol and the modules govern

User-facing docs (`README.md`, `docs/`) describe the protocol; `AGENTS.md`, `ai/policies/`, and `ai/procedures/` are authoritative and win any conflict.

## 2026-11-24: A tracked customization is valid

`STEP-STRUCTURAL-AUDIT` accepts a tracked `ai-customization.md` and warns only when it is untracked and absent from `.gitignore`; the workflow repo tracks its own copy while bootstrap keeps ignore-by-default for new projects.

## 2026-11-25: The code-review policy owns the uniform blocking gate

`ai-policy-code-review.md` blocks approval on every Critical, Major, and Minor finding across diff, reviewed-file, and ticket scopes (Suggestion stays optional; security/compliance waivers require `## Accepted Risks / Waivers`).

## 2026-11-25: The deferred plan-quality rules land

`ai-policy-issue-management.md` enforces the `### Plan Template`, `>= 1` behavioral assertion per AC, proportional depth (`S`/`M` vs `L`/`XL`), and the narrow planning-baseline chore commit before opening an implementation branch.

## 2026-11-25: Four scopes replace the global wording

The protocol uses four scope names (`Workflow`, `User`, `Team`, `Project`) across `AGENTS.md` anchors, `ai/knowledge/`, `~/.ai/{knowledge,settings,skills,backups}/`, and `Team AI Directory` (`knowledge/`, `skills/`); `sync-agents-md` migrates legacy layouts after verified backups without creating symlinks.

## 2026-11-26: Checkpoint report separates Current position, plain Next steps, and delta log

`PROCEDURE WRITE-CHECKPOINT` prints `Current position` (status and `Last active`), then a plain `Next steps` list of all open `next-steps.md` items with ticket paths, then `[PROGRESS]` and `[CONTEXT]` transaction deltas.

## 2026-11-26: The verification runbook and the verdict-hash rules are retired

Per-fixture verification commands live in the test scripts and `tests/run-all.sh` (not a separate runbook), and SHA-256 verdict-hash binding is removed from `ai-policy-code-review.md`.

## 2026-11-26: The repository records executable bits explicitly

Because the repo sets `core.fileMode=false`, new executable scripts require `git update-index --chmod=+x <file>`.

## 2026-11-26: Slides use a code-driven diagram pipeline and a presentation policy

`ai-policy-presentation.md` (`Mode: trigger`, `presentation standards`) governs slides and code-driven D2 diagrams (`docs/slides/diagrams/src/*.d2` + `manifest.tsv`); `docs/simple-ai-workflow-slides.md` is canonical and generates `docs/slides/simple-ai-workflow-slides.html`.

## 2026-11-26: Role customization presets live in docs/examples/customization-presets/

Eight full `ai-customization.md` role presets live under `docs/examples/customization-presets/` (adding `Platform Engineer`, `Software Developer`, and `Data Engineer` traits; pre-filled compliance stays a suggestion).

## 2026-11-26: Sync script init mode resolves roles from the live presets directory

`sync-agents-md.{sh,ps1}` `--init --role` and `--list-presets` derive roles from `docs/examples/customization-presets/` (checked against docs by tests), forbid `--source` and `Default Shell` in presets, validate target/symlink paths (`exit 2`), and roll back atomic same-dir temp renames on failure.

## 2026-11-26: Docs-only changes may land without a release

Docs-only changes with no policy, procedure, trigger, or runtime behavior change may squash-merge to `master` without a tag or GitHub Release after passing lint, validators, and the test suite.

## 2026-11-26: The ADR store carries a checked index

`design-docs/protocol-decisions.md` maintains a marked `ADR-INDEX` mirroring every `## YYYY-MM-DD:` heading, verified against drift and duplicates by `tests/test-docs-links.sh`.

## 2026-11-26: Grilling uses a frontier, numbered questions, and a facts-decisions split

`ai-policy-thinking-modes.md` `## Grilling` asks settled-prerequisite frontier rounds with numbered questions and recommended answers, keeping facts with the agent and decisions with the user.

## 2026-11-26: The Non-Negotiables index has no fixed count

`ai-policy-common.md` `## Non-Negotiables` stays a short pointer index (`<= 3,000` bytes) referencing owning rules without restating their mechanics (`tests/test-policy-shape.sh`).

## 2026-12-07: Restore ai inspects backup age and restores missing files by default

`PROCEDURE RESTORE-AI` (`restore ai`, `restore ai state`) validates archive entries against path traversal, warns on stale backups (`> 24h` or older than workspace files), and restores only missing files by default after confirmation.

## 2026-12-08: PR triage uses a shared trigger policy and read-only provider CLIs

`ai-policy-triage.md` (`Mode: trigger`, `triage standards`) and `PROCEDURE TRIAGE-PRS` rank up to `30` open PRs read-only (`gh`, `glab`, `az`) by verified security, blockers, priority, and value/size, flagging `30`-day stale PRs to `ai/artifacts/`.

## 2026-12-08: Issue triage combines local and upstream open tickets read-only

`PROCEDURE TRIAGE-ISSUES` (`triage issues`, `triage open issues`) reuses `ai-policy-triage.md` to rank local `ai/issues/open/` and upstream issues (`90`-day staleness, `30`-item cap, `in-progress/` dependency context), degrading unavailable remotes to `## Not Checked`.

## 2026-12-08: Peer review checks pipeline impact, caller blast radius, testing, and explicit waivers

`ai-policy-code-review.md` and `run-peer-review.md` check untouched caller blast radius, CI/CD pipeline impact, the `Testing` dimension, read-only PR metadata/threads, and explicit `## Accepted Risks / Waivers` (`None.` when empty).

## 2026-12-08: Thinking modes guard interactive Q&A, re-ask contradictions, and structure brainstorming

`ai-policy-thinking-modes.md` and `ai-policy-common.md` stop and ask to switch modes whenever autonomous execution blocks interactive Q&A, re-ask conflicting user answers side by side, and structure brainstorming through framing, options, assumption check, clustering, and shortlist.

## 2026-12-08: Issue management adds duplicate checks, one-way Blocked by gating, and tracker CLI parity

`ai-policy-issue-management.md`, `manage-issues.md`, and `issue-template.md` require duplicate/trunk checks before filing or planning, one-way `Blocked by` gating (no `Blocks`), human-only `Reporter`, and outbound-scrubbed `gh`/`glab`/`az` sync on `URL:` tickets.

## 2026-12-08: Codebase examination uses fixed-shape per-repo maps, codebase refresh triggers, and CI entrypoints

`examine-codebase.md` adds `codebase refresh` / `refresh codebase map`, keeping one `<= 15,000`-byte `codebase-skeleton-map-<repo>.md` per repo with `Last examined`, CI/build entrypoints, and recent-change staleness while stopping read-only after Phase 1.

## 2026-12-08: Nested multi-repo codebase maps live under ai/knowledge/codebase-maps/ with knowledge exemptions

Multi-repo workspaces store nested repo maps at `ai/knowledge/codebase-maps/<relative-repo-path>.md`, exempt from the `50`-file threshold, `6`-segment cap, and `< 3,000`-byte merge rule.

## 2026-12-08: Coordination boards, ticket shadows, repair manifests, freeform directories, and announcements carry explicit shapes

Normative templates govern `## Coordination Board Template` (`ai-policy-handoff.md`), `### Ticket Shadow Shape` (`ai-policy-knowledge.md`) and `## Knowledge Repair Manifest Template` (`ai-policy-knowledge-repair.md`), `ai/{notes,pending}/` freeform exemptions (`ai-policy-common.md`), and `### Announcement template` (`release-practices.md`).

## 2026-12-08: Knowledge repair pre-scans and skips compliant files, retires dry run, and state repair batch-archives old progress

`repair-knowledge-files.md` pre-scans metadata (`STEP-PRESCAN-KNOWLEDGE-CORPUS`), skips compliant files in place in `failing` mode (below 50 files, no `deep`, and no unfinished full pass; `dry run` retired), and state repair/checkpoints batch-archive `> 14`-day `progress.md` entries without per-item stubs or diffs.

## 2026-12-08: Refactoring and upgrading ships as a standalone trigger policy enforcing baseline-first sequential execution

`ai-policy-refactoring-and-upgrading.md` (`Mode: trigger`: `refactor`, `refactoring`, `upgrade`, `upgrading`) enforces goal selection, test baseline, upgrades before structural refactoring, characterization tests on legacy coupling, and conditional codebase-map reads.

## 2026-12-09: Slide deck readability is enforced by a rendered-size gate

`ai-policy-presentation.md` and `support-files/audit-slides.sh` enforce uniform `2.4rem` (`38.4` px) body type, canvas-pixel image sizing, `>= 36.48` px diagram labels, viewport containment, non-overlapping labels, and straight/orthogonal connectors using offline vendored Reveal/Marked browser fixtures.

## 2026-12-10: All slide diagrams are source-backed and the legacy gate exemption is removed

All `29` slide diagrams compile from D2 sources (`status=source` in `manifest.tsv`), removing the `legacy` exemption from `audit-slides.sh`, `build-slide-diagrams.sh`, `ai-policy-presentation.md`, and `tests/test-docs-audit.sh`, with spoken points kept visible on slides (no speaker notes).

## 2026-12-10: Active protocol decisions stay under 50 KB with an archive and narrow meta ADR trigger

Active decisions remain in `design-docs/protocol-decisions.md` (`<= 50 KB` soft target, synced with `ADR-INDEX`), while retired, superseded, and receipt entries move to `design-docs/protocol-decisions-archive.md`. `ai-policy-meta.md` requires an ADR entry only for changes that add, modify, or remove a protocol rule, contract, procedure behavior, or validator/script interface, keeping entries terse without file inventories or count tables.

Context: loading `230 KB` in Protocol Developer Mode exceeded the `140 KB` project boot baseline due to inline superseded chains, migration receipts, and release inventories.

Consequences: Protocol Developer Mode stays lean while preserving full searchable history in `design-docs/`; `tests/test-docs-links.sh` verifies archive presence and unique headings alongside active `ADR-INDEX` sync.

## 2026-12-10: Checkpoint artifacts use an LLM-free acceptance spec and git-range checker

Mechanical verification of `PROCEDURE WRITE-CHECKPOINT` uses a declarative contract in `design-docs/specs/write-checkpoint-artifacts.md` (`CK-01` through `CK-07`) enforced by a standalone, LLM-free checker (`tests/test-write-checkpoint-artifacts.sh`) across fixture trees, git ranges, and working-tree checks, governed by a dev-only rule in `ai-customization.md` with a 2027-01-10 review.

Context: validators checked static headers and diary titles only, leaving retention, chronological order, 14-day archiving, backlog completion markers, length limits, diary append-only rules, and commit-hash prohibitions unchecked without adding end-user token overhead.

Consequences: artifact regressions and real checkpoint drift are caught deterministically at zero token cost without modifying `support-files/validate-protocol.sh` or end-user policies; transcript-only behavior and further pilots remain deferred pending the 2027-01-10 catch-and-waiver review.

## 2026-12-11: Documentation is checked for links only, not for wording or counts

Decision: `tests/test-docs-links.sh` checks local markdown links in `README.md` and `docs/` and the `ADR-INDEX` sync; `tests/test-docs-audit.sh` keeps only the slide tooling fixtures; a docs-only change (prose under `README.md` and `docs/`, excluding `docs/ai-customization.md`, `docs/user-settings.md`, and `docs/examples/`) runs `markdownlint-cli2` and the link check instead of the full suite, plus the slide fixture when slides change.

Context: pins on retired-doc lists, release banners, word bans, live protocol counts, and README size made every doc or trigger change break unrelated tests and slowed documentation work without protecting any end-user behavior.

Consequences: `tests/test-readme-shape.sh` is removed; docs and slide prose carry no volatile counts; the customization and user-settings templates, presets, and the sync and repair fixtures that consume them stay fully tested.

## 2026-12-12: Review and fix-and-verify loops stop after 3 rounds, and the reference search replaces the CI provider list

Decision: `ai-policy-code-review.md` `## Loop Cap` stops every review loop and every fix-then-verify loop after 3 rounds, writes a stuck report (open findings, the pattern behind them, revisit the issue or the approach, one alternative), and waits for the user; unattended runs also write it to the coordination board and never merge while waiting. Plans carry `Max review rounds: 3` and reports carry `Round: N of 3`, and only the user raises the max. Round 1 is complete; rounds 2 and 3 check only earlier findings and changed text. The caller and CI search runs only when a name or path changes, with the built-in search, excluding git-ignored files and dependency folders; the CI provider list is removed. A PR or MR review runs once per request. Plans state decisions, files, and acceptance criteria, not final wording. Policy tests check sections and tokens, not sentences.

Context: shipped procedures re-reviewed until approval with no cap, and a token investigation found review loops, the v7.16.0 repo-wide search, and sentence-level test pins to be the main cost drivers.

Consequences: a stuck loop costs at most 3 rounds and tells the user why; the limit is visible in each plan and report after compaction; the user can still raise it; a text rule cannot force a weak model to stop.

## 2026-12-12: Load context does not read the diary, and diary sections stay short

Decision: `PROCEDURE LOAD-CONTEXT` reads the three state files and the coordination file and lists the daily checkpoints by filename only; the diary is read on demand, when the state files do not answer the question. `PROCEDURE WRITE-CHECKPOINT` writes short diary bullets of at most 300 characters and never copies the `Current position` block, the `Next steps` list, or the transaction log into the diary; archived progress entries go under `## Archived progress entries (>14 days)` and condensed originals under `## Condensed originals`, each appended as its own section. The checkpoint checker gains `CK-08` (an appended line over 300 characters outside those two sections and waiver lines) and `CK-09` (an appended report heading). `AGENTS.md` and the canonical diary header do not change, and existing diaries stay as they are. The diary never holds a fenced code block, a table, or a command; the checkers keep skipping `#` lines inside a fence for the older diaries that still have them.

Context: the diary is read in full at every boot, and it grew to 125 KB in a day, mostly from copied report blocks (the next-steps lists alone were 37%). A last-section read would need an `AGENTS.md` exception and a project sync, so boot stops reading the diary instead.

Consequences: boot cost no longer depends on the diary size; history questions need an on-demand diary read; a long diary bullet or a copied report block fails the checker; a project that has not pulled the new procedures keeps its old behavior.

## 2026-12-13: Questions to the user are written in plain words with an example

Decision: `ai-policy-common.md` gains `### Questions to the User` under `## Communication Standards`. A question where the user decides something with consequences (a design choice, a behavior, a scope, a trade-off, or a review finding) uses plain words, one real example, the effect of each answer, the default the AI proposes, one decision, and one recommended answer. A routine confirmation stays one line. A default never settles a decision and never replaces an approval. `## Grilling` points to the common rule and keeps its numbering, short title, and recommended-answer line.

Context: a review finding about `##` lines inside a code fence reached the user as a bare question with no example or effect, and led to extra engineering. The question came up during a review, and the thinking-modes policy loads only on a trigger, so the rule belongs in the policy that is always loaded.

Consequences: every decision question is longer and carries an example; boot reads about a dozen more bullets; no test changes, because the policy test checks only that `## Grilling` exists; the full form is bounded to decisions with consequences.

## 2026-12-13: Knowledge repair runs five files per run with its own policy

Decision: `repair knowledge files` repairs at most five files per store per run in every mode. Below 50 countable files, with no `deep` and no unfinished full pass, it takes the files the pre-scan flags (`failing` mode). At 50 or more files, or with `deep`, or until an unfinished full pass ends, it reads every file in full, flagged files first and then in filename order (`full` mode). A named target is `named` mode. Manifests under `ai/artifacts/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/` are the only memory between runs: `Mode`, `Status` (`in progress`, `complete`, `restored`), `Remaining`, and a `## Files` section with one outcome per file. A pass ends when `Remaining` is `none`. A later run skips a file whose most recent outcome is `aborted unchanged` or `cannot be split`, and a run that finds an `in progress` manifest restores its files from the backups first. The store keeps no size ceiling. The repair rules (batch rules, pass memory, pre-scan, conservation contract, manifest template) move from `ai-policy-knowledge.md` to `ai-policy-knowledge-repair.md` (`Mode: procedure`, `Load in: repair-knowledge-files`). The pre-scan adds a heading-shape check.

Context: a 58-file store of 15 KB to 30 KB files made one repair read, rewrite, and review every file, and the knowledge policy loaded the repair rules at every boot.

Consequences: a run does a fixed amount of work and a large store needs several runs. `deep` no longer audits the whole store in one pass, and duplicates across batches are found only when both files share a batch. Manifests are local and git-ignored, so a fresh clone starts a new pass. The boot-loaded knowledge policy drops from 17,569 to about 11,900 bytes. The 2026-12-08 pre-scan decision holds in `failing` mode only.

## 2026-12-14: Grilling and planning read the live files first, and map freshness has two outcomes

Decision: Grilling runs an evidence read before round 1: it reads in full the files the topic names and the live files a reference search finds for the same names, paths, keys, and triggers, and each question cites its fact. For a new stateful mechanism, grilling asks the interrupted, second-run, shrinking, and legacy or empty cases. Every plan gets a closing impact read on the draft before plan review, and the whole plan is re-read after each later edit. The codebase map is an index only. Its freshness has two advisory outcomes, fresh or changed, decided by `Last examined`, later commits in mapped paths, and the top-level and build paths. A changed map is reported to the user with an offer to rebuild it, and it is never rewritten by the check. `codebase refresh` and `examine this codebase` rebuild the map with a fresh examination that overwrites the map file, and there is no incremental refresh. A missing map is built only for an `M`, `L`, or `XL` ticket that changes code, infrastructure, or protocol files, after one question. `ai-policy-codebase-examination.md` owns the mechanics (`## Evidence Read`, `## Freshness Check`), `ai-policy-thinking-modes.md` owns the grilling behaviors, and `ai-policy-issue-management.md` owns the plan-time use (`### Evidence Reads`). Tests check headings, order, and tokens inside their section, not the words of a rule. This amends the 2026-12-08 decision on recent-change staleness.

Context: plans kept hitting conflicts and missed facts after grilling, so one plan review had 2 Critical and 21 Major findings, and a mechanism rule had edge cases found only in review rounds. A full examination before every grilling was rejected: it has no topic filter, a summary loses the exact lines, it goes stale in a long session, and it does not fit a large codebase.

Consequences: grilling and planning start with more file reads and, as expected, need fewer review rounds, which is not measured yet. A stale map can hide a change, which weakens the index and never supplies a wrong fact, and the AI helps the user decide on a rebuild instead of the rules covering every edge case. The user rebuilds a changed map with `codebase refresh`, and the check never edits a knowledge file. Map reads for filing and triage are unchanged. No boot-loaded file changes.

## 2026-12-14: Rules are added only for cases that have happened

Decision: `ai-policy-common.md` gains three bullets after the YAGNI bullet in `## Universal Engineering Standards`: add no rule, step, or check to a process or protocol for a remote edge case, meaning a case that no failure, ticket, or user request has shown; state in one line what the process does not cover and let the user decide; and keep code, tests, and every security, data-loss, or compliance case outside the rule. `ai-policy-meta.md` `### Enforcement` gains one bullet that tells protocol authors to remove a rule that guards a remote edge case. This amends no existing rule: the state questions in grilling stay as questions, and the reviewer wording about unhandled edge cases is left to the review-gate ticket.

Context: while the evidence-read change was built, its map refresh rules went through about 25 review reports, and each safety rule added to them gave the next review a new edge case to find. The user ended the loop by choosing the smallest design and asked that the protocol and its end-users carry no unnecessary rules, over-engineering, ceremony, or edge-case handling. The common policy had only the one-line YAGNI rule for functionality. The rule lives in the common policy because it applies to every end-user, and AI state stays under `ai/`, never in an external memory tool.

Consequences: the AI states a limit and asks the user instead of writing a rule for a case nobody has met. A reviewer can still flag an unhandled edge case in code until the review-gate ticket ships. The boot-loaded common policy grows by three short bullets and the meta policy by one. The rule is text for the AI, so no script proves it is followed.

## 2026-12-14: The review gate blocks on Critical and Major findings, and plan review is proportional

Decision: `ai-policy-code-review.md` blocks approval only on Critical findings (a security vulnerability or a data loss risk) and Major findings (a contradiction, a rule nothing can verify, a missed required update, a test that would break, or a defect that makes the change fail its purpose) that sit in the changed lines or the ticket scope. A security or compliance finding blocks anywhere in a file the review reads, until it is fixed or waived. A Minor finding, a Suggestion, and a finding outside both scopes is a note the author may fix, and no ticket is filed for it. Every caller of the gate inherits this. Plan review runs for a protocol change, an `L` or `XL` ticket, and an architectural change (a boundary between components, a public interface, a data model, or infrastructure). Any other plan is not reviewed and waits for the user's approval, which `PROCEDURE IMPLEMENT-PLAN` accepts in place of an `APPROVED` review. The closing impact read still runs for every plan. An acceptance criterion on protocol text is proved by a structural check or the implementation review, and an executable check stays required for a script, a validator, or a test. This amends the 2026-11-25 entries on the uniform blocking gate and the plan-quality rules, and the 2026-10-28 entry on automatic plan review.

Context: most blocking findings in recent reviews were Major, not Minor, and many were what-if cases that no failure had shown, so small changes ran through several rounds. Making Minor non-blocking alone saves little. The narrow Major list does the work, and it fits the 2026-12-14 rule against remote edge cases.

Consequences: fewer rounds are expected, which is not measured yet and is a follow-up. A reviewer can call a real defect Minor to avoid a block, and the Major case for defects limits that. A plan with no plan review relies on the user's approval and the closing impact read. The docs-only path and the baseline commit stay with their own tickets.

## 2026-12-14: A docs-only change has no plan and no review, and its definition lives in the customization file

Decision: A change that touches only the files listed under `## Docs-Only Changes` in `ai-customization.md` is a docs-only change. It runs with the ticket as its spec, with no plan, no plan review, and no implementation peer review, and it keeps the ticket, a feature branch, the listed checks, the baseline commit, and the checkpoint. The AI classifies the change from the files the ticket names, states the result in one line, and writes a plan when the work needs another file or when the user asks for one. The user's implementation request approves the baseline commit, the branch, the commits, the squash merge, and the push (the push and the pull request in `pr` mode), and no other action. The definition lives only in that customization section, so the shipped issue policy and `PROCEDURE IMPLEMENT-PLAN` carry no repository-specific path or check, and a project with no such section has no light path. The meta policy and the release practices point to the section. The whole-sentence approval pin in the issue-policy test is replaced by a section-token check. This amends the 2026-12-11 entry (the definition moves), the 2026-11-25 plan-quality entry, the 2026-11-24 entry on the implementation request, and the 2026-12-14 entry on plan review.

Context: a typo fix in a doc ran through the same plan, review loops, and baseline as production code, and the docs-only meaning sat as the same sentence in two files. The shipped policy cannot name this repository's checks, because end-user projects have neither them nor the meta policy.

Consequences: a docs-only change gets no review, so a wrong fact in a doc is caught only by the user and by the lint and link checks, and "plan it" restores the normal path. A ticket that names no file, a plan that already exists, or a missing section makes the change a normal change. Slide previews render only the changed slides. The common policy changes by one phrase in its approval line, and the baseline commit stays with its own ticket.

## 2026-12-14: The baseline chore commit is dropped, and dirty ai/ paths ride onto the feature branch

Decision: Implementation no longer commits a baseline chore commit to the trunk, and no policy or procedure names a baseline file list. A dirty path under `ai/` (plans, tickets, state, diary, knowledge, and policy files) stays dirty on the trunk and rides onto the feature branch when it opens, and the branch commit includes every `ai/` path that git reports. The AI stops and asks the user about a dirty path outside `ai/` before it opens the branch. The terminal gate stays (one commit ahead and a clean tree) and holds because the branch commit carries every `ai/` path. A post-merge change under `ai/` stays uncommitted for the next branch, and the rules against a post-merge commit and against a plan-only commit to the trunk stay. The branch-first rule of the common policy now covers files outside `ai/`, so planning under `ai/plans/` no longer conflicts with it. The exemption covers every path under `ai/`, including policy and procedure files, which ride onto the branch like any record. The text names no project setup. This amends the 2026-09-22 entry (the baseline exception goes), the 2026-10-31 entries on the bound close sequence (no baseline field) and on planning, the 2026-11-25 plan-quality entry, and the 2026-12-14 docs-only entry (no baseline commit).

Context: the baseline commit landed the plan and the ticket on the trunk before the branch opened, carried the post-merge state and diary edits because no commit may follow a merge, and needed an exact path list that broke across midnight diary boundaries. It matters only where `ai/` is tracked, as in this repository. An end-user project keeps `ai/` git-ignored or in its own repository, so nothing under `ai/` is dirty there and the rule changes nothing.

Consequences: another ticket's waiting plan or ticket file lands in the next commit and squash merge, an accepted trade-off, and the squash commit shows what rode along. Not covered, for the user to decide: deleting a branch before its merge loses the `ai/` records it carries, and a trunk pull can conflict with dirty `ai/` files. The older entries that name the baseline commit stay as history, and this entry is the record.

## 2026-12-14: Tests check structure and behavior, never prose or live counts, and the policy floor is removed

Decision: this repository's dev tests check structure and behavior only: headings, section order, tokens inside a named section, trigger and mode declarations, step names, file existence, and real script behavior against fixtures. No test asserts a whole policy sentence, a prose word that no contract names, or a live count such as the number of procedures, triggers, or policies. Nine wording-only policy tests are deleted, the sixteen mixed tests lose those pins, and `tests/test-protocol-index.sh` runs the helper twice: once on the real repository, which must report no errors and no conflicts, and once on a fixture with a duplicate trigger. `support-files/validate-protocol.sh` loses its policy-count floor and keeps the guard-marker check on every policy.

Context: a reworded policy sentence broke tests that protected no behavior, the suite spent a large share of its time in one helper fixture, and a count pin failed whenever a procedure or policy was added or retired. The validators, the shape tests, and the implementation review already check policy structure. This applies to this repository only; tests in an end-user project are not governed here.

Consequences: a policy rewrite no longer breaks a test unless it changes a heading, a trigger, a mode, or a step name. Nothing fails on a policy count, so an accidentally deleted policy is caught only when something still names it. A new sentence pin can return in a later change, and no permanent test guards against it; the implementation review is the check. The 2026-12-14 entry on rules for cases that have happened stays as it is, and this entry applies it.

## 2026-12-14: The PowerShell 7 checkpoint checker is retired because development tooling runs on Linux only

Decision: the checkpoint artifact checker has one implementation, the Bash script. The PowerShell 7 copy is deleted, `tests/verify-powershell-scripts.ps1` no longer runs or parses it, and the acceptance spec names only the Bash script (two spec lines are removed and no `CK` rule changes). The validation doc lists the `CK-NN` rules without a range, so it cannot go stale again. The Windows VM and PowerShell stay for the end-user scripts and their tests only. This supersedes the archived entry of 2026-12-10 on the PowerShell checker.

Context: no end user runs the checker, so it was development tooling that needed a second copy of every rule change and a Windows run to prove it. The 2026-12-13 direction is that development work runs on Linux only.

Consequences: a rule change is made once, in the Bash checker, and nothing proves the checker under Windows. The 2027-01-10 review of the checker stays. Released announcements keep their old wording as history.

## 2026-12-14: End-user helper scripts need a Bash and a PowerShell 7 version, and maintainer tools stay Linux only

Decision: a script that syncs, backs up, or probes a user's projects or directories is an end-user helper. It has a Bash script that runs on Bash 3.2 and uses only the command options that both the GNU and the macOS tools document, with a guarded fallback or a clear error for a tool that only GNU ships, and a PowerShell 7 script with the same base name. A script that develops, validates, or publishes the protocol (the validators, the index tool, and the slide tools) is a maintainer tool and stays Linux only. A script the docs call a developer or maintainer tool is a maintainer tool. The meta policy owns the rule in `## Helper Script Authoring`; the common policy does not change. `support-files/README.md` lists every Bash script under "End-user helpers" or "Maintainer tools", and one structural test fails on an unlisted script or an end-user Bash script with no PowerShell sibling.

Context: the three end-user helpers already had both versions, a full read found no GNU-only option, and a one-time run under Bash 3.2 passed, but nothing stopped a future helper from shipping without a sibling or with a GNU-only flag. A test that searches for GNU flags was rejected because it can pass while macOS still fails, and a permanent container test was rejected because no failure has shown a need.

Consequences: macOS is not tested on real hardware or with macOS tools, and the README says so. A maintainer tool that a user runs on macOS is not covered; the index tool needs Bash 4. A new helper fails the suite until it is listed and has its sibling. This extends the 2026-11-19 entries on the backup scripts and the index helper.

## 2026-12-14: The HTML slide deck is rebuilt only when the user asks, and no test compares it with a fresh build

Decision: the AI edits the Markdown deck and the diagram sources and never rebuilds the HTML deck by itself. It rebuilds when the user asks to build, render, audit, or review the deck, because the render and the audit gate read the built HTML and not the Markdown. `ai-policy-presentation.md` states this in `## Source of Truth` and `## Review`, and the review names its gate (`support-files/audit-slides.sh`). `tests/test-docs-audit.sh` no longer fails when the committed HTML differs from a fresh build; its manifest, static SVG, judge, collector, and builder fixtures stay. This extends the 2026-11-26 and 2026-12-09 slide entries.

Context: a rebuild after every deck or diagram edit, and a test that failed without one, forced the build on every issue closure that touched a slide. The user wants the build to run on request.

Consequences: a committed HTML deck can lag the Markdown until the user asks for a rebuild, and nothing in the suite reports it. A review, render, or audit request always includes a fresh build, so the gate never inspects an old deck by accident. The policy is text for the AI, so no script proves it is followed.

## 2026-12-15: Load context reports the workflow release

Decision: `STEP-WORKFLOW-VERSION-CHECK` reads the local release with `git describe --tags --long --always --abbrev=7` and prints it in `ITEM WORKFLOW-VERSION` where the outcome lines printed the local short hash, for example `up to date (v7.29.0-4-g80b0257)`. The remote side stays a short hash. `describe` joins the read-only operations the step permits, and its output is the one captured value the step may print. An untagged clone prints the short hash only and is not skipped; a failed read takes the skip path with `revision unreadable`. This extends the 2026-11-07 entry.

Context: a short hash does not tell a user, or the person helping that user, which release the clone runs, so a report such as high token use could not be matched to the fixes that a release carries. The ticket's proposal said to skip without a tag while its acceptance criteria said to print the hash, and the acceptance criteria won.

Consequences: no new network call is added, and the line is longer. A fork with its own tags prints its own tag. The remote release is not shown, because reading it would need a fetch. The step is text for the AI, so no script proves the printed value.

## 2026-12-15: Full file reads cover protocol files and work files under 15 KB

Decision: the three `AGENTS.md` bullets Full File Reads, No Sliced Evidence, and Auditable Reads are rewritten in place. The AI reads in full at any size the protocol files (`AGENTS.md`, policies, procedures, skills), the customization file, user settings, the three state files, the coordination file, handoffs, knowledge files in the project, user, and team stores, review reports, notes, and any file a procedure step names for a full read. It reads any other file in full when the file is under 15,000 bytes, except log-like bulk data. For a file of 15,000 bytes or more, and for log-like bulk data, it reads the parts the task needs, by any method, until every needed fact is found, states the line ranges read, and concludes nothing from text it did not read. The size comes from the harness's file-info tool or the active shell's own size command, and the rule names no command. The ban on cutting command output that must be checked in full stays. The review, codebase-examination, and handoff policies, the examination guide, the workflow guide, and the slide Markdown drop their "in full" wording for work files. This amends the 2026-08-25 entry "Full file reads are an unconditional mandate". The common policy pointer lines, the boot step that measures state-file sizes, and the tests do not change.

Context: a user's reviewers read source files of 70 to 90 KB and a 115 KB product document in full, and a reviewer that reads ten such files spends over 100k tokens before it writes anything. The protocol and store files must stay whole, because the AI cannot follow a rule it has not read.

Consequences: a partial read can miss a fact outside the parts read, and the stated line ranges and the no-conclusion rule limit that; nothing proves the rule is followed. A project reaches the change only through the sync of `AGENTS.md`, so the announcement says to run it. The committed HTML slide deck keeps the old "full files" phrase until the user asks for a rebuild, which the 2026-12-14 on-request rebuild entry accepts.

## 2026-12-16: The handoff policy is a trigger plug-in that owns a fixed-shape coordination board

Decision: only an AI session that works on a handoff reads or writes the coordination board. A sub-agent the main session starts is part of that session, a reviewer never uses the board, and a solo or parallel session with no handoff has no board line. `ai-policy-handoff.md` becomes `Mode: trigger` with the triggers `handoff standards` and `claim and execute the handoff`, and the receiver no longer types `load ai-policy-handoff.md`. `PROCEDURE CREATE-HANDOFF` and `PROCEDURE BOOTSTRAP-PROJECT` still load it explicitly. The common and meta policies lose all board and handoff text except the sentence in `## Feature Development and Branch-Gating` that lets a valid handoff carry its own trunk-merge authorization. The board is a verbatim header block (what to write, what never to write, who writes, how to restore) followed by one `## Active Handoffs` list of live claims: `- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - CLAIMED: <handoff path>`, rewritten by the receiver to `DONE: <output paths>`, and deleted by the orchestrator at checkpoint. A handoff session checks the exact header before it writes, stops and tells the user on a mismatch, and restores the board only when the user asks, keeping each live claim. The review loop stuck report goes to chat, and also to the repair report in a repair procedure, never to the board. This amends the 2026-12-08 entry on board shapes, the 2026-11-13 entry on handoffs, and the 2026-12-12 entry "Review and fix-and-verify loops stop after 3 rounds" (the board destination goes).

Context: the rules in the common and meta policies read as general, so a solo session wrote a completion line to the board during one release, and the live board held a dozen such lines. The board is a handoff channel, and the handoff policy is the one place that owns it.

Consequences: a solo session loads no board rule and writes nothing there. The header check is policy text only, so a weak model can skip it, and no validator or sync step checks it. A project keeps its old board until the user asks for a replacement, and a handoff session that finds one stops and says so. An old `DONE` line whose handoff still waits for a checkpoint is not a live claim and is not restored. `AGENTS.md` and the four state-file headers do not change, so users only pull.

## 2026-12-22: Planning requests route through the issue contract, external keys work directly, and recovery lists unloaded trigger policies

Decision: `ai-policy-common.md` `## Issue Invariant` dispatches every planning request through `PROCEDURE MANAGE-ISSUES`, requires loading the issue contract before writing any plan under `ai/plans/`, names `Plan Template` and `Close Sequence`, and runs plan review after drafting, without naming any `ai-policy-*.md` file. `ai/procedures/manage-issues.md` adds `plan the ticket`, `plan this work`, `create a plan`, and `plan ticket #N` to `## Triggers`. External ticket keys such as `PROJECT-123` are recorded directly in the plan header without creating a local stub ticket, resolving `Blocked by`, `Size`, and `Severity` via the configured host CLI or asking the user when unavailable, and falling back to scrubbed text plus the ticket URL for manual posting when no authenticated CLI exists. Every plan delivery reply names the governing procedure, policy, and review status. `ai/procedures/post-compaction-recovery.md` lists each unloaded `Mode: trigger` policy with its trigger phrases in step 6 and `STEP-RELOAD-REPORT` without auto-loading it. `AGENTS.md` and `support-files/validate-protocol.sh` stay unchanged.

Context: After context compaction, a planning request without the literal `plan the issue` trigger for an external Jira ticket wrote a free-form plan under `ai/plans/` because `ai-policy-issue-management.md` is trigger-loaded, `ai-policy-common.md` lacked a pointer to the plan contract, and post-compaction recovery did not list unloaded trigger policies.

Consequences: Downstream projects receive the fix by pulling alone because `AGENTS.md` did not change. End users still run no shell scripts or validators. Planning requests without a literal trigger rely on the always-loaded `ai-policy-common.md` pointer and the broader trigger set.

## 2026-12-22: Repair procedures write manifests, candidates, and backups only under User AI Backups Directory

Decision: `PROCEDURE REPAIR-KNOWLEDGE-FILES` and `PROCEDURE REPAIR-USER-SETTINGS` store every manifest, backup copy, and temporary candidate under **User AI Backups Directory** (`<project-prefix>/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/` for project knowledge, `user-store/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/` for user knowledge, and `user-store/settings-repair-<YYYY-MM-DD>_<HH-MM-SS>/` for user settings). Nothing from repair runs is written under project `ai/artifacts/`. `knowledge-repair-backups/` and `settings-repair-backups/` are retired as write targets and removed as exceptions from `ai-policy-knowledge-repair.md`, `ai-policy-user-settings.md`, and `bootstrap-project.md`. `AGENTS.md` **Backup Directory Exclusion** is extended in place (no extra lines) to allow repair and backup procedures to access their own folders inside **User AI Backups Directory**. `PROCEDURE MIGRATE-DESIGN-DOCS` keeps its move-only behavior and states the same root if it ever writes backups. Old manifests stay untouched with no legacy-read logic; `sync-agents-md.sh` and `sync-agents-md.ps1` only print a notice when old repair backup directories exist and never modify them.

Context: Repair runs previously split output between project `ai/artifacts/` and two sibling directories under `<User AI Directory>`, cluttering project directories and duplicating backup roots.

Consequences: Project `ai/artifacts/` stays free of repair clutter and one backups root governs all backups. Repair manifests no longer travel with the project, so a fresh clone starts a fresh `full` pass. Existing projects run `sync-agents-md` to get the updated `AGENTS.md` exception line.
