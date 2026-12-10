# Protocol Design Decisions

Curated record of the protocol's design decisions, oldest first. Session bookkeeping, commit and branch details, and review counts have been removed. Each entry states the decision.

<!-- ADR-INDEX:START -->
- 2026-05-21: Knowledge loading is a dedicated load-context step
- 2026-05-21: Git-ignore reminders at the point of use
- 2026-05-21: Checkpoint always updates project knowledge
- 2026-05-21: Backup is a native command, not a script
- 2026-05-21: The validation script is portable
- 2026-05-21: User-facing docs avoid internal protocol labels
- 2026-05-21: Triggered procedures live with their peers
- 2026-05-21: Scripts write BOM-free files on PowerShell
- 2026-05-21: Peer review is a dedicated policy with a report location
- 2026-05-21: The README title is "Simple AI Workflow"
- 2026-05-21: Settings live only in the global user directory
- 2026-05-21: code-review is a triggered mode, not an expertise
- 2026-06-18: No AI metadata comment headers in files
- 2026-06-18: The validator checks the current protocol surface
- 2026-06-18: READ-ONLY guards on every policy file
- 2026-06-18: Full form for "load context" at session start
- 2026-06-18: Settings are full-loaded; knowledge is just-in-time indexed
- 2026-06-19: No markdown hyperlinks in policy files
- 2026-06-19: Protocol Developer Mode loads the decision store first
- 2026-06-19: Configuration anchors are the single source of path truth
- 2026-06-22: Descriptive file naming for AI-generated artifacts
- 2026-06-22: Codebase examination is a triggered procedure
- 2026-06-22: The shared directory is tracked in git
- 2026-06-29: State files are read fresh, with observable proof
- 2026-06-30: Operational files are full-loaded at boot
- 2026-06-30: State files have a single writer, and checkpoints write memory to disk
- 2026-06-30: Single-writer ownership is by session, not by role label
- 2026-07-04: The customization file lives at the project root
- 2026-07-04: Humanized Output rules in the common policy
- 2026-07-04: Domain policies for accounting and academic research
- 2026-07-04: Flexible expertise-name resolution
- 2026-07-04: The compliance directory is not scanned separately
- 2026-07-04: The structural audit checks the customization gitignore entry
- 2026-07-04: Sync scripts auto-migrate the customization file
- 2026-07-04: No boilerplate duplication across domain policies
- 2026-07-04: Load context reports missing items; bootstrap creates them
- 2026-07-04: Archive and backup exclusions
- 2026-07-25: Career coaching is one consolidated policy
- 2026-07-25: The academic-researcher policy is international and domain-neutral
- 2026-07-28: "PR review" triggers the peer-review procedure
- 2026-07-28: Reviews do not narrow to the diff
- 2026-07-28: No invented facts
- 2026-07-28: READ-ONLY markers enforced on every policy file
- 2026-07-28: Post-compaction recovery cannot be silently skipped
- 2026-07-28: Identify the recovery procedure by title, not by letter
- 2026-07-28: The recovery procedure announces itself with a sentinel
- 2026-07-28: The reload trigger lives outside the repository
- 2026-07-31: The recovery procedure is renamed Post-Compaction Recovery
- 2026-07-31: Post-compaction recovery is a purely additive reload
- 2026-07-31: Compaction signals are syntactic
- 2026-07-31: A PreCompact hook re-arms the procedure
- 2026-07-31: The load report covers all customization sections
- 2026-07-31: Configuration anchors are bold everywhere
- 2026-08-05: Policy files do not use procedure letters or step numbers
- 2026-08-08: State files live in `ai/state/`
- 2026-08-09: Writing style is a distilled guide in global knowledge
- 2026-08-09: Custom-policy discovery in the policies directory is intentional
- 2026-08-22: Protocol Developer Mode loads only active-expertise policies
- 2026-08-24: Full reads and no truncated evidence
- 2026-08-24: External system mutations need explicit approval
- 2026-08-24: The state-file model is per file, not global append-only
- 2026-08-25: Pre-Work Gate before any work item
- 2026-08-25: Acceptance criteria are the work-item contract
- 2026-08-25: Full file reads are an unconditional mandate
- 2026-08-25: Non-Negotiables index in the common policy
- 2026-08-25: Quality findings are phrased by intent, not metrics
- 2026-08-25: Agree on shared understanding before building
- 2026-08-25: The ubiquitous-language file idea is dropped
- 2026-08-25: Root-only protocol files
- 2026-08-25: Markdown lint tooling
- 2026-08-31: Ubiquitous language and ontology are dropped
- 2026-08-31: Evidence-based investigation is default behavior
- 2026-08-31: `AGENTS.md` is a router, not a catalog
- 2026-08-31: Evidence-proposal items evaluated
- 2026-08-31: The design-document chain has a review gate
- 2026-08-31: The protocol's own design docs are deferred
- 2026-09-09: The checkpoint procedure writes the daily checkpoint file
- 2026-09-09: `ai/issues/` is a formal project directory
- 2026-09-10: Issue filenames carry only status and slug
- 2026-09-10: Recorded commit-hash lag is expected
- 2026-09-10: Stale transient status notes are removed from this store
- 2026-09-17: Issue status is the directory location
- 2026-09-19: State-File Model v2
- 2026-09-19: The Investigation Contract has a self-consistency check
- 2026-09-19: Backlog triage decisions
- 2026-09-19: Ticket background lives in Project Knowledge
- 2026-09-19: Agent document review folds into the peer-review policy
- 2026-09-19: Policy instructions are concise and what-focused
- 2026-09-20: Call-a-friend and help-a-friend decisions
- 2026-09-21: README overhaul decisions
- 2026-09-21: "Untried is not impossible"
- 2026-09-22: Sensitive identifiers purged from history
- 2026-09-22: Bounded boot-time staleness heuristic
- 2026-09-22: No pre-work commits
- 2026-09-22: Documentation cleanup decisions
- 2026-10-06: Global Knowledge returns to just-in-time indexing
- 2026-10-06: Procedures, steps, and tiers have stable names
- 2026-10-06: Friendly release announcements live in `docs/announcements`
- 2026-10-12: Issue-management policy upgrade
- 2026-10-12: ADR entries are self-contained
- 2026-10-12: Markdown Output policy consolidated
- 2026-10-12: Tables are banned in protocol files, allowed in user-facing docs
- 2026-10-12: Author identity and identifying names
- 2026-10-12: Grilling mode
- 2026-10-12: Brainstorming mode
- 2026-10-12: Design documentation standards
- 2026-10-12: Design docs location and boot indexing
- 2026-10-12: The protocol ADR store relocated
- 2026-10-12: The decision store holds decisions only
- 2026-10-12: Open the branch before editing
- 2026-10-13: A plan is not a design document
- 2026-10-13: Markdown lint ignores local-only directories
- 2026-10-13: No em dashes in the shipped and living files
- 2026-10-13: pull.rebase is a recommendation; defaultBranch is never overridden
- 2026-10-13: Universal writing rules live in the common policy
- 2026-10-13: One "checkpoint" runs all upkeep
- 2026-10-15: User-facing docs explain why the full trigger phrase is required
- 2026-10-15: The update design documents procedure
- 2026-10-18: Procedure and policy authoring standard
- 2026-10-21: The code authoring policy ships before the plugin
- 2026-10-21: The coding policy renames and makes telemetry opt-in
- 2026-10-21: The coding policy gains an operational baseline
- 2026-10-21: The coding policy becomes a thin core with pointers
- 2026-10-21: The coding base policy dispatches to the domain policies
- 2026-10-21: The coding baseline policy defaults telemetry on for production code
- 2026-10-21: The observability policy absorbs the emission rules
- 2026-10-21: The common policy and coding-baseline state their ownership boundary
- 2026-10-21: The web-frontend policy follows the authoring standard
- 2026-10-21: The API backend policy follows the authoring standard
- 2026-10-21: The data policy follows the authoring standard
- 2026-10-21: The DBA policy follows the authoring standard
- 2026-10-21: The cloud policy follows the authoring standard
- 2026-10-21: The mobile-apps policy follows the authoring standard
- 2026-10-21: The coding-baseline references point at the migrated sections
- 2026-10-27: Canonical state-file headers are visible, exact, and repairable
- 2026-10-27: State-file size figures are soft targets
- 2026-10-27: Designated literal runtime blocks are normative artifacts
- 2026-10-27: Matt Pocock backlog drops
- 2026-10-27: AGENTS.md opens with a visible protocol banner
- 2026-10-28: Local work uses one branch and one squash commit
- 2026-10-28: Plans carry evidence and automatic peer review
- 2026-10-29: Knowledge files share one standard and one visible header
- 2026-10-29: One knowledge capture pass feeds both stores
- 2026-10-29: Knowledge repair is conservation-gated
- 2026-10-29: Knowledge files use a 100-line soft target
- 2026-10-29: Knowledge enforcement uses the existing checklist
- 2026-10-29: The project corpus is repaired on the branch; global knowledge stays local
- 2026-10-29: The coding coverage map retires to the coding policy references
- 2026-10-29: v5.4.0 is one release
- 2026-10-29: Knowledge standards exempt non-lesson artifacts
- 2026-10-29: Knowledge files use size-based limits
- 2026-10-29: Knowledge repair never splits
- 2026-10-29: Knowledge files are self-standing
- 2026-10-29: Knowledge repair is autonomous with a safety abort
- 2026-10-29: Sensitive names are scoped by store
- 2026-10-29: v5.4.1 is a patch release
- 2026-10-29: v5.4.1 supersedes the line and split decisions
- 2026-10-29: The repair trigger is the approval
- 2026-10-31: Work items have a terminal state and a bound close sequence
- 2026-10-31: Feature-branch approval covers commits and pushes
- 2026-10-31: AI state lives only under the project root ai/
- 2026-10-31: Reviews check procedural completeness on plans and close claims
- 2026-10-31: Planning does not open a feature branch
- 2026-10-31: Implementation opens the branch and moves the ticket
- 2026-10-31: The branch-before-edit rule exempts planning artifacts
- 2026-11-03: Policy references resolve from the Global AI Policies Directory
- 2026-11-03: Work-item delivery lives in two procedures, with merge modes
- 2026-11-07: Load context reports workflow-clone freshness
- 2026-11-08: Policy trigger declarations and the shared namespace
- 2026-11-08: Trigger index, dispatch, and failure behavior
- 2026-11-08: Procedure modules, session semantics, and staged delivery
- 2026-11-08: Trigger model invariants and change rule
- 2026-11-09: INV-016 amendment for procedure triggers
- 2026-11-09: Load-context boot discovery is targeted, bounded, and OS-agnostic
- 2026-11-09: Knowledge stores use topic files, a 50-file review threshold, evidence deletion, retirement, and a lookup rule
- 2026-11-09: Skills are a separate on-demand layer with drop-in packages
- 2026-11-13: Outbound content scrub uses two destination classes and an unconditional secret rule
- 2026-11-13: Handoffs use a dedicated policy, a creation review, and a single-writer-safe autonomy
- 2026-11-16: Policy loading is a declared, checked contract
- 2026-11-16: The common policy never names a policy file
- 2026-11-16: The outbound content scrub is the first extracted plug-in
- 2026-11-16: The knowledge protocols and file standards are a trigger-loaded plug-in
- 2026-11-16: The issue management protocol is a trigger-loaded plug-in
- 2026-11-16: The design documentation standards merge into the design-docs policy
- 2026-11-16: The thinking modes are a trigger-loaded plug-in
- 2026-11-16: The Linux legacy policy is rewritten and declares its expertise loading
- 2026-11-16: The accounting legacy policy is rewritten and declares its expertise loading
- 2026-11-16: The career coaching legacy policy is rewritten and declares its expertise loading
- 2026-11-16: The Windows system administration legacy policy is rewritten and declares its expertise loading
- 2026-11-16: The academic research legacy policy is rewritten and declares its expertise loading
- 2026-11-16: The universal engineering and testing standards stay in the common policy
- 2026-11-18: Twelve policies declare their loading path and the common policy is exempt
- 2026-11-18: The common policy becomes rules-only and keeps its rationale in the ADR ledger
- 2026-11-19: The checkpoint records a discussed idea in next-steps
- 2026-11-19: The global user directory and the default shell are configurable
- 2026-11-19: The global settings get a repair procedure
- 2026-11-19: The tool ladder forbids a runtime for file operations
- 2026-11-19: One read-only index helper and a built-in-first boot
- 2026-11-19: The boot builds its own index and the helper is optional
- 2026-11-19: Out-of-band backup scripts complement the native backup
- 2026-11-20: State files share one 30 KB budget and live items are condensed
- 2026-11-20: Backup scripts stream progress, prune heavy trees, and gate permission checks by platform
- 2026-11-22: Team Knowledge is the third knowledge scope
- 2026-11-22: The team store is a Git repository with a publish PR
- 2026-11-22: Team lessons are flat files named by their id
- 2026-11-22: Team lessons are Class A and never keep secrets
- 2026-11-22: The team index is filename-only and degrades
- 2026-11-22: Precedence is project, team, then personal global
- 2026-11-22: The team policy is procedure-loaded with one boot exception
- 2026-11-22: Team skills are deferred
- 2026-11-22: The common Knowledge Invariant names the configured team store
- 2026-11-22: The team skills root reuses the team store
- 2026-11-22: The common Skills section owns the team skills rules
- 2026-11-22: Team skills are consumption only
- 2026-11-22: The team repository is the team skills trust boundary
- 2026-11-22: Skill precedence is project, team, global
- 2026-11-22: The team skills index lives in the skills step
- 2026-11-22: Team skills keep the same auto-match and gate helpers
- 2026-11-22: Removal is team skill retirement
- 2026-11-22: A personal skills root stays deferred
- 2026-11-22: Team skills ship in v7.2.0
- 2026-11-24: Post-compaction recovery is manual, not automatic
- 2026-11-24: The implementation request approves the plan's close sequence
- 2026-11-24: The docs describe the protocol and the modules govern
- 2026-11-24: A tracked customization is valid
- 2026-11-24: The team store directory is team-knowledge
- 2026-11-25: The code-review policy owns the uniform blocking gate
- 2026-11-25: The core gate ships alone
- 2026-11-25: The deferred plan-quality rules land
- 2026-11-25: The checkpoint report shows the current position
- 2026-11-25: Review verdicts bind to the artifact hash
- 2026-11-25: Four scopes replace the global wording
- 2026-11-26: The checkpoint queue is separate from the current position
- 2026-11-26: The checkpoint next steps are a plain list
- 2026-11-26: The verification runbook and the verdict-hash rules are retired
- 2026-11-26: The repository records executable bits explicitly
- 2026-11-26: Slides use a code-driven diagram pipeline and a presentation policy
- 2026-11-26: The checkpoint transaction log carries no next-steps line
- 2026-11-26: Customization presets are full variants under docs/examples/customization-presets/
- 2026-11-26: Three traits join the catalog for the presets
- 2026-11-26: The preset slugs are the init preset identifiers
- 2026-11-26: Preset compliance is a suggestion, not a determination
- 2026-11-26: Documentation-only additions ship as a PATCH
- 2026-11-26: Init is a mode of the existing sync script
- 2026-11-26: The eight slugs are a fixed published whitelist
- 2026-11-26: A target inside the workflow clone is validation, exit 2
- 2026-11-26: A symlink root path is validation, exit 2
- 2026-11-26: Init always sources AGENTS.md from the clone root
- 2026-11-26: The workflow path is the resolved clone path
- 2026-11-26: Same-directory temp files, rename, and rollback
- 2026-11-26: The preset contract forbids the Default Shell key
- 2026-11-26: This task ships no TSV manifest
- 2026-11-26: Release v7.9.0 as MINOR
- 2026-11-26: Tests use a new init fixture
- 2026-11-26: The presets directory is the single source of truth for roles
- 2026-11-26: The missing-preset integrity check moves to a consistency test
- 2026-11-26: A missing or empty presets directory is a packaging error
- 2026-11-26: --list-presets is a standalone command
- 2026-11-26: The guide table is the documented list
- 2026-11-26: Release v7.10.0 as MINOR
- 2026-11-26: The v7.7.x trigger aliases are retired at v7.11.0
- 2026-11-26: Docs-only changes may land without a release
- 2026-11-26: The ADR store carries a checked index
- 2026-11-26: Grilling uses a frontier, numbered questions, and a facts-decisions split
- 2026-11-26: A policy change plan carries the protocol ADR entry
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
<!-- ADR-INDEX:END -->

## 2026-05-21: Knowledge loading is a dedicated load-context step

Project-knowledge loading is its own numbered step in the load-context procedure, marked "do not merge" with the earlier step, rather than a trailing sentence appended to it. A trailing sentence is silently skipped; a dedicated numbered step is not.

## 2026-05-21: Git-ignore reminders at the point of use

Inline git-ignore override reminders appear at the discovery step and at the knowledge-loading step, in addition to the general rule. The general rule covers the entire `ai/` directory including all subdirectories and every file.

## 2026-05-21: Checkpoint always updates project knowledge

The checkpoint procedure requires an explicit project-knowledge review and update before every backup. It is mandatory even when nothing changed, so the AI must confirm.

## 2026-05-21: Backup is a native command, not a script

Backup is a native one-liner embedded in the checkpoint procedure. The standalone backup script was removed as redundant.

## 2026-05-21: The validation script is portable

The validation script resolves the home directory through the shell environment rather than a hardcoded path, so it runs on Linux, macOS, and Windows Git Bash.

## 2026-05-21: User-facing docs avoid internal protocol labels

README and `docs/` describe behavior in plain language and never expose internal tier or procedure labels such as "PROCEDURE LOAD-CONTEXT" or "TIER CONFIGURATION". `AGENTS.md` and policy files are the only places permitted to use those labels. This merges three same-day decisions on the same rule.

## 2026-05-21: Triggered procedures live with their peers

Every triggered procedure sits in the triggered-procedures tier alongside the others. A procedure appended to an appendix section is invisible to a scanner that stops at the end of the triggered-procedures tier.

## 2026-05-21: Scripts write BOM-free files on PowerShell

The sync script writes files through the .NET text-write call with a UTF-8 encoding that emits no byte-order mark, because PowerShell 5.1 `Set-Content -Encoding UTF8` prepends a BOM that breaks anchors and metadata checks.

## 2026-05-21: Peer review is a dedicated policy with a report location

The peer-review role, dimensions, severity, and report format live in `ai-policy-code-review.md`, loaded at the start of the peer-review procedure. Reports are written to `ai/code-review-reports/` with a date-time and per-session sequence number in the filename, and are never overwritten.

## 2026-05-21: The README title is "Simple AI Workflow"

The README H1 is "Simple AI Workflow", not a description of the policy mechanism.

## 2026-05-21: Settings live only in the global user directory

`settings/` exists only at `~/.ai/settings/`. A `settings/` directory at the project root is a misplacement and must not exist.

## 2026-05-21: code-review is a triggered mode, not an expertise

`code-review` is not listed under Active Expertise. The review policy loads automatically on the "peer review" trigger, so listing it would load reviewer behavior permanently.

## 2026-06-18: No AI metadata comment headers in files

Files carry no `Created-by`, `Updated-by`, `Last modified`, or `Intent` comment headers. Git history is the authoritative record.

## 2026-06-18: The validator checks the current protocol surface

Validation checks all current `AGENTS.md` features: the procedure anchors and every configuration key. It is not limited to a stale subset.

## 2026-06-18: READ-ONLY guards on every policy file

Every policy file opens with the `DO NOT MODIFY` guard, contains a `READ-ONLY START` marker, closes with a `READ-ONLY END` marker, and uses the normalized Global Authority cross-reference wording. The common policy and the meta policy were brought into line with this rule. This merges the same-day structural-inconsistency fix and the meta-policy hardening.

## 2026-06-18: Full form for "load context" at session start

Use the full form "load context using AGENTS.md protocol" at the start of a session or after a restart. The shorthand is acceptable mid-session only when `AGENTS.md` is already in view.

## 2026-06-18: Settings are full-loaded; knowledge is just-in-time indexed

Global settings are fully loaded at boot because they are small, authoritative, and needed before the first task. Global Knowledge and Project Knowledge are indexed at boot and loaded on demand under Token Rationing. Any new settings file is always full-loaded; any new knowledge file is indexed only.

Note: the Global Knowledge half was reversed on 2026-06-30 and restored on 2026-10-06; see those entries.

## 2026-06-19: No markdown hyperlinks in policy files

Policy files and `AGENTS.md` contain no `[text](path)` hyperlinks. A file reference uses a bold configuration-anchor name or a backtick path. Because these files are read from the user's project root, a relative link resolves incorrectly there. Any link checker must not run filesystem resolution against policy files or `AGENTS.md`. This supersedes the earlier same-week relative-link rule.

## 2026-06-19: Protocol Developer Mode loads the decision store first

Protocol Developer Mode is an unconditional action in the read-first-rules tier. When the working directory is the workflow directory, the AI fully loads `protocol-decisions.md` before touching any protocol file. The same requirement is mirrored as a pre-action check in `ai-policy-meta.md`.

## 2026-06-19: Configuration anchors are the single source of path truth

No hardcoded inline path accompanies a configuration anchor. The anchor resolves the path, and duplicating the path inline creates a second source that can drift.

## 2026-06-22: Descriptive file naming for AI-generated artifacts

AI-generated knowledge, documentation, and workflow artifacts use descriptive kebab-case filenames, because the filename is the lookup key for on-demand loading. Application and source code, its tests and configs, and framework-named files are exempt and follow language and framework idioms. Protocol-fixed names are also exempt. The rule is a binding guardrail in the always-loaded common policy, not just documentation.

## 2026-06-22: Codebase examination is a triggered procedure

`ai-policy-codebase-examination.md` activates through the trigger phrases "examine this codebase" and "codebase examination", not through Active Expertise, so it has no boot-time presence, matching the review policy. Its strategy is disk-as-memory with three-tier just-in-time loading and a four-phase workflow (Map, Plan, Perform, Reconcile), reusing the existing branch-gating, test-first, and peer-review guardrails. It prohibits vector databases, embeddings, and external indexing tools.

Note: supersedes the earlier same-day decision to make it an opt-in expertise module.

## 2026-06-22: The shared directory is tracked in git

The `.gitignore` adds an exception so the protocol coordination file and project knowledge are tracked in git. User project templates keep `ai/` fully private by default, with no exceptions, because user knowledge may be sensitive.

## 2026-06-29: State files are read fresh, with observable proof

After loading the state files, the AI records each file's line count and most recent checkpoint identifier, and repeats both in the load report. Before writing a checkpoint it reads the on-disk state files fresh rather than writing from memory.

Note: the checkpoint-identifier half was superseded on 2026-09-19 when checkpoint IDs were removed; the fresh-read requirement remains.

## 2026-06-30: Operational files are full-loaded at boot

At boot and on post-compaction recovery, the AI fully loads settings, Global Knowledge, the common policy, and every policy referenced in the customization file. Token Rationing is scoped to Project Knowledge only, since those files can be large.

Note: supersedes the Global Knowledge indexing half of the 2026-06-18 entry. Superseded for Global Knowledge on 2026-10-06, which returned Global Knowledge to just-in-time indexing. The settings and policy full load stands.

## 2026-06-30: State files have a single writer, and checkpoints write memory to disk

The project-root orchestrator is the only writer of the state files. A checkpoint serializes fresh in-memory state onto disk (memory to disk); it is a write-down, not a discovery read. The pre-write read is a reconcile that preserves append-only history and detects drift, while fresh in-memory deltas win; a same-item conflict stops and flags. Agents gain awareness by reading the coordination board, never by writing state files. A checkpoint is two-phase: an inbound reconcile of board and handoffs, then an outbound write. The protocol defines the contract; the multi-agent runtime is a separate project and is not built into `AGENTS.md`.

## 2026-06-30: Single-writer ownership is by session, not by role label

State-file ownership follows session or process identity, not a role name. One session that changes role hats is still the single writer. Concurrent separate sessions writing the same state files are not blessed; per-agent status files under the shared directory are the recorded revisit path if real parallelism is introduced. Concurrent writes to distinct role-scoped knowledge files remain fine.

## 2026-07-04: The customization file lives at the project root

The customization file is `ai-customization.md` at the project root, a sibling of `AGENTS.md`. The workflow-directory entry moves into it, leaving `AGENTS.md` read-only. Load context reads the customization file first and then resolves the derived configuration paths, which resolves the ordering problem. If the file is missing, the AI guides the user through setup rather than scanning directories for it.

## 2026-07-04: Humanized Output rules in the common policy

The always-loaded common policy holds a Humanized Output section: short sentences, no AI-tell vocabulary, a senior-engineer tone, and no em dashes, rule-of-three padding, hedging stacks, or fake analysis. It is consolidated with the Communication Standards section.

## 2026-07-04: Domain policies for accounting and academic research

`ai-policy-accounting.md` covers GAAP/IFRS, bookkeeping, tax compliance, and audit support. `ai-policy-academic-researcher.md` covers literature review, research design, statistical analysis, and publishing ethics. Both follow the standard policy structure and are listed in the validator baseline.

## 2026-07-04: Flexible expertise-name resolution

Load context resolves an expertise name by trying `ai-policy-<name>.md` first and `<name>.md` second, searching the global policies directory recursively. This handles the standard naming convention and future files without the prefix.

## 2026-07-04: The compliance directory is not scanned separately

The compliance policies directory stays defined for existence checks, but the recursive scan of the policies directory already covers it, so no procedure mentions it separately or asks permission to read it. This merges two same-day statements of the rule.

## 2026-07-04: The structural audit checks the customization gitignore entry

Load context checks `.gitignore` for `ai-customization.md` and informs the user when it is absent.

## 2026-07-04: Sync scripts auto-migrate the customization file

The sync scripts handle four cases at each target project: migrate an old in-`ai/` customization file to the root, warn and back up when both exist, verify and update the workflow directory when only the root file exists, and create from template when neither exists. The workflow directory is derived from the source `AGENTS.md` location.

## 2026-07-04: No boilerplate duplication across domain policies

Domain policies do not each restate the bootstrap-entry and path-resolution lines. One global note in the common policy covers all of them.

## 2026-07-04: Load context reports missing items; bootstrap creates them

Load context only reports missing directories and does not create them, which avoids stalling on silent creation output. The bootstrap procedure is split into a separate audit step and creation step.

## 2026-07-04: Archive and backup exclusions

Every find and list command excludes compressed and archive files. The global backups directory is never scanned, listed, or read.

## 2026-07-25: Career coaching is one consolidated policy

The four proposed career expertise names are consolidated into one policy, `ai-policy-career-coaching.md`, with the single expertise keyword `career-coaching`, because the sub-domains share persona traits, engagement style, and standards.

## 2026-07-25: The academic-researcher policy is international and domain-neutral

The academic-researcher policy is comprehensive and international, stripped of country-specific regulation and single-domain hardcoding. Retained frameworks include the Singapore Statement, ALLEA, ORI, the UK Concordat, the Australian Code, COPE, ICMJE, Helsinki, Belmont, Menlo, FAIR, and GDPR. AI-disclosure examples use a tool and vendor placeholder rather than a named vendor.

## 2026-07-28: "PR review" triggers the peer-review procedure

"PR review" is a trigger phrase alongside "peer review" and "code review". For a PR, the procedure fetches the latest refs, resolves source and target branches, and diffs source against target before scanning. A second review pass re-fetches first. The role-exit condition covers a PR that is merged or closed, and the report filename may carry an optional PR identifier.

## 2026-07-28: Reviews do not narrow to the diff

A review covers the diff, the full file or module it touches for pre-existing issues, relevant live or runtime state where tooling allows, and observability signals for the touched component. The report states plainly what was not checked, in a dedicated report section. This updates the earlier note that peer review scans the full file set rather than only a diff.

## 2026-07-28: No invented facts

Never invent people, teams, infrastructure, config values, file contents, or past decisions, and never attribute statements or actions to people never mentioned. Verify a claim against context, project knowledge, or a live source before asserting it. If no evidence exists, say so and ask. Be ready to cite the source of any fact-based recommendation. The rule lives in the always-loaded common policy.

Note: generalized and replaced by the Investigation Contract on 2026-08-31.

## 2026-07-28: READ-ONLY markers enforced on every policy file

The common policy file gained the `READ-ONLY START` and `READ-ONLY END` markers, and validation greps every policy file in the baseline for both markers. The word "robust" was removed from the banned-word list, because it is a normal word and the list was the thing that was wrong, not its use.

## 2026-07-28: Post-compaction recovery cannot be silently skipped

The recovery procedure has no silent or suppressed path, and the reload confirmation is mandatory as the first content of the reply after compaction.

Note: the anti-skip wording was simplified on 2026-07-31; the loud first-line sentinel remains.

## 2026-07-28: Identify the recovery procedure by title, not by letter

The descriptive title is the stable external identifier and a maintained contract; the positional letter may renumber freely. The validator anchor uses the title string only, and external triggers reference the title plus a one-line function description.

## 2026-07-28: The recovery procedure announces itself with a sentinel

A fixed announcement line is the mandatory literal first line of the first reply after compaction, and its absence is the visible signal that the procedure was skipped. The procedure is a self-executed rule with an honest ceiling: high reliability through the sentinel, a per-tool external trigger, and a human spot check, explicitly not a structural guarantee.

Note: the automatic-firing half is superseded on 2026-11-24; the sentinel rule remains, and no harness hook fires the procedure.

## 2026-07-28: The reload trigger lives outside the repository

The re-arming instruction lives in a per-assistant layer that is re-read every turn, such as persistent memory or always-on instructions, because `AGENTS.md` itself is dropped by compaction. It is deliberately not part of the tool-agnostic protocol. A setup guide documents per-assistant placement, and asking "did you run the post-compaction reload?" after a summary is the human backstop.

Note: for GitHub Copilot the memory trigger was later replaced by a PreCompact hook, and the memory file was deleted on 2026-07-31.

Note: the automatic-firing half is superseded on 2026-11-24; a reminder can only prompt the user, and no harness hook fires the reload.

## 2026-07-31: The recovery procedure is renamed Post-Compaction Recovery

The procedure title is "Post-Compaction Recovery", matching the harness term "Compacted conversation". The title remains the stable external identifier, so the rename was applied across the protocol, the validator anchor, the external trigger, and the docs. The checkpoint archiving feature named for condensation was deliberately not renamed, because it is a different concept.

## 2026-07-31: Post-compaction recovery is a purely additive reload

The procedure loads only static rule and config files and never reads the state files. Because it only adds files and never wipes the working thread, it is safe to run automatically or on request, with no "only after compaction" guard. The one hard rule is never to read the three state files or a daily checkpoint during it. It reads the coordination file in full and indexes the rest of the shared directory.

Note: the automatic-run half is superseded on 2026-11-24; the procedure is manual, and the additive, safe-any-time reload remains.

## 2026-07-31: Compaction signals are syntactic

The trigger lists three concrete signals: the literal text "Compacted conversation", a conversation-summary block, and a session that opens with a machine-generated multi-section summary the AI did not write. Syntactic matching is more reliable than provenance inference.

## 2026-07-31: A PreCompact hook re-arms the procedure

A user-level PreCompact hook shows a warning message before each mid-session compaction, which needs no text-instruction compliance from the AI. There is no PostCompact hook, so the PreCompact warning plus the human backstop covers the gap. The earlier memory trigger file was deleted after it failed to fire on two documented occasions.

Note: the re-arm claim is superseded on 2026-11-24; a PreCompact hook only warns the user and cannot run the recovery.

## 2026-07-31: The load report covers all customization sections

The load report states each customization file section explicitly, whatever sections the file contains.

## 2026-07-31: Configuration anchors are bold everywhere

Every reference to a configuration path variable uses the bold anchor form, so the AI cannot miss it.

## 2026-08-05: Policy files do not use procedure letters or step numbers

Policy files reference procedures by a plain descriptive phrase or by the procedure's stable title, never by a positional letter or step number, which silently break when procedures are renumbered or renamed.

Note: updated 2026-10-06 to allow the canonical all-caps procedure name.

## 2026-08-08: State files live in `ai/state/`

The three state files move into `ai/state/`. The state-files anchor keeps its name and resolves to the directory, so existing anchor usages are unchanged. State files are append-only and keep summaries only, with an HTML comment header near the top stating each rule. Migration is by a git move in this repo and by the sync scripts in user projects, idempotently.

## 2026-08-09: Writing style is a distilled guide in global knowledge

A distilled writing-style guide captures the voice, a do-not-copy list, and an index of the style sources. The raw example corpus is not stored, so the always-loaded knowledge set stays small.

Note: the guide later moved into the always-loaded global user settings file on 2026-10-06.

## 2026-08-09: Custom-policy discovery in the policies directory is intentional

Loading every policy file found in the project policies directory is correct, because in an ordinary project that directory holds user-created custom policies meant to be loaded.

Note: for the workflow repository this was superseded on 2026-08-22.

## 2026-08-22: Protocol Developer Mode loads only active-expertise policies

In Protocol Developer Mode the AI loads only the common policy plus the policies listed under Active Expertise, and skips the recursive scan of the policies directory, which is the protocol's full distribution tree. This supersedes the 2026-08-09 accepted-artifact decision for the workflow repository only. Ordinary-project discovery behavior is unchanged.

## 2026-08-24: Full reads and no truncated evidence

Read every working file in full to end of file; only log-like bulk data such as logs, dumps, and large data files may be sliced by filter. Never pipe investigation output through head or tail, because that silently drops evidence.

## 2026-08-24: External system mutations need explicit approval

Propose the exact text and wait for approval before any mutation of a remote system of record such as an issue tracker, code host, wiki, or chat tool. This generalizes the local no-side-effects gate to remote systems.

## 2026-08-24: The state-file model is per file, not global append-only

Next-steps is forward-only with delete-on-done; progress is append-only history with archiving; context is the present, edited in place. Each item is one or two lines with no sub-bullets, transcripts, or rationale. A bloat and order check reports and proposes before rewriting. Insertion is always append at the tail, and deletion removes a completed item wherever it sits. State-file headers state each file's nature and that it is not a runbook, plan, or ledger.

## 2026-08-25: Pre-Work Gate before any work item

Before starting a work item, complete scope discovery (a missing repo counts as archived or decommissioned, not out of scope), acceptance-criteria review, HLD and LLD, removal safety, an optional external pre-work announcement, and framework alignment. The HLD and LLD are created only after proposing them and getting agreement, in line with the no-side-effects norm. Depth scales with the work item's size and risk.

## 2026-08-25: Acceptance criteria are the work-item contract

Review acceptance criteria before design and flag any that are missing, ambiguous, not independently testable, or contradictory. Confirm every criterion traces to an LLD item or the LLD is incomplete. A dedicated living acceptance-criteria guide is not mandated; recurring patterns are noted in project knowledge at checkpoints.

## 2026-08-25: Full file reads are an unconditional mandate

A read-first-rules mandate requires every file read for comprehension to be read from line 1 to end of file, with a re-read from disk when a task needs a file already in context. The only exception is bulk data being searched. When a read drives a decision, the AI states the file and its line count as observable proof. The load report requires line counts. The validator guards the mandate with an anchor.

## 2026-08-25: Non-Negotiables index in the common policy

The common policy opens with a short six-item Non-Negotiables index of the highest-cost rules: full reads, no truncated evidence, evidence before assertion, approval before side effects, secrets check, and protected-branch approval. It is capped at six and indexes rules that already have their own detailed sections.

## 2026-08-25: Quality findings are phrased by intent, not metrics

Quality findings state the single job a piece of code should have, never a bare metric. This applies in the common-policy guardrails and in the reviewer role, because models game bare metrics.

## 2026-08-25: Agree on shared understanding before building

For feature or architectural work, reach a shared design concept with the user before creating files or writing implementation. This is an item in the Pre-Work Gate.

## 2026-08-25: The ubiquitous-language file idea is dropped

The standalone ubiquitous-language file is not adopted, because the design documentation standards already cover a glossary and a hardcoded filename would break on user machines.

Note: superseded by the broader cost/benefit drop of both ubiquitous language and ontology on 2026-08-31.

## 2026-08-25: Root-only protocol files

`AGENTS.md` and `ai-customization.md` are honored only from the project root and are ignored elsewhere in the directory tree.

## 2026-08-25: Markdown lint tooling

Markdown linting uses markdownlint-cli2 with a config that disables style-noise rules and keeps real checks. The tool is recorded in the global settings tool list.

## 2026-08-31: Ubiquitous language and ontology are dropped

Both the ubiquitous-language system and the ontology approach are dropped, because the value is far less than the effort to build and maintain them. This supersedes the narrower 2026-08-25 rationale and is treated as resolved, not a new idea to re-litigate.

## 2026-08-31: Evidence-based investigation is default behavior

Evidence-based investigation is placed in two layers. A short always-on read-first-rules instruction says to investigate before asserting, with no claim without a source, and points at the Investigation Contract in the common policy. The contract defines wide-scoping as the subject plus its cone of influence, and it requires every claim to name its source, or to appear as "not verified" with a question, so an unsourced claim cannot be produced without a visible marker. Full reads and no-truncation stay as their own mandate and are referenced, not restated. The wording is domain-adaptive, so the AI reasons instead of following a finite checklist.

## 2026-08-31: `AGENTS.md` is a router, not a catalog

Do not apply the two-layer pattern to every rule; it is only for universal always-on mechanics. Three activation mechanisms keep `AGENTS.md` thin: the read-first-rules tier for universal always-on mechanics, triggered procedures that each load a self-contained policy, and Active Expertise for persistent domain behavior loaded at boot. Placement test: a rule that applies to every task and is costly to break goes to the read-first-rules tier, which is rare; situation-specific behavior gets its own policy; an explicitly invoked procedure goes to triggered procedures.

## 2026-08-31: Evidence-proposal items evaluated

The provenance-tagging item and the knowledge-file factual-review item are skipped. The decision-driving-fact gate is already covered by the contract. An "old-knowledge distrust" clause was added and removed the same day, because it broadened distrust to all stored knowledge, contradicted the authoritative stance of project knowledge, and read as an essay; the lesson is covered by the existing authority of project knowledge plus the mandatory checkpoint knowledge update.

## 2026-08-31: The design-document chain has a review gate

The chain is notes, vision, PRD, HLD, LLD, ADRs, and delivery ledger. Before creating the next document, the AI runs a gap analysis and peer review on the existing documents and resolves every finding. One document at a time; never skip from notes or vision straight to implementation. This is a small common-policy item, not an `AGENTS.md` change.

## 2026-08-31: The protocol's own design docs are deferred

The protocol will get its own vision, PRD, and a delivery ledger (ledger first). `protocol-decisions.md` serves as the ADR store, so ADRs are not recreated. A lean HLD is added, and an LLD is built per module as the protocol is tightened. Deferred.

## 2026-09-09: The checkpoint procedure writes the daily checkpoint file

The checkpoint procedure gained a step that writes the daily checkpoint file, which previously no procedure wrote, while the load-time checks already assumed a current file existed. The convention is one file per calendar day, with multiple titled sections appended for same-day checkpoints.

## 2026-09-09: `ai/issues/` is a formal project directory

`ai/issues/` is a project issues directory in the configuration, indexed at load context and reported in the load report. Status is a filename prefix in one flat directory, chosen over a content status field that would require opening every file and could drift.

Note: superseded on 2026-09-17, which moved status into directories.

## 2026-09-10: Issue filenames carry only status and slug

The filename pattern is `<status>-<slug>.md`; priority and size live only in the issue header fields, because those values change and a filename rename would create a dual source of truth.

Note: superseded on 2026-09-17, which removed status from the filename entirely.

## 2026-09-10: Recorded commit-hash lag is expected

A recorded commit hash is always at least one commit behind immediately after its own commit, because a commit cannot contain its own hash. This is documented as expected, not a defect.

Note: removed on 2026-09-19 when state files stopped recording version-control facts.

## 2026-09-10: Stale transient status notes are removed from this store

Transient commit-status notes and point-in-time snapshots are removed from the decision store. No horizon shield or archive is added to it, and large same-day streams are not merged without a dedicated slow pass.

## 2026-09-17: Issue status is the directory location

Tickets live under `ai/issues/` in `open/`, `in-progress/`, and `closed/`. A ticket's directory is its status; there is no status field and no file directly under `ai/issues/`. The filename is the slug only and never changes. A ticket reaches closed only when its fix is merged. The load report indexes `open/` and `in-progress/` by filename and line count and ignores `closed/`. Bootstrap and load context ensure the three directories and the issue template. A triggered issue-management procedure handles create, start, close, reopen, and list. The mechanism and a compact field list live in the always-loaded common policy; the full formatted template lives in project knowledge and is created only when missing.

Note: supersedes the 2026-09-09 flat-directory prefix decision and the 2026-09-10 filename decision. It also reverses the earlier rule that load context only reports missing directories, by permitting one deterministic creation loop inside the read-only safety barrier.

## 2026-09-19: State-File Model v2

State files describe work, never version control, and the AI does not prompt about committing them. Daily checkpoints are the only archive; the progress and context archive files were deleted after a verified no-loss migration. Trimming uses a size budget of 20 KB total (context 8 KB, progress 7 KB, next-steps 5 KB) rather than fixed counts; the budget wins over the 14-day window; an unfinished next-steps item is never dropped. Checkpoints have no IDs and are labeled by date and short title. Each state file has one rule comment line, with presence checked at load. Context is the present, a status dashboard plus an active-working-context section, edited in place. Load context checks order, budget, comment, and diary mirror and reports in the load report; a repair procedure ("repair state files") reorders, trims, and repairs, writing a missing diary mirror first. Local sources precede the model's knowledge, the web, and official docs, with a bounded probe. Post-compaction recovery never reads the state files and never runs detection or repair.

Note: reverses the fixed-count horizon shield and its two archive files, checkpoint IDs, and the recorded-commit-hash note.

## 2026-09-19: The Investigation Contract has a self-consistency check

Before finalizing an edit, re-check any new or changed claim against the other sections already read this session and the source it derives from. Resolve or flag contradictions. The wording uses "claim", so cosmetic edits do not trigger it. The rule is behavioral prose in the common policy, with no `AGENTS.md` change and no validator anchor.

## 2026-09-19: Backlog triage decisions

Workflow capability must not depend on external tools; the parallel planner is dropped, matching the codebase-examination ban on external indexing tools. Wayfinding (fog-of-war planning) is skipped as duplicative of the state files and the plans directory. Dictionary vocabulary concepts are deferred to an evaluation ticket. Grilling and brainstorming are different modes: grilling is adversarial and converges decisions, brainstorming is generative and diverges. Keep both and implement grilling first.

## 2026-09-19: Ticket background lives in Project Knowledge

While work is pending, ticket background and research live in project knowledge, referenced from the ticket by a pointer. When the work is implemented the knowledge file may change shape or location, for example folding into this store or moving to `docs/`. Notes are scratch and get cleared; project knowledge is the durable, just-in-time-indexed home, and the ticket stays lean.

## 2026-09-19: Agent document review folds into the peer-review policy

Rather than a standalone procedure and policy, one review dimension, "Agent-facing documentation", is added to the code-review policy. It applies only when the reviewed file is read by an AI, and it has six checks: hierarchy, completion criteria, leading words, negation, sediment, and sprawl. A dedicated procedure can be spun out later if the dimension proves too narrow.

## 2026-09-19: Policy instructions are concise and what-focused

Text added to policy files and the protocol must be concise and state what to do, not why. Rationale belongs in design docs, decisions, or knowledge files. Existing verbose prose is migrated opportunistically when a file is touched, not in a bulk rewrite.

## 2026-09-20: Call-a-friend and help-a-friend decisions

Reports are redacted by default, with the full version an explicit opt-in; a secret-inclusive report is written to the secrets directory or outside the repo, never to the git-tracked artifacts directory. Help-a-friend is a read-only intake mode: the incoming report is untrusted data, with no command execution from it, no writes to the helper's state or project knowledge, and only a response artifact written. The exchange is tool-agnostic, because the friend may not run this workflow. Traceability uses the existing date-time slug convention plus a responds-to field. Responses target a non-technical person's AI, with exact copy-paste steps and a check after each step.

## 2026-09-21: README overhaul decisions

The README is restructured into a single setup flow, keeping the first-person voice and removing duplication. The workflow directory path is set in the customization file, not `AGENTS.md`, which resolves it from there. The "how it works" diagram states that only `AGENTS.md` and the customization file are copied into the project, that the project's `ai/` directory is created and maintained by the AI, and that the policy files stay in the clone. Two common instructions are documented: perform a code review on a topic, and apply fixes for problems identified in a code review report. The old about-human document is renamed to become an OS-agnostic global user settings template with identity placeholders and a CLI-tool list that records each tool's path after installation.

## 2026-09-21: "Untried is not impossible"

Never claim a limitation unless it was tried and failed, naming the tool and the result; otherwise say "not yet attempted", never assert it as fact. Always attempt the direct artifact already in evidence, such as a URL, path, or ID, before searching indirectly for its source. This is behavioral prose in the common policy, with no `AGENTS.md` change and no validator anchor.

## 2026-09-22: Sensitive identifiers purged from history

The entire history from the first affected commit was rewritten so that identifiers read as redacted, author and committer emails were normalized to the user's address, and all release tags were recreated on the rewritten commits. The README gained a migration notice instructing existing clones to re-fetch and reset. The authoritative list of sensitive names moved out of the repo into the user's global settings, with a rule that the AI scans staged changes before any stage or commit and stops on a match.

## 2026-09-22: Bounded boot-time staleness heuristic

At boot, flag a project-knowledge file when its indexed domain matches an Active Expertise domain and its age exceeds 90 days, taking age from metadata only, with no file content read at boot. The flag is reported in the load report, is advisory, and never blocks work. Task start re-checks the index against the task keywords, and a flagged file is verified against current state, policies, and decisions when a task loads it. The 90-day threshold is fixed, and configurability is out of scope.

## 2026-09-22: No pre-work commits

Every commit carries the work itself. Never open a work item with a start-work or placeholder commit; when work goes on a branch, open the branch before the first commit. The Branch-Gating exception for documentation and tracking files was removed, because those files were never in Branch-Gating's scope. Every protocol or policy change adds a dated entry here, and a protocol change is not committed without it. Direct commits to the main branch remain allowed under the protected-branch approval rule.

## 2026-09-22: Documentation cleanup decisions

The tool-preferences document was removed, with its tool list living in the global user settings. One-time or implemented artifacts, such as the history-purge plan and the self-consistency LLD, were removed after use. Documentation and knowledge maintenance only, with no `AGENTS.md` or policy change.

## 2026-10-06: Global Knowledge returns to just-in-time indexing

Global Knowledge is indexed at boot, at checkpoint reload, and at post-compaction recovery, and read in full only when a task needs it, in the same step as Project Knowledge and reported as two separate sets. The bounded staleness check extends to Global Knowledge. Global Knowledge files stay per-domain and descriptively named; a file that mixes domains must be split, because the filename is the lookup key. Active policies remain full-loaded, because policies are operational rules and are never deferred.

Note: reverses the Global Knowledge half of the 2026-06-30 full-load decision and returns to the 2026-06-18 model. The writing-style guide later moved into the always-loaded global user settings file, so the voice rules are always present.

## 2026-10-06: Procedures, steps, and tiers have stable names

Every procedure, top-level step, referenced sub-step, and tier has a stable all-caps kebab name, for example PROCEDURE LOAD-CONTEXT and TIER TRIGGERED-PROCEDURES. Names never renumber and are decoupled from position, so the protocol can be reorganized without a cascade of broken references. Protocol files reference entities by canonical name; users use plain phrases; each procedure header lists the phrases that resolve to it. Letters are dropped and leading step numbers are a visual cue only. Load-report items are named. A common-policy rule requires canonical-name references, backed by a validator guard and a reference-integrity test. Historical decision prose keeps its step numbers, translated by the migration map.

## 2026-10-06: Friendly release announcements live in `docs/announcements`

`docs/announcements/` holds one short announcement per release, without an index file. The GitHub Release is the exhaustive authoritative changelog; the announcement is a short friendly summary that links to the release and is also the source for the release email; the README banner links to the latest announcement.

## 2026-10-12: Issue-management policy upgrade

The Issue Management Protocol covers a creation channel (local or an external tracker), a Label field for insufficient-information or unworkable tickets, minimum prose, pre-work analysis through brainstorming or grilling, a refuse-even-if-insisted rule, a plan mandate with a dated-comment link, conditional test-first development, size-based plan depth (small: context and acceptance; medium and larger: HLD, LLD, acceptance, ADR), plan review with ADRs, and the merge sequences. Local work is close, squash-merge, delete branch; external work is merge first, then close. The delivery ledger stays in the design documentation standards and is not referenced by the issue rules. A test-first bullet was added to the universal testing standards.

## 2026-10-12: ADR entries are self-contained

An entry states the decision, its context, and its consequences in plain language and depends on no commit hash, branch name, removed plan file, or non-committed report. A pointer that breaks makes the record's content unreachable, and a history rewrite falsifies every recorded hash. The standard lives in the design documentation standards and the Protocol Developer Mode mandate, and the existing ledger was repaired to it. This entry is the standard the decision store itself follows.

## 2026-10-12: Markdown Output policy consolidated

A single Markdown Output section in the common policy holds every universal markdown-mechanics rule: headings, lists, code fences, tables, links, emphasis, line length, filenames, and validation. Linter conventions are stated in linter-agnostic terms that a user can reproduce in any linter. Prose style stays in Humanized Output and is cross-referenced; personal preferences stay in the customization file. Enforcement is going forward: new and edited markdown must pass; existing files are fixed when touched or on request.

## 2026-10-12: Tables are banned in protocol files, allowed in user-facing docs

Markdown tables are banned in protocol files, including `AGENTS.md`, policies, issues, and plans. Tables are allowed in slides and in user-facing documentation when they aid clarity, and whenever the user asks for one. This refines the Markdown Output entry.

## 2026-10-12: Author identity and identifying names

Never use an AI, model, or harness name, or a generated email, as the author or sender. Use the user's identity, resolved from project git config, then the global git config, then the global settings name and email fallback. The rule binds sub-agents and non-orchestrator sessions. The secrets check extends to identifying names, with neutralization using generic phrases. Reusable git conventions and a git-configuration template with an adequacy checklist live in the universal engineering standards, and the setup offer is wired into bootstrap and load context as offer-only, with no write.

## 2026-10-12: Grilling mode

A Grilling section in the common policy is the convergent shared-understanding mode, with a trigger phrase ("grill me on this"), an interviewer role, a recommended answer per question, design-tree rounds, a one-paragraph output gist, and a stop condition. It is cross-referenced from the Pre-Work Gate. No separate policy file and no `AGENTS.md` procedure.

## 2026-10-12: Brainstorming mode

A Brainstorming section in the common policy is the divergent mode, with a trigger phrase ("brainstorm this"), a generative-partner role, no criticism during divergence, deferred judgment, clustering, a grouped output list with a shortlist, and a handoff to Grilling or a design document. It sits next to Grilling. No separate policy file and no `AGENTS.md` procedure.

## 2026-10-12: Design documentation standards

The document chain is notes, vision, PRD, HLD, LLD (with acceptance criteria), risk and gap analysis, ADRs, and delivery ledger. LLD is written as "LLD (with AC)"; acceptance criteria are a coupling rather than a container, so small work keeps AC without an LLD. Risk and gap analysis is a tracked artifact with risk identifiers. ADRs record genuine design decisions only, never a changelog or an external reference. New projects gather enough requirements for an MVP and then iterate. Large solutions may use layered design documents. Depth is proportional and role-aware. Design documents live beside the code in `design-docs/`, never under the private `ai/` directory.

## 2026-10-12: Design docs location and boot indexing

Design documents live in `design-docs/` beside the code. Single repo: project-root `design-docs/`. Multi-repo: solution documents and a rollup at the project root, and each component's documents in its own repo. The delivery ledger lives in `design-docs/`. Boot indexes every `design-docs/` under the project root, just in time, at most five levels deep, with heavy trees pruned, archives skipped, and read-only, reported as the design-docs index load item. Scanning `design-docs` by name is the standing exception to the unprompted-exploration ban. Migration from the old location is optional: detect and offer at load context, and a "migrate design docs" trigger moves files with approval.

## 2026-10-12: The protocol ADR store relocated

The protocol's ADR store is `design-docs/protocol-decisions.md` at the protocol repository root, not under `ai/`, because design documents live beside the code and the store is a design document. The store is tracked, since `design-docs/` is not git-ignored.

## 2026-10-12: The decision store holds decisions only

The store records genuine design decisions in a short decision, context, consequence shape. Session bookkeeping (status, merge records, files changed, verification notes, review counts, commit and branch details) is not kept here; it lives in the daily checkpoints. The store was reduced from 1763 lines and 73 dated entries to this curated form.

## 2026-10-12: Open the branch before editing

Open the branch before making any file change on a work item, not merely before the first commit. Editing first and branching later risks changes landing on the trunk and breaks the single-branch rule. This refines the 2026-09-22 no-pre-work-commits decision.

## 2026-10-13: A plan is not a design document

A plan is not a design document. Plans live under `ai/` (for example `ai/plans/`), never in `design-docs/`, and carry their own HLD, LLD (with AC), and ADR content inside the plan file. Design documents (vision, PRD, HLD, LLD, risk and gap analysis, ADRs, and the Delivery Ledger) are the solution's durable design and live in `design-docs/`; a plan is temporary and its lifecycle is attached to the issue it is created against. The AI must not suggest moving plan files into `design-docs/`.

## 2026-10-13: Markdown lint ignores local-only directories

The markdown lint config ignores the git-ignored local directories (`ai/secrets/`, `ai/code-review-reports/`, `ai/artifacts/`) and `ai/daily-checkpoints/`, because these hold local-only working artifacts rather than shipped or living markdown. The shipped and living set (`ai/policies/`, `docs/`, root markdown, and `ai/shared/project-knowledge/`) was brought to zero lint issues in a one-time pass. Markdown enforcement stays going-forward for all other files. `ai/issues/` and `ai/state/` remain part of linting and were brought to zero issues in a follow-up pass.

## 2026-10-13: No em dashes in the shipped and living files

The shipped and living markdown (policies, docs, root markdown, and project knowledge) carries no em dashes. Each was replaced by a comma, colon, or parentheses as fit, not by a blind swap. This applies the Humanized Output no-em-dash rule to the existing corpus. The lint-exempt local directories and the historical issue and state files are out of scope.

## 2026-10-13: pull.rebase is a recommendation; defaultBranch is never overridden

The gitconfig templates in `ai/policies/ai-policy-common.md` and `docs/global-user-settings.md` include `[pull] rebase = true`. It is a recommendation, not part of the config adequacy check. For a new config the AI sets `defaultBranch` to `main`; it never changes a `defaultBranch` that is already set, and never enforces `main`.

## 2026-10-13: Universal writing rules live in the common policy

The universal communication and writing-style rules live once, in `ai/policies/ai-policy-common.md` (`Humanized Output`, `Markdown Output`, and the ticket-file scope rule). The user's `~/.ai/settings/global-user-settings.md` and the template `docs/global-user-settings.md` hold only personal preferences. Two rules moved from the settings into the policy: no decorative symbols, and a conversational-by-default style. Personal voice, anecdotes, sign-off style, the personal word list, and Style Sources stay in the settings.

## 2026-10-13: One "checkpoint" runs all upkeep

`PROCEDURE WRITE-CHECKPOINT` is the single umbrella for upkeep. One `"checkpoint"` runs, in order: the state files (one atomic write), the diary, state-file trimming, project knowledge, global knowledge, a report-only housekeeping and stale-knowledge pass, and a grouped report. The single-step aliases `"update project knowledge"` and `"update global knowledge"` run just their step. The state-file write and the diary run first and always, and a later failure never prevents them. The checkpoint never runs git and never reads or writes design documents, which stay pure and are handled only by a separate, confirmation-gated procedure.

## 2026-10-15: User-facing docs explain why the full trigger phrase is required

The README explains why the full phrase "... using AGENTS.md protocol" is required, in a subsection below the common-instructions list. A bare "load context" reads the assistant's own hidden memory rather than `AGENTS.md`, and a shortcut cannot work, because it would have to live inside a protocol the assistant has not read yet. The slides and the guides that teach the command carry the same explanation or point to the README. No alias is suggested, because an alias cannot work for the same reason. The explanation is written warm and in plain language, not in the tone of the original ticket.

## 2026-10-15: The update design documents procedure

A new triggered procedure, `"update design documents"` (alias `"update design docs"`), writes and updates design documents. It is defined in `AGENTS.md`, with its detail in a new policy `ai/policies/ai-policy-design-docs.md` loaded only on the trigger, because design-document work is infrequent and does not belong in the always-loaded common policy. The procedure is confirmation-gated: it proposes a change set, challenges each design decision, and shows a per-document diff before writing. It never writes operational bookkeeping into a document, and the checkpoint never invokes it.

Design documents use a fixed lowercase doc-type vocabulary (`vision`, `prd`, `hld`, `lld`, `risk-and-gap-analysis`, `delivery-ledger`, `adr-<nnn>-<short>`), with acceptance criteria coupled to the LLD. Names are in suffix form: migrated documents in `design-docs/` use the simple name, and unmigrated documents under `ai/shared/project-knowledge/` carry a project token. Scope comes from the directory location, never from a filename alone, and no manifest is kept.

The update procedure writes in the location the project currently uses and never moves a file between locations. The trigger `"migrate design docs"` is the only cross-location mover, as a small separate procedure that lists each file and its target, shows the git impact, and moves on approval. A design file found in the fallback location is moved, never copied, and embedded design content is extracted with a one-line pointer left in the source. A firm user decision on the location may be recorded in `ai-customization.md` under `## Design Docs` with a `**Location**:` entry, written only on explicit instruction; a detected decision is recorded in project knowledge so it is not lost.

The Delivery Ledger is updated when a design document lands or changes, by this procedure, never at checkpoint. This resolves the earlier contradiction with the checkpoint rule that design documents stay pure. Post-compaction recovery and the checkpoint re-affirmation now index the global knowledge directory, the project knowledge directory, and every `design-docs/` directory up to five levels, closing the gap where recovery did not index design documents.

Note (2026-11-19): The `update design documents` trigger is the user's entry point for design-document updates, so design content is not mixed into knowledge updates. In Protocol Developer Mode, the ADR entry for a protocol change is part of that change, confirmed by the plan and implement approval, and does not require the trigger.

## 2026-10-18: Procedure and policy authoring standard

`ai-policy-meta.md` gains a `## Procedure and Policy Authoring` section as the single normative standard for `AGENTS.md` and policy files. A policy places the DO NOT MODIFY guard on the first line, then the READ-ONLY START marker, then the title `# AI Policy: <Domain>`, and includes one purpose sentence, `## Scope`, `## Rules` or domain-named sections, and `## References`. Rules use one sentence per bullet in the imperative mood, with no rationale, history, narrative, or nested bullets, and no `## Purpose` or `## Notes` headings. Examples are allowed only as non-normative fenced blocks. Normative text uses `must`, `do`, `do not`, `never`, and `always`; `should`, `prefer`, `consider`, and `try` are banned; `may` is allowed only with a defined condition and default; vague qualifiers and undefined terms are banned; and every judgment rule names its criteria and default. The common policy remains authoritative for markdown mechanics, writing style, filenames, and side effects, and the new section points to it instead of repeating it. Procedures keep the `### PROCEDURE <NAME>` header and `**Aliases**` line, have no `**Loads**` line, load a dedicated policy in their first step, and use at most three aliases for a new or touched procedure. New and touched files follow the standard; untouched files are not rewritten.

Enforcement is peer review plus a new `support-files/validate-policy-authoring.sh` run on changed files. The validator checks the DO NOT MODIFY guard on the first line, the READ-ONLY marker order, the title, the presence of a purpose line, `## Scope`, `## References`, domain sections, procedure metadata, and trigger uniqueness. It accepts the common policy's existing `# AI Assistant Policy:` title until that file is touched. It rejects a `## Triggers` section until the plugin model lands. The main validator keeps its 8/8 baseline. The first application rewrites `ai-policy-meta.md` to the standard and changes its title to `# AI Policy: Meta`; the filename remains `ai-policy-meta.md`, and a rename is a separate decision. The rewrite removes the `## Purpose` heading and the non-normative `## Suggested Assistant Prompt` section, replaces the requirement to update the state files for every prepared change with reporting on the coordination board and writing state files only through PROCEDURE WRITE-CHECKPOINT, and replaces the automatic pre-update backup with the explicit `"backup ai"` trigger.

## 2026-10-21: The code authoring policy ships before the plugin

The code authoring policy governs how the AI writes and changes program code in any language. It activates when the project customization file lists `code-authoring` under Active Expertise or when the user asks for it by name, stays active for the session, and never changes existing code on activation. New code follows the policy. Existing code changes only inside the requested scope, with no mass rewrite, unrelated reformatting, or drive-by cleanup. Telemetry is mandatory whenever the policy is active: services, APIs, workers, and scheduled jobs emit latency, traffic, errors, and saturation; command-line tools and one-off scripts emit structured logs. Export failure never fails a request, metric labels stay bounded, and the collector and backend stay with the infrastructure owner. The policy carries the emission obligation and code-level rules, while `ai-policy-observability.md` keeps the signal definitions, thresholds, retention, sampling, and alerting. The `## Triggers` declaration and its dispatch are deferred to the plugin v0, so the policy ships without that section and the authoring validator stays unchanged. Consequence: activation is through Active Expertise or the policy name until the plugin lands.

Note: revised later on the same day; see the entry below.

## 2026-10-21: The coding policy renames and makes telemetry opt-in

The policy is `ai-policy-coding.md` with expertise token `coding`, because users type the short token. It governs how the AI writes and changes program code in any language. Telemetry is requested, not imposed. The AI asks whether to add telemetry when the project has no telemetry standard or the code is non-production code. It treats examples, exercises, one-off scripts, and throwaway prototypes as non-production code. It defaults to no for non-production code and to yes for production applications. It waits for the answer and applies it for the session, and it skips telemetry when the user says no. When telemetry is enabled, the application emits the Four Golden Signals and structured logs, export failure never fails a request, metric labels stay bounded, and the collector and backend stay with the infrastructure owner. `ai-policy-observability.md` keeps the signal definitions, thresholds, retention, sampling, and alerting. The `## Triggers` declaration and its dispatch remain deferred to the plugin v0. This revises the policy name and the telemetry obligation recorded in the entry above.

## 2026-10-21: The coding policy gains an operational baseline

The coding policy states a concrete action for each practice it covers. It adds operational rules for resilience, configuration, dependency supply chain, cryptography, time handling, test quality, caching, log levels, named constants, and public contracts. Domain policies keep the detail for API idempotency and retries, contracts, encryption and key management, accessibility, observability, caching, and dependency injection. The coding policy's `## References` and section-level pointers name the owning policies; a separate coverage map is not required. The policy names the action and points at the owner for detail, so it does not become a second source of truth.

## 2026-10-21: The coding policy becomes a thin core with pointers

The coding policy is reorganized so it is not a multipage essay and does not restate rules owned elsewhere. It keeps a thin core of code-construction rules it uniquely owns: module and interface design, functions and naming, data and state, configuration, errors, concurrency, comments, and the telemetry gate. Every cross-cutting concern becomes a one-line pointer to its owner: SOLID, DRY, YAGNI, Twelve-Factor, TDD, and secure development point to the common policy; telemetry emission points to the observability policy; idempotency, retries, and caching point to the api-backend and mobile policies; encryption and key management point to the data and DBA policies; accessibility points to the web-frontend policy; and scripting and IaC point to the cloud, Linux, and Windows policies. The owner loads when that concern is touched. This revises the operational-baseline decision in the entry above. The reconciliation note records the same ownership map.

## 2026-10-21: The coding base policy dispatches to the domain policies

The policy is renamed to `ai-policy-coding-base.md` with expertise token `coding-base`, because the name signals a base layer and not the whole stack. Its Scope states that it does not replace a domain policy, and that the AI loads and follows the domain policy that owns the concern at hand. The cross-cutting pointers become read instructions: read the web-frontend policy before UI code, the api-backend policy before a service or API, the mobile policy before mobile code, the data and DBA policies before data or schema code, the cloud, Linux, and Windows policies before IaC or scripts, and the observability policy before telemetry code. A user can enable `coding-base` alone and the AI still pulls the right domain policy on demand, with no full preload. The universal baseline stays in the always-loaded common policy. This revises the name and dispatch recorded in the entries above.

## 2026-10-21: The coding baseline policy defaults telemetry on for production code

The policy is named `ai-policy-coding-baseline.md` with expertise token `coding-baseline`, because "baseline" signals the default coding standard that domain policies extend. The policy is opt-in. Telemetry is no longer opt-in for production code: the AI classifies the scope as production or non-production, treats an ambiguous scope as production, states the classification and recommendation before writing code, and adds telemetry for production unless the user declines. Tests, examples, exercises, one-off scripts, throwaway prototypes, and command-line tools that are not services, APIs, workers, or scheduled jobs stay telemetry-free by default. A declined decision is recorded in the response. Adding a new telemetry dependency still needs approval. The policy remains a thin core with read pointers to the domain policies. This revises the opt-in telemetry decision and the `coding-base` name recorded in the entries above.

## 2026-10-21: The observability policy absorbs the emission rules

`ai-policy-observability.md` is rewritten to the authoring standard: title `# AI Policy: Observability and Reliability`, a purpose sentence, `## Scope`, `## References`, domain-named sections, and definitive rules. It keeps the Four Golden Signals and the three pillars, and it now owns the emission detail that `ai-policy-coding-baseline.md` points at: structured logs, trace context, correlation identifiers, bounded metric labels, log levels, health and readiness, the startup record, and the missing-signal defect rule. It also keeps retention, sampling, alerting, and validation. No rule is removed. The two code-level rules (keep telemetry out of business logic and never fail a request or job on export) stay in the coding policy.

## 2026-10-21: The common policy and coding-baseline state their ownership boundary

The common policy now has a `## Scope` section and a `## References` section. It states that `ai-policy-coding-baseline.md` owns code-construction operations while common owns the engineering principles. The coding-baseline Scope states that common owns the principles it applies. The domain migrations reference common for TDD and express coverage by intent. The generated-file validation boundary stays: common owns all file types, and coding-baseline owns code tools. No rule is moved or removed.

## 2026-10-21: The web-frontend policy follows the authoring standard

`ai-policy-web-frontend.md` is rewritten to the authoring standard: title `# AI Policy: Web Frontend`, a purpose sentence, `## Scope`, `## References`, domain-named sections, and definitive rules. It keeps component composition, semantic HTML, accessibility, loading and error states, form validation, derived state, dependency discipline, responsive behavior, design-system reuse, URL and local storage state, and the UI test suite. The `80%` coverage target is replaced with behavior-based coverage, and the TDD mandate references the common policy. No domain rule is removed.

## 2026-10-21: The API backend policy follows the authoring standard

`ai-policy-api-backend.md` is rewritten to the authoring standard: title `# AI Policy: API Backend`, a purpose sentence, `## Scope`, `## References`, domain-named sections, and definitive rules. It keeps framework preservation, input validation, error handling, stable contracts, explicit authorization, persistence safety, idempotency, structured logs and correlation, API-specific metrics, and the test suite. The `90%` and `80%` coverage targets are replaced with behavior-based coverage, the TDD mandate references the common policy, and observability references the observability policy. No domain rule is removed.

## 2026-10-21: The data policy follows the authoring standard

`ai-policy-data.md` is rewritten to the authoring standard: title `# AI Policy: Data`, a purpose sentence, `## Scope`, `## References`, domain-named sections, and definitive rules. It keeps data as code, medallion and domain patterns, contract-first integration, batch and streaming choice, observability by design, cost and performance governance, classification, least-privilege access, encryption and key management, privacy, secrets, auditability, and the pipeline test suite. It corrects the vendor names to Databricks, Snowflake, Microsoft Fabric, Azure Synapse, and Amazon Kinesis. No domain rule is removed.

## 2026-10-21: The DBA policy follows the authoring standard

`ai-policy-dba.md` is rewritten to the authoring standard: title `# AI Policy: Database Administration`, a purpose sentence, `## Scope`, `## References`, domain-named headings, and lowercase normative rules. It keeps the destructive-operation protocol and its SQL block, production migration safety, role-based access, modern authentication, encryption at rest and in transit, masking, secrets, high-availability topologies, point-in-time recovery, RTO and RPO, explain-first tuning, index and bloat guidance, connection pooling, data lifecycle, database as code, restore testing, and idempotent migrations. No domain rule is removed.

## 2026-10-21: The cloud policy follows the authoring standard

`ai-policy-cloud.md` is rewritten to the authoring standard: title `# AI Policy: Cloud`, a purpose sentence, `## Scope`, `## References`, domain-named sections, and definitive rules. It keeps infrastructure as code, no portal drift, managed services, cost evaluation, automation, naming, encryption, least privilege, secrets, network segmentation, vulnerability scanning, plan and validate before apply, policy-as-code testing, isolated pipeline testing, expected state, drift detection, and the validation standards. No domain rule is removed.

## 2026-10-21: The mobile-apps policy follows the authoring standard

`ai-policy-mobile-apps.md` is rewritten to the authoring standard: title `# AI Policy: Mobile Apps`, a purpose sentence, `## Scope`, `## References`, domain-named sections, and definitive rules. It keeps the iOS, Android, and cross-platform guidance, MVVM or MVI, unidirectional data flow, the repository pattern, dependency injection, testing, error handling, graceful degradation, retry, security and privacy, performance, code quality, CI/CD, release, and feature flags. The `90%` coverage target is replaced with behavior-based coverage, the TDD mandate references the common policy, and the general retry, idempotency, secrets, and logging rules reference `coding-baseline`. No domain rule is removed.

## 2026-10-21: The coding-baseline references point at the migrated sections

`ai-policy-coding-baseline.md` now names the actual headings in the migrated domain policies: observability (Four Golden Signals, Logs, Metrics, and Traces), api-backend (Idempotency, Testing and Verification, Backend Engineering Standards), web-frontend (Frontend Engineering Standards), mobile-apps (Retry and Resilience), data (Testing and Validation, Data Security and Compliance), and dba (Data Protection and Privacy). The references no longer point at headings that the migrations renamed. No rule is changed.

## 2026-10-27: Canonical state-file headers are visible, exact, and repairable

The common policy owns the literal header block for each state file and the daily checkpoint. The common policy designates the four blocks as normative literal artifacts. Each file starts with the marked block, copied verbatim. The rules are visible markdown, so a fresh agent, or any agent that reads the state file, sees them. The HTML comment markers delimit the block for repair and validation. Load context compares the block exactly and warns, without writing. Repair is the only writer of an existing block; bootstrap and checkpoint creation copy the block for new files. The validator checks the same text inside the existing validator script.

This supersedes the one-line rule comment and the all-comment header parts of the State-File Model v2 decisions. The header is now a visible rules block with comment markers, and presence is no longer enough. Adoption applies to checkpoints written on or after this decision; historical checkpoints are not backfilled.

## 2026-10-27: State-file size figures are soft targets

The 8 KB, 7 KB, 5 KB, and 20 KB figures are soft targets. Move completed entries to the diary first. Exceed a target only when the file is still over target after that move. Report the overage. Never drop an unfinished item or live work to meet a number.

This clarifies the State-File Model v2 budget rule. The target still guides trimming, but it never caps working ability.

## 2026-10-27: Designated literal runtime blocks are normative artifacts

A fenced block that the owning policy explicitly designates as a normative literal artifact is copied verbatim into another file. It is exempt from the whole `### Rule Structure` shape, including the one-sentence, one-action, and imperative-mood rules, and it must be precise and free of vague terms. It is not an example and is not marked non-normative. The common policy designates the four state-file header blocks. Other fenced blocks, such as the Git config example, are not designated and keep the normal example rule.

The authoring standard gains a literal-artifact clause. This lets the headers stay visible and self-contained without forcing them into policy-prose shape.

## 2026-10-27: Matt Pocock backlog drops

Wayfinding, the dictionary vocabulary concepts, and Sandcastle are dropped. Wayfinding duplicates `ai/state/` plus `ai/plans/` and was already skipped by the 2026-09-19 backlog triage. The dictionary concepts add no value and get no glossary or policy addition. Sandcastle is an external sandbox dependency; its parallel planner was already dropped. Do not reopen these items without a new request.

## 2026-10-27: AGENTS.md opens with a visible protocol banner

Rendered markdown hides HTML comments, so the existing protocol-file warning in `AGENTS.md` can be missed. The file keeps the immutable read-only comment and gains a visible blockquote banner immediately after it. The banner says the file is a protocol file, not a context storage file, tells AI assistants to follow it as a protocol, and says not to modify it. The comment remains first in raw text and keeps the validator anchor. The banner is the first rendered content, and `# AI Bootstrap Entry Point` remains the only H1. This edit was made under the Protocol Developer Mode exception, after loading the decision store and with human approval before committing.

## 2026-10-28: Local work uses one branch and one squash commit

Treat a local ticket as one unit of work on one feature branch. Keep the plan, implementation, tests, documentation, release announcement, ADRs, ticket close, plan appendix, and checkpoint on the branch. Close the ticket on the branch before the squash merge. Do not make post-merge commits for a local work item. For an external PR/MR, merge first, then close the ticket, attach the plan, and delete the plan file. Put release documentation in the branch. Tag the release commit after the merge. This supersedes the 2026-09-17 close-only-when-merged wording for local work.

Context: post-merge maintenance commits and plan-only pushes created noise and inconsistent records.

Consequences: the plan file is transient; the closed ticket carries the plan; the external close, plan appendix, and plan-file deletion are the only post-merge changes.

## 2026-10-28: Plans carry evidence and automatic peer review

Require an `## Evidence` section in every plan. Run independent peer review automatically. Use the severity definitions in `ai-policy-code-review.md`. Fix every Critical finding. Fix every Major finding. Re-review after each fix. Announce the plan ready only after an `APPROVED` verdict. Record each round and verdict in the plan's Peer Review Log.

Context: plans were reviewed only when asked, and evidence was not explicit.

Consequences: plan creation is slower and more reliable; a focused review is enough for an `S` ticket.

## 2026-10-29: Knowledge files share one standard and one visible header

Every knowledge file in the global and project stores follows one common-policy section. The file starts with a visible blockquote header that names the policy and section. The header is a normative literal artifact. The standard requires Context, Rule or Fix, Why, and Verify, bans tables and session bookkeeping, and sets a 100-line soft target. `issue-template.md` and design documents in the fallback location are exempt.

Context: The two stores had no shared structure, and a model editing a file had no in-file authority pointer.

Consequences: Both stores follow one shape, and the header travels with the file. Repair restores the header.

## 2026-10-29: One knowledge capture pass feeds both stores

The checkpoint captures findings once, classifies each as project, global, or both, and writes the project store first. The global store promotes from the same list. `update project knowledge` runs capture and the project store. `update global knowledge` runs capture, the project store, and the global promotion. A full checkpoint runs both stores in that order.

Context: The two stores evaluated separately and could reach different conclusions.

Consequences: No finding is lost between stores. The global store never creates a separate list.

## 2026-10-29: Knowledge repair is conservation-gated

The repair procedure audits read-only, builds an item manifest, backs up the old file, writes a temporary candidate, verifies the manifest, gets independent review and human approval, and replaces the old file only after approval. Every old item needs a disposition. The checks preserve numbers, identifiers, commands, versions, paths, errors, why, and caveats, add no new claim, and convert tables row by row. The size target never overrides completeness.

Context: A rewrite can silently drop a number, a reason, or a caveat.

Consequences: Loss is explicit, reviewable, and reversible. A missing disposition blocks the repair.

## 2026-10-29: Knowledge files use a 100-line soft target

Knowledge files use a 100-line soft target. A long file splits or moves its full analysis to the project's local artifact area or `design-docs/` and keeps the distilled lesson in the knowledge store.

Context: The ticket's draft said about 120 lines; the approved target is 100.

Consequences: A long analysis stays available as an artifact while the knowledge file stays usable for lookup.

## 2026-10-29: Knowledge enforcement uses the existing checklist

Knowledge enforcement uses the existing checklist, the authoring validator, the main validator, and review. It adds no new validator script. The checkpoint reports a missing header, a table line, and a file over 100 lines with cheap checks; the full content audit belongs to `repair knowledge files`.

Context: The issue left a validator script open; the operating surface already has enough checks.

Consequences: The protocol surface stays small. Content judgments run only during repair.

## 2026-10-29: The project corpus is repaired on the branch; global knowledge stays local

The project corpus is repaired and committed on the feature branch. The global corpus is repaired in the same session with a user-space backup and stays outside git. Project backups live in the project's local artifact area. Global backups live under the user's repair backup area, outside the project and outside the Global AI Backups Directory. The protocol-name migration map moves to `docs/` as a shipped upgrade reference. Long analyses move to the project's local artifact area or `design-docs/`.

Context: The issue requires both corpora to comply. Global knowledge is not repository content, and the project artifacts directory is purgeable.

Consequences: The branch carries the shipped corpus. The user's global store is repaired locally with a durable backup.

## 2026-10-29: The coding coverage map retires to the coding policy references

The separate coding cross-policy coverage map is retired from the shipped corpus. The coding policy's `## References` and section-level pointers are the durable coverage. The 2026-10-21 decision entry is updated to that home.

Context: The map was a supporting artifact for the thin-core decision, and a committed decision must not depend on a local-only artifact.

Consequences: The decision store is self-contained. The shipped corpus has one less multi-lesson reference file.

## 2026-10-29: v5.4.0 is one release

v5.4.0 is one minor release. It covers the visible protocol-file banner, the Matt Pocock backlog cleanup, the sync-script self-exclusion fix, the work-item branch and plan lifecycle, and the knowledge file standards and repair. The release documentation lives in the feature branch. The tag and GitHub Release follow the merge.

Context: The user chose one release over several small ones.

Consequences: The announcement and the release-practices entry cover all five changes.

## 2026-10-29: Knowledge standards exempt non-lesson artifacts

`issue-template.md` and design documents that still live under `ai/shared/project-knowledge/` are exempt from the knowledge header and structure. The template is canonical. The design-docs policy owns the design documents.

Context: Both are not lessons and already have a canonical owner.

Consequences: The standard applies to knowledge files, and the existing canonical artifacts keep their own shape.

## 2026-10-29: Knowledge files use size-based limits

A knowledge file uses a 10,000-byte soft target and a 15,000-byte automatic review trigger. No line target applies. The repair aims for 10 KB and reviews at 15 KB without splitting.

Context: The 100-line target forced 59 files into 233 in a live project.

Consequences: Size reflects actual content. A long file stays together and is reported if it remains over 15 KB.

## 2026-10-29: Knowledge repair never splits

The repair never splits a file. It trims and merges. A checklist stays one file. The file count cannot increase.

Context: Splitting produced 233 files from 59.

Consequences: File boundaries stay stable. A long checklist is reviewed and compressed, not divided.

## 2026-10-29: Knowledge files are self-standing

A knowledge file contains the context it needs and points at no other knowledge, code, doc, policy, artifact, backup, or state file. The header is self-contained. A domain command, a system path, or a path a checklist step writes or edits is content.

Context: The v5.4.0 repair left pointers to artifacts, backups, docs, policies, and state.

Consequences: A file is readable on its own. A pointer for more context is removed or replaced with the short fact. The design-docs policy no longer keeps a source pointer.

## 2026-10-29: Knowledge repair is autonomous with a safety abort

The repair asks no question. It removes defined garbage and duplicates, preserves ambiguous content, backs up, verifies, runs an independent review, replaces only after an approved verdict, and reports. An incomplete manifest leaves the file unchanged. A dry run stops after the manifest.

Context: The approval questions made a live repair slow and intrusive.

Consequences: The repair is deterministic and reportable. An ambiguous item is preserved. An unsafe or unapproved file is not replaced.

## 2026-10-29: Sensitive names are scoped by store

Project knowledge may keep identifying names. Global knowledge removes them. Raw secrets are banned in both. An identifying name means a person, client, employer, or customer; a technology vendor or product name is content.

Context: The earlier ban treated both stores the same, but the user needs project names in project knowledge.

Consequences: The global store stays portable. The project store keeps its context. A tracked project file follows the commit guardrail. Vendor names stay.

## 2026-10-29: v5.4.1 is a patch release

v5.4.1 is a patch release for the v5.4.0 repair behavior. It covers the size limits, no split, self-standing files, autonomous repair, sensitive scope, corpus updates, docs, ADRs, and tests. The release documentation lives in the feature branch. The tag and GitHub Release follow the merge.

Context: v5.4.0 shipped the bad repair behavior and the correction is urgent.

Consequences: The announcement and release-practices entry describe the new behavior. Users run the repair once on their own stores.

## 2026-10-29: v5.4.1 supersedes the line and split decisions

The v5.4.1 standard supersedes the v5.4.0 100-line decision, the one-lesson decision, the split decision, the long-analysis move decision, the approval-gated repair decision, the header decision, the checkpoint 100-line decision, the 2026-10-06 split decision, and the 2026-10-15 one-line design-doc source-pointer decision.

Context: The old decisions conflict with the new size, self-standing, and no-split rules.

Consequences: The decision store has one self-contained supersession entry. The old entries stay as history.

## 2026-10-29: The repair trigger is the approval

The explicit `repair knowledge files` trigger authorizes the repair's merges, trims, restructures, backups, and removals. The repair asks no further question.

Context: The common policy requires approval for side effects and restructures, and the user wants no questions inside the repair.

Consequences: The trigger is the consent. The repair documents the result. A tracked file still follows the commit guardrail.

## 2026-10-31: Work items have a terminal state and a bound close sequence

A work item is complete only when the ticket is closed with the plan attached, the checkpoint is written, the branch is merged and deleted, the trunk is pushed, and the release is tagged and published when the work carries a release. Every plan carries a `## Close Sequence` section that binds each close action to its repo, branch, base ref, artifact, and evidence. A plan whose last action is an approval request is incomplete.

Context: a plan ended at "request merge approval", passed six review rounds, and never committed, closed, or checked in.

Consequences: The procedure owns the order, and the plan owns the addresses. Plan review checks the binding.

## 2026-10-31: Feature-branch approval covers commits and pushes

Approval of a feature branch authorizes local commits and pushes on that branch. Trunk merge, tags, releases, and external system writes need separate approval.

Context: the protocol never said whether branch approval covered git writes, and a session stopped at "verified" because committing looked unapproved.

Consequences: The unblocked close actions run without another approval round. The protected-branch and external-system gates remain.

## 2026-10-31: AI state lives only under the project root ai/

AI state and checkpoints live under the project root `ai/` directory, whether or not it is version controlled. A secondary repository never holds a checkpoint. When `ai/` is tracked, the checkpoint commit goes on the project root repo's branch.

Context: a multi-repo work item made "checkpoint on the branch" ambiguous.

Consequences: One state location. Secondary repos carry only their own changes.

## 2026-10-31: Reviews check procedural completeness on plans and close claims

The code-review policy gains a procedural-completeness dimension. It applies only when the reviewed artifact is a plan or a work-item close claim. It checks the close-sequence binding and the terminal gate. A missing, unowned, or unverified close action is a Major finding.

Context: reviews checked acceptance criteria and design, and a plan missing every close action passed.

Consequences: A missing close step fails at plan review, not at merge time.

## 2026-10-31: Planning does not open a feature branch

File and analyze the issue in `open/`. Write and review the plan with no branch and no commits. Open the feature branch only when the user asks to implement the plan. This supersedes the planning half of the 2026-10-12 "Open the branch before editing" decision. The old entry stays as history.

Context: the protocol opened the branch before the plan, so a planning-only request changed the repository state.

Consequences: Planning is read-mostly and branch-free. The plan file is an untracked working artifact until implementation.

## 2026-10-31: Implementation opens the branch and moves the ticket

The explicit implement request opens the feature branch and moves the ticket from `open/` to `in-progress/`. The plan file joins the branch at that point.

Context: "start work" was ambiguous and fired at planning time.

Consequences: The branch boundary is the planning and implementation boundary. The one-branch and one-squash decision applies from implementation onward.

## 2026-10-31: The branch-before-edit rule exempts planning artifacts

Code and configuration changes require the feature branch. The plan file and the ticket status or comment are exempt while the ticket is in `open/`.

Context: the 2026-10-12 rule treated every file change as implementation work.

Consequences: Planning runs on the trunk working tree without committing. The exemption is narrow.

## 2026-11-03: Policy references resolve from the Global AI Policies Directory

A policy file is named without a directory and resolved from the **Global AI Policies Directory**, so no protocol file hardcodes a protocol-tree path. Five procedure steps named `ai/policies/ai-policy-<name>.md`, which is the Project policies directory in a user project and does not hold the distribution tree. The resolution rule is stated once in TIER CONFIGURATION and mirrored in the common policy. The meta policy states once that its `support-files/` and `design-docs/protocol-decisions.md` paths resolve from the **Global AI Workflow Directory** and exist only in the protocol repository. The reference test gains a path-conformance check. User-facing docs keep their clone-layout literals and are verified, not rewritten.

Context: the configuration anchors already existed at the top of `AGENTS.md`, and five steps bypassed them. The 2026-06-19 single-source rule forbids duplicating an anchor path inline.

Consequences: one rule governs every policy load. A reintroduced hardcoded path fails the reference test. A meta-policy reader sees the repository boundary once instead of at every maintainer path.

## 2026-11-03: Work-item delivery lives in two procedures, with merge modes

`PROCEDURE MANAGE-ISSUES` owns ticket actions and planning, and ends at the step the user asked for. `PROCEDURE IMPLEMENT-PLAN` owns delivery from an approved plan to a merged release. The delivery order is stated only in `AGENTS.md`; the common policy keeps invariants, and the issue template, workflow guide, README, and collaboration doc point to the procedures. A new `## Merge Policy` setting chooses `direct`, `pr`, or `auto`; `auto` behaves as direct and falls back to a PR when a direct push is rejected, and no CLI is required. A ticket is a local file or an external issue by reference. A local ticket closes in the branch commit; an external ticket closes when the merge lands. Branches may carry several commits; trunk receives one squash commit. The reference test gains an order-drift guard. This supersedes the order and tracker parts of the 2026-10-31 entries, the merge-sequence parts of 2026-10-12, the one-branch-commit and external-close parts of 2026-10-28, and the step-name set of 2026-10-06.

Context: the order was written in five places and drifted; filing cascaded into planning; "external" conflated a tracker with a PR/MR; and the meta policy required per-action approval, so the same work stopped at different points.

Consequences: one order, one approval boundary, and two merge paths. The old entries and the closed tickets `work-item-close-sequence-and-terminal-state`, `issue-management-policy-improvements`, and `post-merge-maintenance-commits-on-master` remain as history.

## 2026-11-07: Load context reports workflow-clone freshness

PROCEDURE LOAD-CONTEXT gains a read-only STEP-WORKFLOW-VERSION-CHECK after STEP-CUSTOMIZATION-DISCOVERY, and STEP-PROOF-OF-LOAD reports ITEM WORKFLOW-VERSION. The check compares local HEAD with the remote HEAD of the clone resolved from the **Global AI Workflow Directory** anchor. It never fetches, pulls, or writes a file; it disables credential helpers for the call, captures stderr only to choose a fixed reason and never emits it, and caps the remote call at about three seconds. It compares full 40-character SHAs and shortens them only for display. Behind reports the pull command and does not run it. Ahead and diverged are reported as anomalies because users must not modify the workflow clone. Every failure produces one skip line and never blocks the load: missing git, a non-repository path, a subdirectory of another work tree, a shallow clone, a missing origin, an empty remote head, a failed or timed-out call, required authentication, or an unreadable revision. The check trusts the configured origin, including a fork.

Context: a user could run an old clone indefinitely with no signal. The load-context safety barrier forbids a fetch, so the check is limited to a network head query and local ancestry tests.

Consequences: one new step and one report item in `AGENTS.md`, one validator anchor, and no new policy. The check adds at most about three seconds to an offline load and never blocks it.

## 2026-11-08: Policy trigger declarations and the shared namespace

A policy may declare an optional `## Triggers` section immediately after its purpose sentence and before `## Scope`. The section holds one literal phrase per bullet and nothing else: no prose, sub-bullets, comments, fences, or inline markup. Phrases use lowercase ASCII letters, digits, spaces, and hyphens. The list is a normative literal artifact: the meta policy extends its literal-artifact rule so an owning policy may designate its `## Triggers` list as one. A policy without the section is valid and keeps its current loading path. A procedure module requires at least one trigger in the end state. An empty section is invalid everywhere.

Definitions

- A module is a policy or a procedure.
- The effective set is the modules that remain after a same-name project module replaces the global one.
- A shipped trigger is a trigger declared by a module in the global clone.
- Normalization is: lowercase; map every character that is not an ASCII letter or digit to a space; collapse runs of spaces; trim.
- A module name is the policy file stem after `ai-policy-` and `.md`, or the procedure name.
- A name mismatch is a procedure module file stem that disagrees with its H1 procedure name, or a policy file whose name does not follow `ai-policy-<name>.md`.
- A placeholder is the suffix `#N` in a declared phrase; it matches an optional `#` followed by one or more digits, and no other pattern is allowed.
- The intent gate is the Directive versus Inquiry decision that decides whether a matched trigger runs.

Claims

- The phrase list is data, not rules: the owning policy designates it, and the parser reads only the bullets.
- Policies and procedures share one trigger namespace.
- Procedure aliases and policy triggers are the same namespace during the transition.
- A phrase declared by two different modules is a duplicate and is invalid.
- A phrase that is a whole-word substring of another module's phrase is a containment collision and is invalid.
- Close variants and overlapping aliases within one module are allowed and deduplicated; they resolve to the same module.
- The existing aliases `load context` and `load context using AGENTS.md protocol`, `bootstrap` and `bootstrap using AGENTS.md protocol`, `post-compaction recovery` and `run post-compaction recovery procedure`, and `backup ai` and `backup ai state` are intentional same-module variants.
- `update design-docs` and `update design docs` normalize to the same phrase within one module and are deduplicated.
- The parameterized aliases `plan issue #N` and `implement issue #N` use the only placeholder form, `#N`, which matches an optional `#` and one or more digits; it persists in the procedure `## Triggers` after the alias form is removed.
- Active Expertise tokens and module file names are not triggers.
- A same-name project module replaces the global module. Its declared triggers replace the global module's triggers, and the replaced triggers remain reserved and unavailable to a different-name project module.
- A project module with a different name may not use a shipped trigger.
- The initial declarations are `cloud standards`, `data standards`, `database standards`, and `backend standards` on the cloud, data, DBA, and API backend policies.

Context: policies were loaded only through `## Active Expertise` or a procedure that named them, so a user could not reach a domain policy by phrase. Procedures already registered their phrases as `**Aliases**`, and the authoring validator checked uniqueness only inside `AGENTS.md`. One namespace is the only way to keep dispatch deterministic without a precedence table.

Consequences: the meta policy replaces its `## Triggers` reservation with the declaration shape and extends its literal-artifact rule to the trigger bullet list. The authoring validator replaces its hard rejection of `## Triggers` with shape, uniqueness, containment, and normalization checks. Four policy files gain the section. The declaration format does not change when procedure modules and skills arrive.

## 2026-11-08: Trigger index, dispatch, and failure behavior

The trigger index exists only in the AI's working context. It is rebuilt at load context, at post-compaction recovery, at checkpoint re-affirmation, and before dispatch when a module file changed in the session. It is never written to a file, cached, or produced by a runtime script. One named step, `STEP-PROTOCOL-INDEX`, is defined once in the always-on part of `AGENTS.md`, in a shared-steps section before `TIER TRIGGERED-PROCEDURES`. References use plain text or a backtick; only the definition is bold, so the reference test does not count references as definitions.

The index records derived metadata only: type, scope, name, source relative to its anchor, literal and normalized triggers, headings with levels, effective, and conflict. It never contains a procedure step or a policy rule. In the first stage the procedure source is the `**Aliases**` lines in `AGENTS.md`; in the later stage it is the flat procedure store. Discovery covers the global and project policy directories, recursively, including the compliance subdirectory, and the procedure source. Same-path deduplication runs first; a project file with the same module name then replaces the global entry. Hidden entries, `tmp`, archives, and symlinks that escape the directory are skipped. A policy without triggers appears with an empty trigger set. The index creates no directory; the load-context structural audit remains the only directory creator.

Dispatch uses whole-word phrase matching after normalization. A phrase maps to one module. A phrase with the suffix `#N` matches its literal prefix plus an optional `#` and one or more digits. A bare trigger, an imperative, or a polite action question is a Directive and dispatches. A concept question, a statement, a past-tense mention, a hypothetical, or a negation is an Inquiry and does not dispatch; on ambiguity the AI asks before acting. Multiple distinct triggers run once each, in the order they appear in the user's message. A policy trigger loads the policy for the session and never overrides the always-on rules, `AGENTS.md`, the customization file, or an explicit user instruction. A procedure trigger runs the procedure once. An already active policy is reported, not reloaded. `"use policy <name>"` is an explicit instruction; `<name>` is the Active Expertise token, it needs no declared trigger, and it bypasses the Directive versus Inquiry gate but not the always-on rules.

Static violations fail validation before release: malformed or empty block, duplicate across modules, containment across modules, a procedure without triggers, a non-ASCII phrase, a name mismatch, or an invalid policy shape. A non-ASCII phrase reports `invalid trigger block`. At runtime the static violations and the runtime classes are reported and skipped; one bad module never blocks the load and never removes valid modules. A conflicted phrase is refused with its candidates. A module body that cannot be read is reported as not loaded. The AI never edits, renames, deletes, or auto-fixes a module while handling a failure. The proof-of-load reports `ITEM PROTOCOL-INDEX` with module counts by type and scope, the trigger count, the conflict count, and error counts by class; post-compaction recovery and checkpoint re-affirmation rebuild the index silently.

The fixed error vocabulary is: `invalid trigger block`, `empty trigger block`, `duplicate trigger`, `trigger overlap`, `missing triggers`, `name mismatch`, `invalid policy shape`, `unreadable module`, `trigger collision`, and `unknown policy`. `trigger collision`, `unreadable module`, and `unknown policy` are runtime classes; the rest occur in both layers.

Context: the protocol is prose executed by an AI, so a parser script at runtime would add a deployment dependency and contradict the self-standing design. A written shared step keeps one source and works on every platform.

Consequences: `AGENTS.md` gains a shared step, a dispatch section, and `ITEM PROTOCOL-INDEX`; `validate-protocol.sh` gains anchors; `validate-policy-authoring.sh` remains a dev-time test. The index is not a stored contract, so no parity or cache mechanism is needed.

## 2026-11-08: Procedure modules, session semantics, and staged delivery

Procedure bodies move to `(Global AI Workflow Directory)/ai/procedures/`, one file per procedure, in a later stage. `AGENTS.md` keeps the always-on rules, the router, the shared step, and the dispatch. Policies never hold procedure bodies. No project procedure directory is defined, and a project-level directory is not scanned.

A triggered policy is session-scoped. Nothing about the active set is persisted in `ai/state/`, the customization file, or any new file. Compaction may drop the policy; after compaction the AI states that runtime-triggered policies do not survive and asks for a re-trigger, and it never claims one survived. A procedure runs once per invocation. No unload command exists. Persistence across sessions is an explicit `## Active Expertise` change, with user approval.

Delivery is two sequential stages. The first stage is the policy plugin and a minor release. The second stage is the procedure modules and the thin `AGENTS.md`, and a major release. Skills are a later, separate work item and reuse the same module and declaration model; a change to that model brings its own amendment.

The thin `AGENTS.md` holds no procedure body and no static procedure list. Its target is at most 160 lines, 2,400 words, and 24,900 bytes, with a boot payload at least 60 percent smaller than the 404-line, 8,804-word, 62,263-byte file of 2026-11-08. A migration manifest maps every removed block and rule; no rule is lost. Procedure modules use an H1 `# PROCEDURE <NAME>: ...` title and `## Triggers`. The second stage updates the meta policy's procedure-header rule and adds a size check to `validate-protocol.sh` so the targets cannot drift.

Context: procedure bodies are about 81 percent of `AGENTS.md`, so trigger registration alone would not thin the boot payload.

Consequences: the second stage is a structural change for every user, because the definition home changes and the sync script must run. The `**Aliases**` form is temporary and removed in that stage. The shared step and dispatch section stay in the always-on file and survive the move. The same stage migrates the procedure anchors in `validate-protocol.sh`, teaches `test-protocol-references.sh` to discover `ai/procedures/*.md` and H1 `# PROCEDURE` definitions, and extends `validate-policy-authoring.sh` to check the procedure-module shape.

## 2026-11-08: Trigger model invariants and change rule

Invariants

- INV-001: one declaration format, `## Triggers`, one literal phrase per bullet, no other content, one syntax in the end state.
- INV-002: one shared namespace across modules; a phrase declared by two different modules, or contained in another module's phrase, is invalid; close variants within one module are allowed and deduplicated.
- INV-003: case-insensitive, whitespace, hyphen, and punctuation-insensitive whole-word phrase matching; ASCII-only phrases.
- INV-004: policy triggers optional; procedure modules require at least one; empty sections invalid.
- INV-005: one shared index step, defined once in `AGENTS.md`, referenced by load, recovery, and checkpoint; no restated scan logic.
- INV-006: the index is ephemeral; no file or cache; one read-only helper may produce it; the helper is not a cache or a state file; the full authoring validator remains dev-time.
- INV-007: dispatch is deterministic candidate detection plus the Directive versus Inquiry gate; ambiguity asks; multiple distinct triggers run in order; no module twice.
- INV-008: static violations fail validation; runtime violations are reported and skipped; one fixed error vocabulary.
- INV-009: the index holds type, scope, name, source, literal and normalized triggers, headings, effective, and conflict, and the summary carries the index source; no body text.
- INV-010: procedure bodies live only in `(Global AI Workflow Directory)/ai/procedures/`; policies never hold procedures; no project procedure directory.
- INV-011: global and project policies with same-path deduplication; recursive policies, flat procedures; hidden, archive, and escaping-symlink entries skipped; the index creates no directory.
- INV-012: a same-name project module replaces the global one and its triggers; replaced global triggers stay reserved; a different-name trigger collision is invalid.
- INV-013: a triggered policy is session-scoped; nothing persisted; compaction drops it and the AI says so; procedures run once; no unload command.
- INV-014: the thin `AGENTS.md` holds no procedure bodies and no static procedure list; the size and boot-payload targets hold and are checked by the validator.
- INV-015: two sequential stages, the first minor and the second major; skills are separate and reuse the model.
- INV-016: the only pattern syntax is the declared suffix `#N`, which matches an optional `#` and one or more digits; no other placeholder or wildcard is allowed; it applies to the alias transition and persists in procedure triggers after the alias form is removed.

Change rule

- Allowed without an amendment: wording, examples, non-normative ordering, and bug fixes that preserve behavior.
- Requires an amendment: any invariant change, a new module type, a new syntax, a scope change, a lifecycle change, or a failure-behavior change.
- Requires a release note: any user-visible change.
- Requires the same change: every validator, test, or fixture that encodes the invariant.
- Forbidden: reinterpreting an invariant in a plan without amending this record.

Context: the model must stay stable across the policy plugin, the procedure modules, and the later skills work. Without a frozen contract, the same behavior would be re-decided in each stage.

Consequences: the validators and the reference test encode the machine-checkable invariants. The Directive versus Inquiry gate is covered by the manual matrix in the first stage. Every plan for this model references invariant IDs instead of restating the criteria.

## 2026-11-09: INV-016 amendment for procedure triggers

INV-016 is amended: the trailing `#N` placeholder persists in procedure `## Triggers` after the `**Aliases**` form is removed. It remains the only pattern syntax and matches an optional `#` and one or more digits. The parameterized commands `plan issue #N` and `implement issue #N` use it.

Context: Stage 2 moves the procedure bodies to modules and replaces aliases with `## Triggers`. Dropping `#N` would break the two parameterized commands.

Consequences: the procedure-module trigger shape allows the suffix; policy triggers still forbid placeholders; the shared step and the meta policy name procedure triggers rather than aliases.

## 2026-11-09: Load-context boot discovery is targeted, bounded, and OS-agnostic

Load context lists only the boot roots and never scans the whole project `ai/` tree. A canonical Boot Scan Exclusions rule in the read-first-rules tier keeps secrets, artifacts, code-review reports, notes, pending items, plans, closed issues, `.git`, archives, and backups out of every boot scan and index; secrets and backups are never listed. The discovery output is bounded at 16 KB per boot phase; when a root would exceed it, the procedure prints the counts and queries the remainder on demand. The latest daily checkpoint is read once, and the proof reuses that read. The compact proof reports one line per item, counts only, and expands a failing item.

The instruction states the outcome, constraints, and expected output first and presents a standard Linux Bash example; the GNU, BSD, and `pwsh` forms are examples. Any OS, shell, or default terminal uses equivalent standard tools, reports the command used and any deviation, and stops only when no compliant tool exists. The runtime module index is built inline with standard tools; `validate-policy-authoring.sh --index` is a Protocol Developer Mode test oracle, not a runtime dependency. The authoring validator's trigger checks, the reference test, the boot fixture, and the golden fixtures pin the behavior.

There is no wall-time baseline. Acceptance is structural: no whole-tree scan, the exclusion canary, the 16 KB bound, the single checkpoint read, the compact proof, and one index call. Windows and macOS runtime verification is not claimed in this release; the instruction is the only assurance there. macOS is supported by instruction; Windows, if used, requires `pwsh` 7+ and never Windows PowerShell 5.x. The change ships in v6.1.0.

Context: the v5.7.0 load context was slow because the whole tree was scanned and the output could spill; issue #4 documented the cost. The protocol is prose executed by an AI, so the index must remain ephemeral and the instruction must adapt to the environment.

Consequences: `AGENTS.md` gains the Boot Scan Exclusions section and the OS-sensitive wording; `load-context.md` scopes discovery, tunes the checkpoint read, and compacts the proof; the authoring validator gains the developer `--index` oracle; the boot fixture and the index cases pin the contract; the release notes state the unverified paths.

## 2026-11-09: Knowledge stores use topic files, a 50-file review threshold, evidence deletion, retirement, and a lookup rule

Knowledge files use task-based names of six or fewer hyphen-separated segments, with the limit defined once in the knowledge standards; the generic Verbose File Naming rule defers for knowledge files. A file splits only by task topic, never by ticket, incident, date, phase, or environment; a file under 3,000 bytes merges into its nearest topic file; a checklist stays one file. Each store uses a 50-file review threshold: the checkpoint reports the count, recommends a repair at 50 or more, and the repair reduces the count and reports a remaining overage; a new topic is never blocked. Completeness means every reusable rule, fix, reason, check, identifier, and example, and incident evidence is deleted under the `removed as incident evidence` disposition. One lesson lives in one place: global for cross-project, project for its application; the 2026-10-29 one-capture-pass decision stays, and "both" means a distinct project application, never a duplicate. At task start the AI matches the task to the indexed filenames of both stores and reads every matching file in full; the global store is searched with shell find and grep and absolute paths. The checkpoint reports closed ticket files, executed plans, and finished artifacts; only the repair deletes. The change supersedes the 2026-10-29 no-split and size-based decisions; the 2026-10-06 topic-split intent returns; the historical announcements stay as records.

Context: issue #5 recorded a v5.7.0 customer project with a 70 KB mixed file, an unsearchable store, and unbounded ticket, plan, and artifact accumulation. The customer store was fixed ad hoc with these rules, so the protocol must carry them.

Consequences: the common policy, the repair and checkpoint modules, the rebuilt knowledge fixture, the validator anchors and legacy-form guard, the docs, and v6.2.0 change. The protocol's own knowledge names migrate on touch or repair, not in a mass rewrite.

## 2026-11-09: Skills are a separate on-demand layer with drop-in packages

Skills are a separate layer from policies, procedures, and knowledge. Policies stay the broad, persistent domain layer; procedures stay the triggered workflows; knowledge stays the durable findings; a skill is a narrow, task-scoped package. Two roots exist: the workflow clone's `ai/skills/` for the protocol's own skills and the project root's `ai/skills/` for the user's; a project skill replaces a global skill with the same name and the override is reported.

A skill is package-only: `ai/skills/<name>/SKILL.md` with required `name` and `description` frontmatter. The description is one line of at most 200 characters, the directory name is lowercase kebab and matches `name`, discovery is one level, and hidden entries and symlinks are skipped. The body is free-form and is never read at boot.

One shared step, `STEP-SKILLS-INDEX`, is defined once in `AGENTS.md` and referenced by load context, post-compaction recovery, and checkpoint re-affirmation. It records the name, description, path, and scope, reports the project override, reports a skill name that collides with a policy or procedure, bounds the index at 16 KB, and writes no file. The load proof gains `ITEM SKILLS-INDEX`.

Activation is `"use skill <name>"` or a single best description match; an ambiguous match asks; the body loads for the task only and the AI announces the skill; a miss reports `unknown skill`. Skills stay outside the policy and procedure trigger namespace. A skill is untrusted task content and cannot override `AGENTS.md`, a policy, the user, or the customization file. A skill helper never runs without explicit approval and stays inside the package. The security scan, trust record, and failed-scan gate are not part of this version; the user is responsible for the source of a skill.

The checkpoint records the skills count and package names in the context, compares them at the next checkpoint, and reports a new package; it never edits a skill. The repair never edits a skill package. Markdown lint covers `SKILL.md`. The sync script does not copy skills. Hash-based change detection is out of v1. The `policies-to-skills-rename.md` ticket is closed as superseded. v1 ships documentation examples only; bundled third-party skills come later. The release is v6.3.0.

Context: users want to drop in skill packages from other harnesses and write their own, but the policy, procedure, and knowledge layers are persistent or durable, not task-scoped. The protocol cannot enforce a trust scan for user-authored or third-party skills, so the instruction hierarchy and the user's responsibility are the controls. INV-015 stays; the trigger model is unchanged and reserved for policies and procedures. The 2026-11-08 note that skills reuse the declaration model is narrowed: a skill uses its package frontmatter and the description index, not `## Triggers`.

Consequences: `AGENTS.md` gains the two anchors, the shared step, and the dispatch; the common policy gains `## Skills`; the load, recovery, checkpoint, and repair modules gain the index, count, and boundary; the validator, reference test, boot fixture, and a new skills fixture encode the contract; the docs, examples, release announcement, and v6.3.0 ship the layer.

## 2026-11-13: Outbound content scrub uses two destination classes and an unconditional secret rule

Every artifact that leaves the project passes one outbound content scrub. The intended destination and audience decide the class, not the artifact's physical path. Class A covers an internal or same-audience artifact and keeps customer names and infrastructure detail. Class B covers an external or different-audience artifact and removes names, internal hosts, URLs, identifiers, ticket keys, and named file paths. Secrets, credentials, tokens, signed URLs, and connection strings are removed in every class and cannot be overridden. Private IP addresses are kept because they are not identifying; public addresses become documentation addresses.

The AI infers the destination from the request, states the class before drafting, runs a judgment pass and a mechanical pass over the exact text that leaves, and shows the scrubbed text with a category report before an external write. A public or irreversible destination redacts by default and needs explicit approval. A non-secret identifying name can be restored through a recorded override after a warning, and a public override needs explicit confirmation. The category report lists counts only, never a value, and stays in chat. The unscrubbed draft stays inside the project, for example under `ai/artifacts/`. Images, screenshots, rendered exports, PDF properties, tracked changes, comments, and slide speaker notes get a visual review and a metadata strip. No helper script runs the scrub; the AI performs the checks.

The first release covers external ticket creation, plan-entry comments, close or reopen comments, PR/MR titles and bodies, and release notes. Report sharing, presentation decks, handoffs, and design-document sharing reference the same contract and get their own steps later. The dev-time test suite moves to the project-root `tests/` directory before the scrub fixture lands, so `support-files/` stays thin.

Context: issue #7 recorded a public upstream issue that had to be scrubbed by hand, and the same risk applies to reports, presentations, and handoffs. A path-based classification was rejected because a draft can sit inside the project and still be destined outside, and because a same-customer email may legitimately need the customer name and infrastructure detail. The user asked for no scrub helper script and for chat-only reporting.

Consequences: `ai-policy-common.md` gains `## Outbound Content Scrub`, the Non-Negotiables item and the guardrail bullet point to it, `PROCEDURE MANAGE-ISSUES` splits the ticket step into draft, scrub, and post and applies the scrub to external comments, `PROCEDURE IMPLEMENT-PLAN` references the same step for PR/MR and release text, the validator anchors and the new `tests/test-outbound-content-scrub.sh` fixture pin the contract, the user-facing docs and the global settings and customization templates describe the two classes and the optional names list, and the release is v6.4.0.

## 2026-11-13: Handoffs use a dedicated policy, a creation review, and a single-writer-safe autonomy

The handoff contract moves to `ai-policy-handoff.md`. It owns the Valid Handoff definition, the ordered template, the creation review, the authorization, the lifecycle, and the conditional autonomy. The common policy keeps a one-line pointer in A2A item 4 and a one-line exception pointer in the branch-gating rule. The handoff policy is not in `## Active Expertise` and is loaded explicitly by `CREATE-HANDOFF` and the receiver start phrases; `LOAD-CONTEXT` does not auto-load it; `AGENTS.md` is unchanged.

A new `CREATE-HANDOFF` procedure with the `create handoff` and `create a handoff` triggers drafts under `ai/artifacts/handoffs/<handoff-slug>/`, runs a peer review on the draft, and writes the final handoff to `ai/shared/handoffs/<handoff-slug>.md` only after APPROVED. A receiver may merge the branch under the handoff authorization when the review, the Verification, and the conditional autonomy conditions pass. The receiver never writes the three state files. The original orchestrator records the board and the handoff at the next checkpoint, then deletes the handoff.

The fence-aware validator fix is a prerequisite: the authoring validator now ignores heading-like lines inside fenced code blocks for the index, the domain sections, the title and scope checks, the procedure first section, and the trigger-block next heading. The change also corrects the existing index pollution from the fenced design-doc, review-report, and customization examples in three policies.

Context: issue #6 recorded a real handoff that had to be invented, and the existing rules covered only a Verification section. A path-based or a common-policy-only design was rejected to thin the always-on common policy. The split keeps the always-on refusal pointer in the common policy while moving the rarely used template and lifecycle to a domain policy.

Consequences: `ai-policy-handoff.md` is the 19th policy; `CREATE-HANDOFF` is the 14th procedure; the common policy shrinks; `RUN-PEER-REVIEW` gains a handoff scope; `WRITE-CHECKPOINT` deletes a consumed handoff; the collaboration docs and the runbook use the procedure; the validator anchors and the handoff fixture pin the contract; the docs and the knowledge counts update; the release is v6.5.0.

## 2026-11-16: Policy loading is a declared, checked contract

A policy may declare one load path in an optional `## Loading` section. The four modes are `boot`, `trigger`, `procedure`, and `expertise`. A trigger-mode policy carries at least one `## Triggers` bullet; every other mode forbids triggers. A procedure-mode policy names the procedure file stem in `Load in:`; no other mode carries it. `## Loading` sits after `## Triggers`, or after the purpose when there is no Triggers section, and before `## Scope`. An absent section keeps the legacy load, so no existing policy is converted. `Auto-load` is dropped because it had no defined runtime behavior; boot and procedure cover the real cases. The handoff policy's prose `## Loading` heading is renamed `## Load Behavior` to free the reserved name.

Context: the plugin extraction moves task rules out of the always-loaded common policy. Loading was prose, so a moved rule could silently lose its load path. This contract is the prerequisite for that program, and it needed a grammar the validator and a test can check.

Consequences: `ai-policy-meta.md` gains `### Loading Declarations`; `validate-policy-authoring.sh` enforces the section and excludes it from the domain-section count; `--index` prints the mode and the project-or-global scope; `validate-protocol.sh` scans the policy directory with a floor of 19; `tests/test-policy-load-paths.sh`, `tests/test-policy-shape.sh`, and `tests/run-all.sh` pin the contract; specs under `design-docs/specs/` are exempt from the design-document rules; the docs, slides, custom-policy howto, and verification toolchain note the contract. The declaration governs the global loading paths that already exist, so the extraction program adds no loader unit; a project policy keeps the legacy boot load.

## 2026-11-16: The common policy never names a policy file

The common policy is the invariant layer. Outside the canonical state-file header literal, it names no policy file, in a path or a bare name, and its `## References` lists only `AGENTS.md` and the procedure layer. A plug-in may reference the common policy; the reverse is forbidden. The handoff refusal stays generic in the common policy, and the handoff contract owns the definition and the authorization. The title is `# AI Policy: Common Guardrails`, and the validator no longer accepts the legacy `# AI Assistant Policy:` title.

Context: the plugin extraction moves task rules into policy files that load on their own path. A per-policy reference in the always-loaded common policy would keep every plug-in name in the boot payload and couple the invariant layer to every extraction.

Consequences: the common policy drops six references and gains the new title; the handoff policy drops the common-pointer line; `tests/test-common-boundary.sh` pins the title, the Reference whitelist, and the no-policy-name rule; the validator drops the legacy title exemption; the validation-system doc, the verification toolchain, the howto, and the slides note the one-way boundary.

## 2026-11-16: The outbound content scrub is the first extracted plug-in

The outbound content scrub rules move from the common policy to `ai-policy-outbound-content-scrub.md`, the pilot of the plugin-extraction program. The common policy keeps the `## Outbound Content Scrub` heading and one generic invariant, so the protocol anchor and the three procedure pointers stay valid. The plug-in owns the destination classes, the always-remove and keep lists, detection, placeholders, approval, override, non-text artifacts, and procedure use. It declares `Mode: trigger` with the trigger `outbound content scrub`, and MANAGE-ISSUES, IMPLEMENT-PLAN, and CREATE-HANDOFF load it explicitly. A declaration states the self-declared path, not an exclusive one; a procedure may load a policy explicitly.

Context: the pilot proves the extraction pattern on a 64-line section with three procedure consumers. Keeping the heading in common avoids a validator change while the rules move, and the trigger gives the policy a self-declared path for manual use.

Consequences: the common policy shrinks by about 60 lines; `ai-policy-outbound-content-scrub.md` is the 20th policy and the validator floor rises to 20; the scrub fixture moves its rule anchors to the plug-in and adds the trigger, loading, invariant, and procedure-load checks; the procedures load the plug-in; the meta policy, the loading spec, and the howto record the procedure-load clarification; the docs update; the program release still waits for all units.

## 2026-11-16: The knowledge protocols and file standards are a trigger-loaded plug-in

The global and project knowledge protocols, the ticket file scope, the file standards, the lookup, the retirement, the header literal, and the repair conservation contract move to `ai-policy-knowledge.md`. The common policy keeps a `## Knowledge Invariant`: read the Global AI Settings Directory in full at boot, index both knowledge stores at boot, read a file in full on demand, and treat the knowledge contract as the owner of the standards. The plug-in declares `Mode: trigger` with `knowledge file standards`, and LOAD-CONTEXT, WRITE-CHECKPOINT, and REPAIR-KNOWLEDGE-FILES load it explicitly.

Context: the settings full-load rule has to be available before the knowledge index step, so it stays in the common invariant. The index step runs at every boot and loads the plug-in, so this unit improves modularity and the one-way boundary rather than shrinking the boot payload.

Consequences: `ai-policy-knowledge.md` is the 21st policy and the validator floor rises to 21; the validator anchors and the legacy-phrase guard move to the new policy; the knowledge fixture moves its anchors and checks the common invariant, the trigger, the loading mode, and the three procedure loads; the validation doc and the verification-toolchain note update.

## 2026-11-16: The issue management protocol is a trigger-loaded plug-in

The ticket storage, fields, content, plan, and work-item invariants move to `ai-policy-issue-management.md`. The common policy keeps `## Issue Invariant`: one unit of work is one ticket, and the issue contract owns the rules. The plug-in declares `Mode: trigger` with `issue standards` and `ticket standards`, and MANAGE-ISSUES and IMPLEMENT-PLAN load it. The load-context template creation loads the plug-in only when the template is missing.

Context: the issue rules are used by two procedures and by the boot-time template check, so the template path loads the plug-in conditionally rather than at every boot.

Consequences: `ai-policy-issue-management.md` is the 22nd policy and the validator floor rises to 22; the common policy shrinks by about 84 lines; `tests/test-issue-policy.sh` pins the invariant, both triggers, the mode, the template instruction, and the two procedure loads; the validation doc and the verification-toolchain note update.

## 2026-11-16: The design documentation standards merge into the design-docs policy

The common policy's design documentation standards merge into the existing `ai-policy-design-docs.md`. The policy already owns document types, per-type skeletons, naming, location and migration, extraction, conciseness, the ledger update rule, and the prohibited list; the merge adds the document chain, requirement gathering, proportional depth, layering, the session-start artifact check, the unique-ID rule, the ledger status values and format, the supplementary documents, the update discipline, and the plans-live-under-`ai/` rule. The policy gains a purpose sentence and `Mode: procedure` with `Load in: update-design-docs`. The common policy keeps a `## Design Invariant`, and the Pre-Work Gate points at the contract without naming a policy file.

Context: the design policy was written from the common standards, so this is a dedup merge, not a move. The Pre-Work Gate lives in the common policy, which may not name a policy file; the MANAGE-ISSUES and IMPLEMENT-PLAN procedures load the policy for planning and pre-work.

Consequences: the common policy shrinks by about 114 lines; the policy count stays 22; `tests/test-design-docs-policy.sh` pins the invariant, the loading, the merged rules, and the loads; the validation doc and the verification-toolchain note update.

## 2026-11-16: The thinking modes are a trigger-loaded plug-in

The grilling and brainstorming modes move to `ai-policy-thinking-modes.md`. The common policy keeps `## Thinking Modes`: reach shared understanding before implementation, and use the thinking-modes contract for convergent grilling and divergent brainstorming. The plug-in declares `Mode: trigger` with `grill me` and `brainstorm`, and MANAGE-ISSUES planning and IMPLEMENT-PLAN preflight load it.

Context: the user triggers the modes by phrase, but the Pre-Work Gate also runs the convergence method without a user trigger, so the two procedures load the policy. The common policy may not name a policy file, so the gate points at the contract.

Consequences: `ai-policy-thinking-modes.md` is the 23rd policy and the validator floor rises to 23; the common policy shrinks by about 20 lines; `tests/test-thinking-modes-policy.sh` pins the invariant, both triggers, the mode, the moved sections, the gate pointer, and the two procedure loads; the validation doc and the verification-toolchain note update.

## 2026-11-16: The Linux legacy policy is rewritten and declares its expertise loading

`ai-policy-linux-system-admin.md` is rewritten to the authoring standard without changing its rules, and it gains `Mode: expertise`, which matches its Active Expertise and by-name loading. The rule-coverage matrix maps all 30 rules. `tests/test-linux-policy.sh` pins the loading and the key anchors; the prose and coverage are peer-reviewed.

Context: the five legacy domain policies are structurally valid but not prose-rewritten. The program's legacy phase rewrites one policy per child, starting with Linux. The rewrite is editorial; the loading declaration makes the existing path explicit.

Consequences: the policy is shorter and uniform; the index reports `mode=expertise`; the fixture is in the suite; the policy count and triggers do not change; the remaining four legacy children follow the same pattern.

## 2026-11-16: The accounting legacy policy is rewritten and declares its expertise loading

`ai-policy-accounting.md` is rewritten to the authoring standard without changing its rules, and it gains `Mode: expertise`, which matches its Active Expertise and by-name loading. The suggested assistant prompt becomes a non-normative fenced example under `## Examples`, the authoring standard's shape for an example. The rule-coverage matrix maps all 21 rules. `tests/test-accounting-policy.sh` pins the loading, the key anchors, the example rule, and the index mode; the prose and coverage are peer-reviewed.

Context: the legacy phase rewrites the five legacy domain policies one per child. Accounting is the second, after Linux.

Consequences: the policy is shorter and uniform; the index reports `mode=expertise`; the fixture is in the suite; the policy count and triggers do not change; career, Windows, and academic follow the same pattern.

## 2026-11-16: The career coaching legacy policy is rewritten and declares its expertise loading

`ai-policy-career-coaching.md` is rewritten to the authoring standard without changing its rules, and it gains `Mode: expertise`, which matches its Active Expertise and by-name loading. The sample customization and the three suggested prompts merge into one non-normative `## Examples` section with the text preserved verbatim, the authoring standard's shape for examples. The rule-coverage matrix maps all 28 rules. `tests/test-career-policy.sh` pins the loading, the hybrid role, the key anchors, and the example rule; the prose and coverage are peer-reviewed.

Context: the legacy phase rewrites the five legacy domain policies one per child. Career coaching is the third, after Linux and accounting, and keeps the single `career-coaching` expertise token recorded on 2026-07-25.

Consequences: the policy is shorter and uniform; the index reports `mode=expertise`; the fixture is in the suite; the policy count and triggers do not change; Windows and academic follow the same pattern.

## 2026-11-16: The Windows system administration legacy policy is rewritten and declares its expertise loading

`ai-policy-windows-system-admin.md` is rewritten to the authoring standard without changing its rules, and it gains `Mode: expertise`, which matches its Active Expertise and by-name loading. The rule-coverage matrix maps all 71 rules. `tests/test-windows-policy.sh` pins the loading, the framework anchors, the PowerShell safety and testing anchors, the identity and hardening anchors, and the index mode; the prose and coverage are peer-reviewed.

Context: the legacy phase rewrites the five legacy domain policies one per child. Windows is the fourth, after Linux, accounting, and career; it is the largest legacy policy.

Consequences: the policy is shorter and uniform; the index reports `mode=expertise`; the fixture is in the suite; the policy count and triggers do not change; academic is the last legacy child.

## 2026-11-16: The academic research legacy policy is rewritten and declares its expertise loading

`ai-policy-academic-researcher.md` is rewritten to the authoring standard without changing its rules, and it gains `Mode: expertise`, which matches its Active Expertise and by-name loading. The nine research-process stages flatten from nested bullets into one heading per stage with flat bullets, the AI-disclosure example becomes a non-normative fenced block, and the changelog appendix is removed because it carries no directive. The rule-coverage matrix maps all 209 rules. `tests/test-academic-policy.sh` pins the loading, the section map, the framework and integrity anchors, the nine stages, the three supervision checkpoints, and the index mode; the prose and coverage are peer-reviewed.

Context: the legacy phase rewrites the five legacy domain policies one per child. Academic research is the fifth and last, after Linux, accounting, career, and Windows.

Consequences: the policy is shorter and uniform; the index reports `mode=expertise`; the fixture is in the suite; the policy count and triggers do not change; the five legacy children are complete, and the program release still waits for the coding-baseline unit and the live test.

## 2026-11-16: The universal engineering and testing standards stay in the common policy

The common policy keeps its `## Universal Testing Standards`, `## Universal Engineering Standards`, and `### Git Configuration` sections, and the coding-baseline extraction unit is dropped from the plugin-extraction program. The coding baseline remains opt-in through `## Active Expertise` or by name.

Context: the program's unit assumed the 45 lines were movable code rules. Most of them are delivery and operational rules, including Trunk-Based Development, SemVer, Conventional Commits, Git conventions, and the Git Configuration template, and they apply to all work, including documentation and releases; the protocol repository relies on them with the coding baseline inactive. The TDD rule is referenced by the api-backend, web-frontend, and mobile-apps policies as common-owned, and those policies load on paths where the coding baseline is not active. The Git Configuration template is used by the bootstrap offer. Making the coding baseline mandatory would add its 10.2 KB to every session and end the opt-in model.

Consequences: the common policy keeps about 45 lines and 4.3 KB, of which about 15 lines are pure code rules. The program ships without this unit, the investigation ticket closes, and the opt-in model stands. The decision would be revisited only if code sessions dominate the workload, the boot budget tolerates the full code policy, the team wants enforced code standards, and the domain policy references are rewired.

## 2026-11-18: Twelve policies declare their loading path and the common policy is exempt

`api-backend`, `cloud`, `data`, and `dba` declare `Mode: trigger` because they already carry triggers. `code-review`, `codebase-examination`, and `handoff` declare `Mode: procedure` with `Load in:` naming `run-peer-review`, `examine-codebase`, and `create-handoff`. `coding-baseline`, `mobile-apps`, `observability`, `web-frontend`, and `meta` declare `Mode: expertise`, which matches their Active Expertise and by-name loading. `ai-policy-common.md` stays undeclared because `STEP-WORKFLOW-ACCESS` loads it explicitly before any policy scan, and no boot scan exists, so no declared mode would be accurate.

Context: the AGENTS.md audit found 13 of 23 policies without a declaration, and the index reported `legacy` for each, which hid the real path. The loading contract already supports the four modes, and the validator and load-path fixture already check them.

Consequences: the index reports the real mode for 22 of 23 policies; the common policy keeps a recorded exemption; the policy count and the trigger count do not change; `tests/test-policy-load-paths.sh` moves the legacy case to the common policy and pins trigger, procedure, and expertise modes on `cloud`, `code-review`, and `web-frontend`; the release is v6.6.2.

## 2026-11-18: The common policy becomes rules-only and keeps its rationale in the ADR ledger

The common policy is rewritten to the authoring prose shape: one sentence per bullet, one action per sentence, no rationale in a rule, and no prose rule sections. The canonical state-file headers stay byte-identical, and no rule changes. The reasons that left the policy are retained here.

Context:

- The file carried 90 multi-sentence rules, 16 rationale bullets, 6 banned modal words, and 8 prose sections after the plugin split.
- The Non-Negotiables are the most costly rules to break and are active at boot, load, recovery, and mid-work.
- Goodhart's Law: a bare metric becomes a target, and stronger models game it more.
- SOLID is non-negotiable for maintainable, testable systems.
- YAGNI: speculative generality adds complexity without proven value.
- Trunk-based development enables continuous integration and reduces merge conflicts.
- Conventional Commits enables changelogs and semantic version bumps.
- Verbose names aid the JIT lookup, while code is navigated by structure and imports, so verbose names break imports and routing.
- AI text is too perfect, polite, and generic, so the Humanized Output rules make the output sound human.
- Em dashes are an AI tell; negative parallelisms sound like disproving a misconception; the rule of three adds noise; promotional language, hedging, vague attributions, faux analysis, list-bombing, and exhaustive caveats weaken the text.
- A human git name is acceptable and a tool name is not.
- A plausible-sounding flag is worse than no command, and flags differ across tools and versions.
- A low-risk change needs a light pass, and a high-risk or destructive change needs the full treatment.
- Generated-file validation catches syntax, formatting, and common bugs before human review.

Consequences: the policy is 682 lines, 6,934 words, and 44,857 bytes, down 2,335 bytes; every rule is one sentence; the four header hashes match; `tests/test-common-prose-shape.sh` guards the shape and fails on the old file with 132 findings; the release is v6.6.4.

## 2026-11-19: The checkpoint records a discussed idea in next-steps

The checkpoint adds one next-steps line for each potential problem or solution raised in the discussion, even when its scope is not agreed. The checkpoint remains the only state writer, so no mid-session next-steps write is allowed. The line is an open item; the daily checkpoint records a dropped item, and the 5 KB target and delete-on-done keep the backlog bounded.

Context: ideas raised without an agreed scope were lost between conversations, and an earlier proposal to add a policy section was rejected as duplicate and too heavy for a trigger-loaded policy.

Consequences: the checkpoint step gains one sentence; the design-docs policy gains the developer-mode ADR rule; the release is a patch. A session that ends before a checkpoint can still lose an idea, which is the accepted trade-off for the safe state write.

## 2026-11-19: The global user directory and the default shell are configurable

`ai-customization.md` gains `Global User AI Directory` (default `[HOME]/.ai/`) and `Default Shell` (`bash`, `zsh`, `pwsh`, `git-bash`). The global settings directory gains the optional `Default Shell Path`, the native OS path for the named shell. Load context reads the customization first, then the whole settings directory, then runs the first shell command.

Context: the global directory was fixed at `~/.ai/`, and the shell preference was read after the first shell commands. The sync keeps `## Merge Policy`, adds no new keys, and verifies the user directory when present. The bootstrap creates the configured directory. The defaults and the absent keys keep the current behavior.

Consequences: the boot reads the customization and the settings earlier; a shell path that does not match the name, or a missing shell, stops and reports; the validator defaults to `[HOME]/.ai/` and reads the key; the backup quotes every path; GitHub #9 is absorbed; the user-global skills root is a separate ticket.

## 2026-11-19: The global settings get a repair procedure

`repair global settings` consolidates every file in the **Global AI Settings Directory**: canonical keys, `Identity` (`Name`, `Email`) split from `Profile` (`Role`, `Base`, `Certs`), a compact tools list verified on the host, and redacted secrets. It mirrors `repair knowledge files` with a manifest, a dry run, a backup, a candidate, an independent review, and a preserve-rather-than-corrupt rule. The new policy `ai-policy-global-settings.md` owns the keys and the repair rules.

Context: the settings carried six voice subsections, a provenance line, a generic git pointer, and a tools list with prose. The author-identity resolver reads `## Identity` fields `Name` and `Email`, so those names are pinned. `Default Shell Path` keeps its name, and only its section moves to the top level. The sensitive names are never copied into the manifest or the report.

Consequences: the policy count is 24, the procedure count is 15, the trigger count is 50, the test count is 24, and the floor is 24. The repair runs only on the trigger and never at boot or the checkpoint. The release is v6.9.0.

## 2026-11-19: The tool ladder forbids a runtime for file operations

`ai-policy-common.md` `## Tool Selection` forbids Python or another runtime to search, create, append to, or edit a file, and requires the built-in tool. This replaces the conditional bullet that allowed a runtime when a purpose-built edit tool existed.

Context: the AI wrote the checkpoint with `python3` while the `edit` and `write` tools were available, and the conditional wording made the prohibition look optional.

Consequences: the rule is unconditional for a runtime file operation; `tests/test-tool-selection.sh` pins the exact text; the release is v6.9.1.

## 2026-11-19: One read-only index helper and a built-in-first boot

The runtime index is produced by `(Global AI Workflow Directory)/support-files/index-protocol.sh` when bash exists, and by the AI with built-in tools otherwise. The helper calls the existing read-only `validate-policy-authoring.sh --index`; the dev output is the index format. The fallback emits a best-effort index in the same line format, reports `index-source=fallback` and its limits, and the boot continues. There is no v1 contract, no `--runtime` flag, and no byte-level parity. The helper skips every symlink; the plan's "escaping symlink" wording is narrower, and the helper's every-symlink behavior is the record.

INV-006 becomes: the index is ephemeral; no file or cache; one read-only helper may produce it; the helper is not a cache or a state file; the full authoring validator remains dev-time. INV-009 gains the index source and the summary. The boot reads and listings use built-in tools; the only commands are the version check, directory creation, the helper launch, the metadata step, the global listing and search, the backup archive, and the reported git-ignore fallback. Precedence is the always-on safety rules, then the user instruction, then `AGENTS.md` and the common policy, then the customization, then domain policies, then procedure steps. The ladder keeps nine bullets, names the allowed shell reads, and names the operations Python may not perform. A missing shell, bash, project `ai/`, or fallback contract reports and continues. The knowledge age source is the commit date for tracked files when git is available, and mtime otherwise. This supersedes only the `2026-11-08` clause "never produced by a runtime script"; the replacement sentence is the INV-006 text above, and the ephemeral, rebuild, and no-cache sentences stand. It supersedes the index-is-inline statement in the `2026-11-09` boot-discovery entry, the parity clause in the `2026-11-08` trigger-index entry, the error-count wording in that entry, and the missing-shell stop in the `2026-11-19` shell entry; it amends the pwsh 7+ sentence so it applies to a shell command when one runs, not to the boot. The delivery ledger is deferred because the repo has no ledger; this change follows the existing convention.

## 2026-11-19: The boot builds its own index and the helper is optional

The boot index is built inline by the AI with the built-in reader, glob, and search. `support-files/index-protocol.sh` is an optional maintainer and release-check tool and is not used at boot. `support-files/validate-policy-authoring.sh --index` remains the exact duplicate and overlap oracle. `ITEM PROTOCOL-INDEX` reports `index-source=builtin`.

This supersedes the 2026-11-19 sentence that makes `index-protocol.sh` the runtime index producer when bash exists, its fallback sentence that reports `index-source=fallback`, and its boot command list entry "the helper launch". It restores the 2026-11-09 inline-index rule and supersedes that entry's "one index call" acceptance item: the boot makes no script call to build the index.

INV-006 and INV-009 are unchanged. INV-006 still permits one read-only helper; it is now optional and not on the boot path. INV-009 still requires the summary to carry the index source; the load proof item `ITEM PROTOCOL-INDEX` is that summary and reports `index-source=builtin`.

Context: the helper started a nested shell and many subshells per module across 39 modules, and process creation on Windows Git Bash made the boot take 5 to 8 minutes. The helper had no time limit, so the boot looked hung. The built-in recipe already existed and had been the runtime rule before the helper became primary.

Consequences: the boot has no script failure point and no bash dependency. The AI spends tokens reading module metadata each boot. Exact conflict detection is checked once at release time against `--index` over the same recursive file list. The optional helper documents a `timeout 20` manual limit, and its conflict pass exempts the same-name shadow pair while keeping the shadowed global's reserved triggers visible to a different-name module.

## 2026-11-19: Out-of-band backup scripts complement the native backup

The interactive `backup ai` command remains the native one-liner in PROCEDURE CREATE-BACKUP. It backs up the current project and needs a working AI assistant. `support-files/backup-ai.sh` and `support-files/backup-ai.ps1` are a separate, unattended path: they walk a search path, find every project, and write one archive per project without an assistant.

The 2026-05-21 entry "Backup is a native command, not a script" applies to the interactive path. Its "embedded in the checkpoint procedure" sentence is corrected: the one-liner lives in PROCEDURE CREATE-BACKUP, not the checkpoint procedure. The standalone single-project script removed then is not restored.

A project is marked by `ai-customization.md`, or by `ai/state/` and `ai/shared/`. Archives include `ai/secrets/` by default and are owner-only; `--exclude-secrets` opts out. The default backup directory is `$HOME/.ai/backups/`; `--backup-dir` overrides it. Archives hold `ai/...` and `ai-customization.md` relative to the project root.

## 2026-11-20: State files share one 30 KB budget and live items are condensed

The three state files share a 30,720-byte advisory budget, and any item line over 300 characters is condensed. A condensed item's full text goes to the daily checkpoint. A stub of one fact per line, at most three lines, keeps every findability identifier. An identifier diff keeps the original on a miss, and the checkpoint prints knowledge-promotion candidates. The checkpoint condenses because it still has the session context, and `repair state files` is the fallback. The canonical header blocks stop naming per-file sizes and point at the shared budget.

Context: long-horizon customer work exceeded the 20 KB total, the 8/7/5 split blocked one file while another sat unused, and repair never rewrote a live item, so the over-size report repeated with no remedy. The user fixed the total at 30 KB and chose number-free headers on 2026-11-20.

Consequences: this supersedes the 20 KB total and the 8/7/5 split in the 2026-09-19 entry, and the per-file soft-target numbers in the 2026-10-27 entry. The 2026-11-18 byte-identical header instruction applied to that rewrite; this change supersedes only the size-bullet text. Every existing project runs `repair state files` once, so the release is v7.0.0. Thresholds stay fixed, and a configurable total is a separate later change. The validator keeps one non-fatal total advisory, and a test pins the policy and validator numbers to each other.

## 2026-11-20: Backup scripts stream progress, prune heavy trees, and gate permission checks by platform

The out-of-band backup scripts print progress as they run, prune named dependency and build directories, and never delete a good archive because a POSIX mode check cannot run. The Bash script forces and verifies mode 600 on POSIX and, under MINGW, MSYS, and CYGWIN, keeps the archive and reports that ACL verification is unavailable. The PowerShell script walks with an explicit stack, skips reparse points, keeps the archive when `icacls` fails, warns, and exits non-zero. A tar failure prints tar's own message.

Context: a customer run under Git Bash deleted every good archive because `find -perm 600` found no POSIX mode, and a 92,657-directory tree printed nothing while it scanned, so the run looked hung. The user confirmed the permission check as the Windows cause on 2026-11-20.

Consequences: a project inside a pruned directory is not found, which is acceptable for dependency and build directories. The POSIX mode check is a proxy; the Windows ACL is the real control. Exit codes are unchanged, so existing callers keep working. The upgrade is a patch release because no policy or procedure changes.

## 2026-11-22: Team Knowledge is the third knowledge scope

The optional shared store is named Team Knowledge, with the **Team AI Knowledge Directory** and **Team AI Knowledge Repository** anchors. "Global" already carries two owners, so a third global meaning would repeat the earlier vocabulary trap. The canonical short form is "Team Knowledge", no new global root appears, and the policy, procedure, boot step, and docs use one scope name.

Context: the brainstorm proposed a shared store, and "global" would have meant the workflow clone, the user directory, and now a team repository.

Consequences: the third scope stays distinct from Global Knowledge and Project Knowledge.

## 2026-11-22: The team store is a Git repository with a publish PR

The team store is a Git repository, and publish opens a pull request that one reviewer merges. The team already uses Git, and shared lessons need review, history, and provenance. Review and conflict handling come from Git; a non-Git team needs the deferred share variant.

Context: the brainstorm compared a network share, a synced folder, object storage, and a wiki, and Git gave review and history with no new service.

Consequences: the publish procedure never merges, and repository permissions are the access control.

## 2026-11-22: Team lessons are flat files named by their id

One lesson per file sits under `lessons/`, flat, and the filename is the id. The filename is the only boot index key, and the knowledge standard already uses flat task-named files. Lookup is simple; a rename changes the id and needs review because it can break references.

Context: the store shape options were a mirrored tree, domain folders, an inbox plus curated area, and flat lesson files.

Consequences: the store shape, the frontmatter, and the boot index stay simple, and the reviewer rejects a rename that breaks a reference.

## 2026-11-22: Team lessons are Class A and never keep secrets

Team lessons are Class A, so names and infrastructure detail stay and secrets are removed in every class. The local sensitive-names list is not applied, because it is personal configuration and the team shares access, NDA, and company. Repository access is the privacy control, and the publish procedure states the audience before drafting.

Context: the scrub contract defines Class A as internal or same-audience, and the knowledge contract treats person, client, employer, and customer names as identifying.

Consequences: a mixed-audience store needs a policy change, and a secret is never overridable.

## 2026-11-22: The team index is filename-only and degrades

The boot indexes filenames, paths, and apparent domains only, and it never reads lesson content. A missing or unreadable store reports `[PENDING]` with the reason and the load continues. The boot stays offline, bounded, and non-blocking, and a stale clone is reported by age, not refreshed.

Context: the boot must not clone, pull, write, or authenticate, and a team store can be large.

Consequences: lesson lookup is filename-based, and a stale clone needs a manual pull.

## 2026-11-22: Precedence is project, team, then personal global

Project knowledge wins, then team knowledge, then personal global knowledge. Project facts are authoritative for the project, the team store is curated and shared, and personal global is the fallback. A task reads every matching file at task start, and a conflict is reported rather than resolved silently.

Context: the brainstorm left the read precedence open.

Consequences: a team lesson overrides a personal global lesson, and a conflict with a project lesson is visible.

## 2026-11-22: The team policy is procedure-loaded with one boot exception

`ai-policy-team-knowledge.md` declares `Mode: procedure` with `Load in: knowledge-publish`. The configured boot index step also loads it explicitly, and the Policy Loading Set in `AGENTS.md` permits that one load. Most projects will not configure a team store, so an always-on policy would cost context for nothing; the Level 0 loading set would otherwise block the boot load.

Context: policy loading is a declared, checked contract, and the boot loads only the common policy, Active Expertise, and project policies.

Consequences: the publish procedure and the configured boot step load the policy; no other boot load is allowed.

## 2026-11-22: Team skills are deferred

The change adds no team skills root. A team skill is a third skills scope with its own trust and collision rules, and bundling it would break the one-unit rule. A separate ticket covers it, and the team repository can host `skills/` later.

Context: the team store and team skills arrived in the same discussion, and the skills model already has two roots with an override rule.

Consequences: the team store ships alone, and the team skills ticket is blocked until it lands.

## 2026-11-22: The common Knowledge Invariant names the configured team store

The common policy gains one clause that a configured **Team AI Knowledge Directory** is indexed at boot. The invariant is the always-on authority for the boot index, and a third store outside it would be invisible to a fresh reader. The common policy names the anchor, not a policy file, and the team policy keeps the store detail.

Context: the common policy never names a policy file, and the knowledge contract already points at the team scope.

Consequences: the one-way boundary holds, and a fresh reader sees the third store at boot.

## 2026-11-22: The team skills root reuses the team store

Team skills are served from `<Team AI Knowledge Directory>/skills/` through the existing **Team AI Knowledge Directory** and **Team AI Knowledge Repository** keys. The team store already provides a reviewed, access-gated Git repository, and a separate skills transport would add a second source of truth. The consequence is no new key, anchor, or transport, and the team repository can host `skills/` as the earlier ADR reserved.

Context: the team store and team skills arrived in the same discussion, and the team store shipped first.

Consequences: one configuration surface for team lessons and team skills.

## 2026-11-22: The common Skills section owns the team skills rules

The common policy `## Skills` gains the conditional team root and the three-level precedence; the team knowledge policy gains only a `skills/` pointer. The skills model is an always-on invariant, and the team policy loads only when the store is configured or publish runs. The common policy names the anchor, not a policy file, and the team policy keeps the store shape.

Context: a new team skills policy would need another Policy Loading Set exception for a small rule set.

Consequences: no new policy or loading exception, and the team skills rule is present at every boot.

## 2026-11-22: Team skills are consumption only

The protocol indexes and activates team skills; contribution is a manual copy into `skills/` plus a review PR. The team repository already has review and history, and a publish trigger would duplicate the knowledge publish path for a different artifact. A publish path can be a later ticket.

Context: the team knowledge publish procedure is about lessons, and the grilling kept the scope small.

Consequences: no new trigger or procedure, and the team repository's `CONTRIBUTING.md` owns the contribution flow.

## 2026-11-22: The team repository is the team skills trust boundary

A team skill's one-reviewer PR gate and the repository access control are the trust boundary, documented as an assumption and not verified at boot. The boot is offline and cannot read PR review state without network and authentication. The local clone is the user's trusted working copy; the review gate governs what enters the shared remote.

Context: a skill body is instructions, and a helper is executable, so the review and access control carry the trust.

Consequences: the user remains responsible for the source, and a helper still needs explicit approval.

## 2026-11-22: Skill precedence is project, team, global

A project skill replaces a team skill, and a team skill replaces a global skill; the override is reported. The order mirrors the knowledge precedence, and the project remains authoritative for the project.

Context: the skills model already had project over global, and the team store is a curated shared scope.

Consequences: a team skill overrides a global skill of the same name, and a project skill overrides both.

## 2026-11-22: The team skills index lives in the skills step

`STEP-SKILLS-INDEX` indexes both local roots and the configured team root. The combined three-root index keeps the 16 KB bound; an unreadable configured team store reports `[PENDING]` and the load continues. `ITEM SKILLS-INDEX` reports the project, team, and global counts and any override or collision.

Context: the skills contract owns the package shape, and one index keeps the boot cost predictable.

Consequences: the team knowledge item stays lessons-only, and the team skills status is visible in the skills item.

## 2026-11-22: Team skills keep the same auto-match and gate helpers

A team skill activates with `use skill <name>` or a single best description match, and the team source is announced. A match loads the body only, and every helper still needs explicit approval. Review is at contribution time, and a body is instructions, not execution.

Context: the team repository is access-gated and reviewed, and the helper rule already exists.

Consequences: no new activation path, and a description match never runs a helper.

## 2026-11-22: Removal is team skill retirement

A team skill is retired by removing its package in a reviewed PR; the boot index drops it, and Git history records the removal. The index is rebuilt from live files, so a tombstone would add a field and a skip rule for no lookup benefit.

Context: the team skill frontmatter requires only `name` and `description`.

Consequences: no tombstone or new frontmatter field, and the team repository's PR is the retirement record.

## 2026-11-22: A personal skills root stays deferred

No personal skills root is reserved. The earlier user-global skills root was dropped because "global" already had multiple owners, and the team root is a separate scope. The current order is project, team, global, and a future ticket decides a personal root.

Context: the grilling asked where a personal root would sit and accepted a deferral.

Consequences: the three-root model is the complete model for this change.

## 2026-11-22: Team skills ship in v7.2.0

The team skills scope ships as a minor release with an announcement, a README banner, a docs sweep, and a release-practices entry. The change adds behavior and docs but no new policy, procedure, or trigger.

Context: the team knowledge store shipped in v7.1.0, and the team skills root is the next feature.

Consequences: the policy count stays 25, the procedure count stays 16, and the trigger count stays 53.

## 2026-11-24: Post-compaction recovery is manual, not automatic

The recovery procedure is user-invoked. No harness currently exposes a reliable hook that fires after a conversation is compacted and re-injects the protocol, and a pre-compaction hook fires before the summary and cannot inject context into the next turn. The protocol therefore cannot arm itself after compaction. The user runs `run post-compaction recovery procedure` after noticing a compaction.

Context: the docs described a reload that fires automatically, but it never did. The automatic expectation came from an earlier design that assumed a usable post-compaction hook. Running the procedure remains safe at any time because it only adds rule and config files.

Consequences: the procedure title says "Manual after conversation compaction"; `AGENTS.md` says the user invokes it; `docs/workflow-guide.md` drops the zero-touch claim; `docs/post-compaction-reload-trigger-setup.md` reframes the per-assistant note as a reminder that asks the user to run the phrase; `docs/simple-ai-workflow-slides.md`, the comparison doc, `README.md`, and the project knowledge note say "manual"; the tests reject the automatic claim. No reload step changes, and the no-state-file rule stands. This supersedes the automatic-firing expectation in the 2026-07-28 and 2026-07-31 entries.

## 2026-11-24: The implementation request approves the plan's close sequence

The implementation request is the approval for the branch, the commits, the push, and the close sequence named in the plan's `## Close Sequence`, including the trunk merge, tag, release, and external writes. The branch approval alone covers only commits and pushes on the branch. Ask for a separate approval only when the plan does not name the action or the request is not an implementation request. This aligns the guide, README, deck notes, and common policy with the terminal-state and feature-branch entries.

Context: the guide, README, deck, and common policy said the implementation request covered only the branch, commits, and push, and that the merge, tag, and release needed a third approval. The AI applied that wording twice on 2026-11-24 and stopped after the branch. The issue management procedures were unchanged; the wording entered on 2026-11-18 and 2026-11-19.

Consequences: the four user-facing places and the common policy carry the two-step wording; the tests pin it; the protected-branch gate remains for a plan that does not name the action, a non-implementation request, and an external ticket that needs its tracker update. The work item still ends with the merge, delete, push, tag, and release.

## 2026-11-24: The docs describe the protocol and the modules govern

The user-facing docs describe the protocol. The protocol modules, `AGENTS.md`, the policies, and the procedures, are authoritative. A conflict between a doc and a module is resolved by the module, and the doc is corrected.

Context: the AI treated a repeated user-facing sentence in the guide, README, and deck as a rule even though the ADRs and the procedure said otherwise. The docs are not a precedence level.

Consequences: the guide and README state the principle; the deck speaker note repeats it; the tests pin the note. No new policy rule is added, because the precedence already exists.

## 2026-11-24: A tracked customization is valid

The structural audit accepts an `ai-customization.md` that is tracked. It warns only when the file is untracked and absent from `.gitignore` in a Git repository, because an untracked, unignored local configuration can be committed by accident. The workflow repository tracks its own copy so a clone boots without a setup step. The bootstrap keeps its ignore-by-default behavior for new projects; a project may track the file when the whole team shares the dial. This revises the 2026-07-04 "the structural audit checks the customization gitignore entry" decision.

Context: the workflow repository tracked `ai-customization.md` while `.gitignore` ignored it, and the load-context check expected the ignore entry. The user chose to keep the customization in Git and asked for the checks and docs to agree.

Consequences: the `.gitignore` entry is removed from the workflow repository; load context accepts a tracked file and warns only for an untracked, unignored file; the customization guide states both states. The bootstrap's default and the deck notes that describe the bootstrap are unchanged.

## 2026-11-24: The team store directory is team-knowledge

The team store keeps one flat lesson per file under `team-knowledge/`, matching `global-knowledge/` and `project-knowledge/`. The filename stays the id. This supersedes only the `lessons/` location clause of the 2026-11-22 flat-lessons decision; the flat-file and filename-id rules stand. The repository naming convention and the report-only check are a separate decision.

## 2026-11-25: The code-review policy owns the uniform blocking gate

The code-review policy owns one blocking gate: every Critical, Major, and Minor finding is fixed before approval, with no cap and no demotion; Suggestion stays optional; the reviewer stays read-only. The gate defines the diff scope as the changed lines, the reviewed-file scope as the changed code paths in the touched files, and the ticket scope as the behaviors named in the ticket. A finding inside any scope blocks approval; a valid finding outside the ticket scope but inside the diff or reviewed-file scope defers only with the user's explicit approval. The issue policy, the procedure layer, the design, knowledge, and global-settings policies, and the guide cite the gate. This supersedes the 2026-10-28 rule that fixes only Critical and Major.

## 2026-11-25: The core gate ships alone

The plan template, the assertion floor, the proportional-depth alignment, and the clean-tree policy are deferred to a separate follow-up ticket; this change carries only the uniform gate. The broad plan ran six review rounds on the deferred rules, so the core gate ships alone.

## 2026-11-25: The deferred plan-quality rules land

The issue policy owns one plan template with the assertion floor: each acceptance criterion has at least one behavioral assertion, more are allowed, and the number is not capped. S and M use the light path; L and XL use the full set. The clean-tree baseline replaces the core plan's "user handles the records" rule: the AI commits the current planning records, including the plan and ticket, after the implementation request; that request plus the plan's Close Sequence is the explicit approval for the protected-branch commit. A narrow no-pre-work exception permits only that baseline commit and lives in the issue policy next to the no-pre-work rule. `PROCEDURE IMPLEMENT-PLAN` checks the baseline path list and a clean tree before opening the branch.

## 2026-11-25: The checkpoint report shows the current position

The checkpoint report prints a `Current position` block before the transaction log. `Next up` lists the active item first, then the remaining open items from `ai/state/next-steps.md`; it lists all when ten or fewer, otherwise the active item plus a count and the `next-steps.md` pointer. `Last active` names the newest progress entry. The transaction log remains the delta, and the state files remain canonical.

## 2026-11-25: Review verdicts bind to the artifact hash

A review verdict binds to the reviewed artifact's SHA-256. After fixes, one delta verification covers the changes. A post-approval edit invalidates the approval and needs a new hash and a delta verification. A new post-approval finding becomes a follow-up ticket unless it is a regression. The existing blocking gate owns the zero-open rule.

Context: a verdict could approve one revision while a later edit shipped without a matching verification, and the sequencing rules lived only in a verification note.

Consequences: the code-review policy owns the operative rules; the ADR is the decision record; the verification runbook keeps the commands and checks, not a second copy.

## 2026-11-25: Four scopes replace the global wording

The protocol uses four scope names: Workflow, User, Team, and Project. A workflow key names the clone. A user key names the configured user directory. A team key names the configured team repository. A project name keeps the `Project` prefix or the `ai/` anchor.

The key set is `Workflow AI Directory`, `Workflow AI Policies Directory`, `Workflow AI Skills Directory`, `User AI Directory`, `User AI Knowledge Directory`, `User AI Skills Directory`, `User AI Settings Directory`, `User AI Backups Directory`, `Team AI Directory`, `Team AI Knowledge Directory`, `Team AI Skills Directory`, `Team AI Knowledge Repository`, and the existing project keys. The customization root key for the team store is `Team AI Directory`; the knowledge and skills directories are derived from it.

The storage roots are `<Workflow AI Directory>/ai/skills/`, `<User AI Directory>/knowledge/`, `<User AI Directory>/skills/`, `<User AI Directory>/settings/`, `<User AI Directory>/backups/`, `<Team AI Directory>/knowledge/`, `<Team AI Directory>/skills/`, and `<Project>/ai/knowledge/`. The project coordination file and handoffs stay under `ai/shared/`. The user repair backup directories `knowledge-repair-backups/` and `settings-repair-backups/` stay top-level and are documented exceptions to the four-store rule.

The sync script migrates the project, user, and team stores after a verified backup, merges with deterministic collision suffixes, never creates a symlink, refuses a symlink at the customization path, and leaves the team repository uncommitted. The boot reads a legacy layout read-only and warns once per root. The old keys are removed with no key alias window. The old trigger phrases remain as v7.7.x aliases and are removed in v7.8.0. Historical records keep their original vocabulary.

Consequences: `ai/shared/project-knowledge/` becomes `ai/knowledge/`; the user `global-knowledge/` becomes `knowledge/`; the team `team-knowledge/` and `lessons/` become `knowledge/`; `ai-policy-global-settings.md` becomes `ai-policy-user-settings.md`; `repair-global-settings.md` becomes `repair-user-settings.md`; `docs/global-user-settings.md` becomes `docs/user-settings.md`; the settings file `global-user-settings.md` becomes `user-settings.md`; and the skill precedence is project, then team, then user, then workflow. The policy count stays 25, the procedure count stays 16, and the trigger count grows only by the v7.7.x aliases.

## 2026-11-26: The checkpoint queue is separate from the current position

The checkpoint report separates status from the queue. `Current position` carries the milestone or status and `Last active` only. A distinct `[NEXT-STEPS]` section follows: `Active` names the active item first and its ticket path or slug, and `Remaining` lists every other open item when ten or fewer remain, otherwise a count and the `ai/state/next-steps.md` pointer. The transaction log remains separate; its `[NEXT-STEPS]` line is a delta, not the queue display. This supersedes the 2026-11-25 layout that put `Next up` and the remaining items inside `Current position`.

## 2026-11-26: The checkpoint next steps are a plain list

The checkpoint report uses a plain `Next steps` heading, not the `[NEXT-STEPS]` marker. It lists every open item from `ai/state/next-steps.md` in order, with no cap, and names the ticket path or slug for every ticket-backed item. The transaction log stays separate and keeps the `[NEXT-STEPS]` delta line. This supersedes the `[NEXT-STEPS]` queue and the ten-item cap in the 2026-11-26 layout. The user rejected the doubled marker and the count-only queue as hard to read; a readable full list is the chosen trade-off.

## 2026-11-26: The verification runbook and the verdict-hash rules are retired

The per-fixture verification runbook is retired. The full-dev-suite rule lives in `ai-policy-meta.md`; the per-fixture commands stay in the scripts and `tests/run-all.sh`, and the per-fixture list is not copied. No command list moves into `docs/`, and the protocol gains no docs dependency. The verdict-hash rules are retired: the code-review policy keeps the blocking gate and the iteration protocol, and no hash or post-approval invalidation rule remains.

Context: the runbook duplicated commands and counts already owned by policies, procedures, ADRs, and tests. The hash rule was one day old, no script or record field enforced it, and none of the 442 review files recorded a hash.

Consequences: `ai/knowledge/protocol-verification-toolchain.md` is deleted; the map no longer names it; `### Verdict and Delta Verification` is removed; the blocking gate and the iteration protocol remain the review contract; the user-space lesson is retired separately. The old hash ADR remains as history, and this entry supersedes its runbook consequence.

## 2026-11-26: The repository records executable bits explicitly

The repository runs with `core.fileMode=false`. A maintainer records an executable bit with `git update-index --chmod=+x <file>`.

Context: the fact had no home outside the retired verification runbook.

Consequences: a new executable script needs the explicit index update; the sync and backup scripts are unchanged.

## 2026-11-26: Slides use a code-driven diagram pipeline and a presentation policy

The slide deck uses code-driven diagram sources. D2 is the default; Mermaid is an approved exception for sequence or flow diagrams that D2 handles poorly. Every new or changed diagram has a source in `docs/slides/diagrams/src/`, a manifest entry, and a generated SVG. The manifest marks untouched SVGs as legacy with a reason. Generated diagrams use a 32-unit font floor; legacy SVGs keep 24 until converted. A diagram already carried by the guide keeps its existing SVG; do not redraw it. The deck's six-level ladder keeps its existing SVG. The Markdown deck is canonical; the HTML is generated. The review loop is a static guard, a build, a render, and an inspection of changed or flagged slides only.

A new `ai-policy-presentation.md` states the standard, with `Mode: trigger` and the `presentation standards` trigger. The workflow policy floor becomes 26 and the trigger count becomes 59. The project-specific visual system stays in `ai/knowledge/slide-deck-visual-system.md`.

Context: the hand-authored SVGs have absolute coordinates and 76 labels at 24px, so raising the font collides. The deck has no source-to-output build, the compaction SVG is a hand redraw, and the full review took 47 minutes. The user wants the fastest path with low token use.

Consequences: the deck is rebuilt on the new sources; the old presentation-policy and slide-deck-review-speed tickets are superseded; the count surfaces move to 26 policies and 59 triggers; the next slide work starts from the standard, not a discussion.

## 2026-11-26: The checkpoint transaction log carries no next-steps line

The checkpoint transaction log records only the progress and context state-file deltas. The plain `Next steps` section is the only queue display, and the log carries no next-steps line. The `[NEXT-STEPS]` marker is removed from the procedure, the guide, and the tests. This supersedes the `[NEXT-STEPS]` delta line in the two 2026-11-26 checkpoint entries; the plain queue stands.

Context: the marker collided with the queue label. After the queue became a plain list, the marker survived only as a delta, which the user read as a stale queue on every checkpoint.

Consequences: the log prints `[PROGRESS]` and `[CONTEXT]` only; the report prints `Current position`, the plain `Next steps`, then the log; the checkpoint test asserts the marker is absent.

## 2026-11-26: Customization presets are full variants under docs/examples/customization-presets/

Eight full `ai-customization.md` variants live under `docs/examples/customization-presets/`, one per role. Each preset carries the workflow placeholders, one suggested trait, the `design-docs/` location, and the `auto` merge mode. A preset is a copy-paste starting point, not a policy file; the protocol modules stay authoritative. The existing combined full-stack example stays as a separate multi-component scenario.

Context: the base template required hand-editing every section, and the init ticket needs named presets to consume.

Consequences: a new project copies one file and changes the workflow path; the preset contract is documentation, so no policy, procedure, or trigger changes.

## 2026-11-26: Three traits join the catalog for the presets

Platform Engineer, Software Developer, and Data Engineer join the customization guide trait catalog. The eight roles map to System Architect, System Integrator, Software Developer, Platform Engineer, Senior DBA, Data Engineer, and Security Specialist; web and mobile share Software Developer.

Context: the eight role presets need traits that the seven-trait catalog did not provide.

Consequences: the guide, the workflow guide summary, the slide appendix, and the presets use the same trait names; no policy change is needed because traits are customization text.

## 2026-11-26: The preset slugs are the init preset identifiers

The eight lowercase kebab slugs are frozen as the preset identifiers: cloud-architect, solution-architect, web-developer, mobile-developer, platform-engineer, dba, data-engineer, security-engineer. The init ticket consumes a preset by a role switch and keeps the switch name open.

Context: the init mode needs stable names, and the switch name is still an open point in that ticket.

Consequences: a later slug rename is a breaking change for init; init stays out of scope for this change.

## 2026-11-26: Preset compliance is a suggestion, not a determination

The cloud-architect, solution-architect, platform-engineer, data-engineer, and security-engineer presets pre-fill soc2 and iso-27001. The web-developer, mobile-developer, and dba presets leave compliance empty with a comment. A preset never claims a project is compliant; the AI applies its built-in knowledge of every listed standard.

Context: compliance depends on the project and the data it handles.

Consequences: the section comment tells the user to confirm or change the entries.

## 2026-11-26: Documentation-only additions ship as a PATCH

A change that adds documentation, examples, or fixtures without a policy, procedure, trigger, or runtime behavior change ships as a PATCH. Behavior changes still take MINOR, and breaking changes still take MAJOR.

Context: successive MINOR releases for docs-only work inflate the version number and add no semantic-versioning value. The user asked for the lowest conservative number.

Consequences: the customization presets ship as v7.8.2; a docs-only change does not open a MINOR line.

## 2026-11-26: Init is a mode of the existing sync script

Init shares the workflow resolution, the exclusion logic, and the user-facing style with sync. A separate script would duplicate them and risk drift. One script per language keeps parity and one help surface.

## 2026-11-26: The eight slugs are a fixed published whitelist

A slug outside the eight is an unknown role and exits 2. A known slug whose preset file is absent is a packaging error and exits 1. Deriving the whitelist only from the files would collapse the missing-preset case into unknown role and lose the required packaging test. The fixture pins the whitelist against the files.

## 2026-11-26: A target inside the workflow clone is validation, exit 2

The check runs before any write and rejects an invalid target location, like a non-directory target. It is not a state conflict. This keeps exit 1 for a target that is otherwise valid but already initialized.

## 2026-11-26: A symlink root path is validation, exit 2

The settled exit-code line lists symlink under validation. A regular existing root path is a state conflict and exits 1. When both root paths exist, a symlink wins the exit code and every existing path is named.

## 2026-11-26: Init always sources AGENTS.md from the clone root

`--source` is rejected in init mode. The workflow clone root is the only source, so a user cannot scaffold from an arbitrary file and blur the trust boundary.

## 2026-11-26: The workflow path is the resolved clone path

The transform replaces the preset placeholder with the physical clone path. It does not add a trailing slash and does not expand `[HOME]`. The loader owns the user directory expansion.

## 2026-11-26: Same-directory temp files, rename, and rollback

Temp files in the target directory keep the rename on one filesystem. The first rename lands `AGENTS.md`. If the second rename fails, the first file and both temps are removed. The root paths are re-checked just before the renames to narrow the race window.

## 2026-11-26: The preset contract forbids the Default Shell key

The key is removed from the eight presets and the template. Init also rejects a preset that still carries it, so a packaging regression cannot reach a new project. The guide keeps the optional key for manual use.

## 2026-11-26: This task ships no TSV manifest

The preset map, migration paths, and key renames stay in the scripts. The shared TSV manifest, its schema, and its parity test are deferred to a separate issue. No TSV file is created here.

## 2026-11-26: Release v7.9.0 as MINOR

Init adds a new CLI mode and changes script behavior, so it is a behavior change. The docs-only PATCH rule does not apply. The release is `v7.9.0`.

## 2026-11-26: Tests use a new init fixture

The init scenarios are large enough to justify their own fixture. The existing sync fixture keeps its 14 cases and stays focused. The suite grows from 34 to 35 scripts. The slide appendix test count moves with it.

## 2026-11-26: The presets directory is the single source of truth for roles

Both scripts derive the role list and validation from the live `docs/examples/customization-presets/` directory. No fixed role list remains. Context: the fixed list duplicated the directory and required edits in both scripts for every preset change. Consequences: `--list-presets` is accurate by construction; ADR-002 is superseded; the scripts carry only the `web-developer` usage example.

## 2026-11-26: The missing-preset integrity check moves to a consistency test

A removed preset is an unknown role at runtime, and a docs and directory consistency test fails when the guide table, the setup example, and the directory disagree. Context: a live list has no independent promise to compare against, so a single missing preset cannot be a runtime packaging error. Consequences: a missing or extra preset is caught before release, which is stronger than a runtime check; the runtime exit code for a removed preset is 2.

## 2026-11-26: A missing or empty presets directory is a packaging error

A missing directory, or a directory with no valid preset, prints a packaging error and exits 1. Context: a broken install is still distinguishable from a user typo even without a fixed list. Consequences: `--list-presets` and `--role` both fail clearly on a broken install; a symlink preset is also a packaging error (exit 1) and is omitted from the live list.

## 2026-11-26: --list-presets is a standalone command

`--list-presets` and `-ListPresets` print the live list and exit 0, and combining them with any other option is a usage error (exit 2). Context: a discovery command should not silently ignore a half-written init command. Consequences: the behavior is easy to document and test in both languages.

## 2026-11-26: The guide table is the documented list

The guide table and the setup example are the documented roles, and a consistency test compares them with the live directory. Context: the directory is the runtime source, and the docs must not promise a file that is absent or omit a shipped file. Consequences: a preset addition or removal requires a matching docs change; the test enforces it.

## 2026-11-26: Release v7.10.0 as MINOR

The release is v7.10.0. Context: this adds a CLI command and changes role validation, so it is a behavior change under the docs-only PATCH rule. Consequences: a new announcement and README banner; no policy, procedure, or trigger change.

## 2026-11-26: The v7.7.x trigger aliases are retired at v7.11.0

The four v7.7.x aliases are removed: `update global knowledge`, `repair global settings`, `tidy global settings`, and `heal global settings`. The live trigger count is 55.

Context: the v7.7.0 rename promised removal in v7.8.0. The aliases survived v7.8.0 through v7.10.0, and the README said no temporary aliases remained.

Consequences: `write-checkpoint.md` and `repair-user-settings.md` lose the alias triggers; `ai-policy-user-settings.md`, `scope-vocabulary-and-storage-roots.md`, `trigger-phrase-naming.md`, the README migration table, the workflow guide, both slides files, and the fixture assertions move to 55 or drop the alias. The v7.7.0 announcement stays as history. The release is v7.11.0, MINOR.

## 2026-11-26: Docs-only changes may land without a release

A docs-only change with no policy, procedure, trigger, or runtime behavior change may land without a release. `release-practices.md` records the rule.

Context: the written rule said a docs-only change ships as a PATCH, but the README restructure and the docs audit landed without a release. The F2 to F5 batch is the first to follow the new rule.

Consequences: a docs-only change runs markdownlint, the validators, and the suite, and records the change in the merge commit and the checkpoint. This batch also records the workflow scope token in the policy-loading spec and the validation doc, and the `bash` command convention in the script usage lines and the two referencing modules. No tag and no GitHub Release.

## 2026-11-26: The ADR store carries a checked index

The store carries a marked index of its dated headings at the top, and `tests/test-docs-audit.sh` fails when the index and the headings differ.

Context: the store has hundreds of dated entries and no navigation aid. A checked mirror keeps the store as one file and the full-load rule unchanged.

Consequences: every new decision adds one `- YYYY-MM-DD: Title` line to the block. The docs audit fails on a stale index, a missing or extra line, or a duplicate dated heading. No generator script is kept. The release is v7.11.1, PATCH.

## 2026-11-26: Grilling uses a frontier, numbered questions, and a facts-decisions split

The grilling mode asks a round of only the decisions whose prerequisites are settled, numbers each question with a short title and a recommended answer, and keeps facts with the agent and decisions with the user.

Context: the earlier grilling text left the frontier implicit, allowed dependent questions in one round, and did not separate facts from decisions. The Pre-Work Gate item 3 said one decision at a time, which conflicted with rounds.

Consequences: `ai-policy-thinking-modes.md` and `ai-policy-common.md` carry the rules; the release is v7.12.0, MINOR. The policy text names no external source. No glossary, ADR writing during grilling, skill family, or mandatory sub-agent.

## 2026-11-26: A policy change plan carries the protocol ADR entry

The plan rules distinguish plan-local ADR content from the protocol decision store, and the plan review confirms the meta policy's ADR entry rule for any policy or procedure change.

Context: the grilling change shipped without the entry because the plan-local ADR section looked sufficient; the checkpoint caught it.

Consequences: `ai-policy-issue-management.md` and `ai-policy-code-review.md` point to the meta rule; no module or trigger is added. The release is v7.12.1, PATCH.

## 2026-11-26: The Non-Negotiables index has no fixed count

The common policy's Non-Negotiables section is an index, not a rule store. It has no fixed item count. Each item names its rule. It carries at most one short gloss and points at the owning section. An item never repeats another layer's mandate text or its operational mechanics.

Context: the 2026-08-25 entry capped the index at six and listed six. Three always-on rules were added later. The cap and the list fell out of step. Two items also repeated the `AGENTS.md` full-read and no-truncation mandates.

Consequences: Items 2 and 3 point at Full File Reads and No Sliced Evidence. Both live in `AGENTS.md`. The section stays under 3,000 bytes. `tests/test-policy-shape.sh` rejects a restating item. The 2026-08-25 entry stays as history. The release is v7.12.2, PATCH.

## 2026-12-07: Restore ai inspects backup age and restores missing files by default

`PROCEDURE RESTORE-AI` (`ai/procedures/restore-ai.md`) restores a project's `ai/` directory and `ai-customization.md` from `[User AI Backups Directory]` using OS-native commands (`tar` on Linux/Git Bash; `tar.exe` and `ZipFile` / `Expand-Archive` on Windows PowerShell) with triggers `restore ai` and `restore ai state`. It matches raw and sanitized `<parent>_<project>_YYYY-MM-DD_HH-MM.{tar.gz,zip}` archives, warns when the newest archive is older than 24 hours or older than current workspace files, inspects entries read-only against path traversal before extraction, restores only missing files by default, warns about restore implications, and requires human confirmation before extracting or overwriting.

Context: `"backup ai"` and the out-of-band backup scripts create `.tar.gz` and `.zip` archives under `~/.ai/backups/`, yet users had no protocol procedure to recover from accidental deletion without clobbering newer files with a stale archive.

Consequences: the procedure count moves from 16 to 17, the module count moves from 42 to 43, and the trigger count moves from 55 to 57. Existing backup scripts stay unchanged, and `support-files/validate-protocol.sh` anchors `# PROCEDURE RESTORE-AI:`. The release is v7.13.0, MINOR.

## 2026-12-08: PR triage uses a shared trigger policy and read-only provider CLIs

`ai-policy-triage.md` (`Mode: trigger`, trigger `triage standards`) defines the shared triage contract, and `PROCEDURE TRIAGE-PRS` (`ai/procedures/triage-prs.md`, triggers `triage prs`, `triage pull requests`, `triage mrs`, `triage merge requests`) triages open pull requests read-only without modifying `AGENTS.md`. Because `Mode: procedure` only permits one `Load in:` target under the policy-loading contract, the shared policy uses `Mode: trigger` so both `triage-prs.md` and the follow-up open-issue triage procedure can load it explicitly. Triage queries available configured upstream CLIs (`gh`, `glab`, `az`) read-only, bounds evaluation at 30 open items across Pass 1 metadata/paths/CI and Pass 2 targeted verification (existing skeleton map, recent trunk commits, and touched diffs without running a full codebase examination by default), ranks items across four tiers (cited security fix, blocking prerequisite ahead of its dependent, priority, value and `S`/`M`/`L`/`XL` size) with a 30-day PR and 90-day issue staleness threshold, groups Draft PRs separately unless blocking or security-related, and writes timestamped bulleted reports to `ai/artifacts/`.

Context: repositories with many open pull requests need a repeatable read-only ordering step before running peer reviews so reviewers see dependencies, security fixes, and stale or superseded work first without bloating boot scans or `ai/code-review-reports/`.

Consequences: the policy count moves from 26 to 27, the procedure count moves from 17 to 18, the module count moves from 43 to 45, and the trigger count moves from 57 to 62. `support-files/validate-protocol.sh` updates `POLICY_FLOOR` to 27 and anchors `# PROCEDURE TRIAGE-PRS:`, and `tests/test-triage-prs.sh` verifies the shape, triggers, thresholds, report template, and mock CLI behavior. The release is v7.14.0, MINOR.

## 2026-12-08: Issue triage combines local and upstream open tickets read-only

`PROCEDURE TRIAGE-ISSUES` (`ai/procedures/triage-issues.md`, triggers `triage issues` and `triage open issues`) reuses `ai-policy-triage.md` to triage local `ai/issues/open/` tickets (`[local]`) and upstream tracker issues (`[upstream]`, via configured host CLIs `gh`, `glab`, or `az`) read-only without modifying `AGENTS.md`. Optional `local` or `upstream` qualifiers narrow the scope; `ai/issues/in-progress/` is read strictly as dependency context. When explicit `upstream` is requested without an authenticated CLI, the procedure stops cleanly; in default combined mode with local tickets present, unavailable remote trackers are recorded under `## Not Checked`. Reports omit `## Drafts (Not Ready)` and write to `ai/artifacts/YYYY-MM-DD_HH-MM_issue-triage.md` with a 90-day staleness rule and `30`-item cap, recommending `plan the issue` on the top unblocked issue.

Context: backlogs span both local `ai/issues/open/` files and external trackers, so a companion procedure to PR triage is needed without duplicating the shared triage policy or requiring full codebase examination.

Consequences: the procedure count moves from 18 to 19, the module count moves from 45 to 46, and the trigger count moves from 62 to 64. `ai-policy-triage.md` adds `PROCEDURE TRIAGE-ISSUES` to `## References`, `support-files/validate-protocol.sh` anchors `# PROCEDURE TRIAGE-ISSUES:`, and `tests/test-triage-issues.sh` pins the contract. The release is v7.15.0, MINOR.

## 2026-12-08: Peer review checks pipeline impact, caller blast radius, testing, and explicit waivers

`ai-policy-code-review.md` and `ai/procedures/run-peer-review.md` add four substantive review guarantees without changing `AGENTS.md`: searching untouched repository files for caller and consumer blast radius when symbols, paths, or configuration keys change; evaluating CI/CD pipeline impact across workflow/container/runner definitions and modified scripts, paths, permissions, or selectors (classifying broken core gates as Critical and broken CI configs/selectors as Major); adding an eighth `Testing` dimension; querying configured provider CLIs (`gh`, `glab`, `az`) read-only during PR reviews for linked ticket acceptance criteria, merge conflicts, live CI check runs, and existing review threads with a clean fallback to `git` and `## Not Checked`; and requiring explicit user-approved security or `## Required Compliance` waivers (POC/test exemptions or accepted production risks) to be documented in `# Peer Review Report` under `## Accepted Risks / Waivers` (`None.` when empty) and persisted in `ai/knowledge/` or the ticket or plan risks.

Context: peer review previously checked the diff, the touched file, live state, and telemetry, but could miss downstream callers, broken CI/CD pipelines, missing or weakened tests, PR metadata/thread context, and silent POC security waivers.

Consequences: policy, procedure, and trigger counts stay 27, 19, and 64; `tests/test-peer-review-policy.sh` brings the suite to 39 scripts and pins the new checks and mock `gh` PR metadata behavior; `ai-policy-code-review.md` preserves all existing blocking-gate anchors; the release is v7.16.0, MINOR.

## 2026-12-08: Thinking modes guard interactive Q&A, re-ask contradictions, and structure brainstorming

`ai-policy-common.md` (`## Thinking Modes`) adds an always-on interactive-mode stop guard, and `ai-policy-thinking-modes.md` adds `## Interactive Mode Guard`, `## Contradiction Resolution`, and Grilling-inspired structured rounds for `## Brainstorming` without modifying `AGENTS.md` or triggers. When Autopilot, Allow-All, or an auto-declining Q&A prompt blocks user input during grilling, brainstorming, or interactive issue or idea refinement, the AI stops, alerts the user, asks to switch to interactive mode or reply directly in chat, and never invents answers. Both modes compare new answers against prior answers and settled decisions, pause on conflicts, display both statements side by side, and re-ask until zero conflicts remain. Brainstorming runs through problem framing, option dimensions, a between-round assumption check (without rejecting raw ideas), clustering, and shortlist confirmation before handoff.

Context: an autonomous mode can auto-decline interactive Q&A tools and cause the AI to invent decisions instead of letting the user decide, while unstructured brainstorming lacked contradiction re-asking and round structure.

Consequences: policy, procedure, trigger, and test counts stay 27, 19, 64, and 39; `ai-policy-common.md` keeps `tests/test-common-prose-shape.sh` compliant; `ai-policy-thinking-modes.md` conforms to `ai-policy-meta.md`; `tests/test-thinking-modes-policy.sh` pins the guard, contradiction loop, and brainstorming stages; the release is v7.16.1, PATCH.

## 2026-12-08: Issue management adds duplicate checks, one-way Blocked by gating, and tracker CLI parity

`ai-policy-issue-management.md`, `ai/procedures/manage-issues.md`, and `ai/knowledge/issue-template.md` add four guarantees without changing `AGENTS.md` or triggers: duplicate and targeted trunk/codebase scanning in `STEP-TICKET` and `STEP-PLAN` (surfacing matches and asking before proceeding); a one-way `Blocked by` header field (required on new tickets, empty when none, absent on legacy tickets treated as empty, with `Blocks` intentionally omitted to prevent dual-source-of-truth drift); blocking `STEP-PLAN` by default when any `Blocked by` item is unresolved unless the user explicitly overrides and records the risk under `## Risks and Rollback`; and configured host CLI (`gh`, `glab`, `az`, or **User AI Settings Directory** CLI) resolution plus local-shadow (`URL:`) close/reopen sync gated by `STEP-SCRUB-OUTBOUND` and explicit approval (with manual URL fallback when unauthenticated), alongside human-only `Reporter:` alignment in `issue-template.md`.

Context: filing or planning tickets previously skipped duplicate and trunk-reality checks, lacked a structured prerequisite field and blocked-planning stop rule, left multi-provider CLI parity and `URL:` sync implicit, and still allowed `<AI assistant name>` in `issue-template.md`.

Consequences: policy, procedure, trigger, and test counts stay 27, 19, 64, and 39; `tests/test-issue-policy.sh` pins the new fields, duplicate/blocker rules, `Reporter:` alignment, and mock `gh` lookup; existing open and closed tickets stay valid without backfill; the release is v7.17.0, MINOR.

## 2026-12-08: Codebase examination uses fixed-shape per-repo maps, codebase refresh triggers, and CI entrypoints

`ai/procedures/examine-codebase.md` adds `codebase refresh` and `refresh codebase map` triggers (raising total triggers from `64` to `66` with zero conflicts), while `ai/policies/ai-policy-codebase-examination.md` keeps `Mode: procedure` (`Load in: examine-codebase`) without modifying `AGENTS.md`. Each examined repository stores one fixed-shape, fixed-name file per repo (`ai/knowledge/codebase-skeleton-map-<repo>.md`, or `codebase-map-<repo>.md` when needed for the six-segment filename cap in `ai-policy-knowledge.md`) opening with the canonical `> **Knowledge file.**` header, `Last examined: YYYY-MM-DD`, `### Directory Map`, `### Build, Test, and CI Entrypoints`, `### Dependencies`, `## Why`, `## Verify`, and `## Caveats` within `15,000` bytes and free of commit hashes or separate delta files. Staleness checks compare `Last examined` against `git log`, live top-level directories, and CI/build files rather than calendar age alone: `"codebase refresh"` updates that single file in place from recent changes, while `"examine this codebase"` / `"codebase examination"` runs a fresh examination (or offers refresh if a map exists) and overwrites it. Read-only mapping and refresh stop cleanly after Phase 1; Phases 2 to 4 refactoring run only when directed, and oversized Level 1 signature dumps or transient `refactor-changelog-<repo>.md` logs live in `ai/artifacts/`.

Context: `ai-policy-codebase-examination.md` lacked CI/build entrypoints and map staleness refresh, coupled read-only examination to refactoring, and placed large dumps and changelogs in `ai/knowledge/` without the knowledge header or 15 KB ceiling.

Consequences: policy and procedure counts stay `27` and `19`, trigger count becomes `66`, and `tests/test-codebase-examination.sh` brings the suite to `40` scripts; `ai/knowledge/codebase-skeleton-map-simple-ai-workflow.md` adopts the fixed shape; `docs/codebase-examination-guide.md`, `docs/workflow-guide.md`, `docs/ai-customization-guide.md`, slides, and `README.md` update; the release is v7.18.0, MINOR.

## 2026-12-08: Nested multi-repo codebase maps live under ai/knowledge/codebase-maps/ with knowledge exemptions

Multi-repo and architect workspaces with nested `.git` repositories store one workspace overview at `ai/knowledge/codebase-skeleton-map-<workspace>.md` and place each nested repository's fixed-shape map at `ai/knowledge/codebase-maps/<relative-repo-path>.md` (for example `codebase-maps/docs.md`, `codebase-maps/infrastructure/docs.md`, and `codebase-maps/infrastructure/container-images/postgres.md`), while single-repo roots keep `ai/knowledge/codebase-skeleton-map-<repo>.md` (or `codebase-map-<repo>.md`). `ai-policy-knowledge.md`, `ai/procedures/repair-knowledge-files.md`, and `ai/procedures/write-checkpoint.md` exclude `codebase-maps/` from the 50-file lesson-store threshold count and six-segment path flattening, and exempt `codebase-maps/**/*.md` and `codebase-skeleton-map-*.md` from the `<3,000`-byte merge rule. Triage and issue-management modules read both `codebase-skeleton-map-*.md` and `codebase-maps/`.

Context: a multi-level customer workspace with dozens of nested repositories exposed leaf-name collisions (such as `docs/` and `infrastructure/docs/`), six-segment filename overflow on flattened deep paths, false 50-file repair triggers, and `<3,000`-byte merge risk on compact service maps. Because `load-context.md` already indexes `ai/knowledge/` subdirectories recursively, `ai/knowledge/codebase-maps/` solves all three without modifying `AGENTS.md`.

Consequences: `AGENTS.md` and counts (`27` policies, `19` procedures, `66` triggers, `40` tests) stay unchanged; `tests/test-codebase-examination.sh` verifies nested collision-free paths and triage/issue lookup coverage; `tests/test-knowledge-repair-fixture.sh` pins the 50-file and `<3,000`-byte exemptions; the release is v7.18.1, PATCH.

## 2026-12-08: Coordination boards, ticket shadows, repair manifests, freeform directories, and announcements carry explicit shapes

`ai/policies/ai-policy-handoff.md` adds `## Coordination Board Template` as a normative literal artifact (hyphenated claim/clear entries without em dashes or tables), `ai/policies/ai-policy-common.md` points `## Agent-to-Agent (A2A) Coordination` to the handoff contract without naming `ai-policy-*.md` files, and `ai/procedures/bootstrap-project.md` initializes a missing board from that template. `ai/policies/ai-policy-knowledge.md` defines `### Ticket Shadow Shape` (`Tracker-State`, `URL`, `Context`, `Decisions and Outcomes`, `Blockers`, `References`, `Closing Conditions`) and exempts `tickets/` from the standard knowledge header and lesson sections, and defines `### Knowledge Repair Manifest Template` as a flat-bullet one-run audit receipt (`Store`, `Counts`, `Backups`, optional `Skipped compliant`, and `## Items`) with zero delta files. `ai/policies/ai-policy-common.md` and `ai/knowledge/scope-vocabulary-and-storage-roots.md` exempt `ai/notes/` and `ai/pending/` from fixed content shapes, and `ai/knowledge/release-practices.md` adds `### Announcement template` matching `docs/announcements/`.

Context: security/compliance waivers (`v7.16.0`) and codebase maps (`v7.18.0` and `v7.18.1`) already gained normative shapes, leaving coordination boards, ticket shadows, repair manifests, freeform scratch directories, and release announcements as the remaining unformalized workflow items. Placing the coordination board template in the handoff policy keeps the always-on common policy lean and preserves the one-way policy boundary.

Consequences: `AGENTS.md` and counts (`27` policies, `19` procedures, `66` triggers, `40` tests) stay unchanged; `tests/test-create-handoff.sh`, `tests/test-knowledge-repair-fixture.sh`, `tests/test-common-prose-shape.sh`, `tests/test-docs-audit.sh`, and `tests/test-readme-shape.sh` pin the new templates and exemptions; the release is v7.18.2, PATCH.

## 2026-12-08: Knowledge repair pre-scans and skips compliant files, retires dry run, and state repair batch-archives old progress

`ai/procedures/repair-knowledge-files.md` (`STEP-PRESCAN-KNOWLEDGE-CORPUS`) and `ai/policies/ai-policy-knowledge.md` add a script-free metadata and pattern pre-scan (`head`, `wc -c`, `grep`) before full-body reads, defaulting to `all` (whole selected store) while skipping already-compliant files in place (no full read, backup copy, candidate rewrite, item manifest row, or peer review; recorded only as `Skipped compliant: <N>` in the single-run `manifest.md` with zero delta files). `<file-or-topic>` targets one file, `deep` runs an explicit full-store semantic duplicate read, and dangling-pointer scans check only changed filenames. `dry run` and `STEP-DRY-RUN-KNOWLEDGE-REPAIR` are retired from `repair knowledge files` (`support-files/validate-protocol.sh` replaces the anchor with `STEP-PRESCAN-KNOWLEDGE-CORPUS`). `ai/procedures/repair-state-files.md` and `ai/procedures/write-checkpoint.md` move completed `progress.md` entries older than 14 days to the daily checkpoint under `### Archived progress entries (>14 days)` in one chronological batch without per-item stubs or per-item identifier diffs, reserving stubs and diffs for live `context.md` condensation.

Context: full-corpus reads, full item manifests, and dual-version peer reviews across healthy files caused `repair knowledge files` to run over an hour and consume heavy quota, while `dry run` repeated ~60% of the expensive reads and manifest work despite backups and peer review already protecting real repairs.

Consequences: `AGENTS.md` and counts (`27` policies, `19` procedures, `66` triggers, `40` tests) stay unchanged; `tests/test-knowledge-repair-fixture.sh` and `tests/test-state-file-budget.sh` pin compliant-skip repair, `dry run` retirement, and `>14`-day batch archiving; the release is v7.19.0, MINOR.

## 2026-12-08: Refactoring and upgrading ships as a standalone trigger policy enforcing baseline-first sequential execution

`ai/policies/ai-policy-refactoring-and-upgrading.md` adds a standalone `Mode: trigger` policy with natural triggers (`refactor`, `refactoring`, `upgrade`, `upgrading`) and zero changes to `AGENTS.md`, `ai-policy-coding-baseline.md`, or `design-docs/specs/policy-loading-contract.md`. It enforces selecting the goal before editing (rejecting unrequested rewrites), establishing a passing test baseline, completing platform, language, or dependency upgrades before structural refactoring, guarding legacy global-state coupling with characterization tests, applying one behavior-preserving change per step with scoped Boy Scout cleanups, and reading `ai-policy-codebase-examination.md` conditionally only when the codebase exceeds the active context window.

Context: upgrading a platform or dependency alongside refactoring internal structure obscures failure causes, while `ai-policy-coding-baseline.md` only loads under `## Active Expertise` and adding an unconditional `Needs:` loader key would eagerly preload `ai-policy-codebase-examination.md` on small changes. Natural single-word action triggers paired with tight `## Scope` exclusions (ignoring protocol-repo updates, OS package updates, and infrastructure SKU changes) keep the plugin independent and zero-cost at boot.

Consequences: the policy count moves from `27` to `28`, module count moves from `46` to `47`, trigger count moves from `66` to `70`, `support-files/validate-protocol.sh` updates `POLICY_FLOOR=28`, and `tests/test-refactoring-and-upgrading-policy.sh` brings the suite to `41` scripts; the release is v7.20.0, MINOR.

## 2026-12-09: Slide deck readability is enforced by a rendered-size gate

`ai/policies/ai-policy-presentation.md` and `support-files/audit-slides.sh` enforce one 2.4rem body text size across every slide (re-paginating the appendix, moving diagram subtitles into speaker notes, and removing title-matched template special cases except `title-slide`, `Part`, and `Appendix`), size images in canvas pixels instead of viewport units, and require every source-backed diagram label to display at 95% of body text size or larger (`36.48` canvas px at default), stay inside its outer and nested SVG viewports, avoid colliding with neighboring labels, and use straight or right-angle connectors. The browser page collector records normalized canvas-unit geometry, awaited image and font readiness, and SVG text-run measurements, while a Python judge sets the failing exit status and keeps a temporary `legacy` exemption until the six batch conversion tickets replace all 27 legacy diagrams. `tests/fixtures/slides-vendor/` vendors pinned `reveal.js@4.6.1` and `marked@12.0.0` copies so the deterministic browser cases run offline with external requests blocked. This supersedes the `32`-unit and `24`-unit label floors, `1.9rem` appendix scale, and guide/ladder no-redraw rules in `2026-11-26: Slides use a code-driven diagram pipeline and a presentation policy`.

Context: legacy SVG internal CSS maps and `vh`-based image sizing displayed diagram labels around half of body text size (`20.2` px against `38.4` px), while `audit-slides.sh` previously exited `0` on overflow and `tests/test-docs-audit.sh` checked no label floor across most diagrams or rendered-slide geometry.

Consequences: counts stay `28` policies, `19` procedures, `70` triggers, and `41` test scripts; `tests/test-docs-audit.sh` exercises the judge, static pre-filter, and offline browser collector cases; the foundation ticket closes and six child tickets track the legacy diagram redraws against the open readability epic; the release is v7.21.0, MINOR.

## 2026-12-10: All slide diagrams are source-backed and the legacy gate exemption is removed

All `29` referenced slide diagrams are generated from D2 sources under `docs/slides/diagrams/src/` with `status=source` in `docs/slides/diagrams/manifest.tsv`. `ai/policies/ai-policy-presentation.md`, `support-files/build-slide-diagrams.sh`, `support-files/audit-slides.sh`, and `tests/test-docs-audit.sh` drop the temporary `legacy` status exemption so any `legacy` row fails both diagram generation and the rendered-size gate (`measure-errors 1`). `ai/knowledge/slide-deck-visual-system.md` records the no-speaker-notes presentation rule: spoken points stay visible on slides inside `<= 300`-character diagrams or split `2.4rem` slides instead of hidden speaker notes.

Context: `2026-12-09: Slide deck readability is enforced by a rendered-size gate` kept a temporary `legacy` exemption in `audit-slides.sh` and `ai-policy-presentation.md` until the six diagram conversion batches finished redrawing all `27` hand-authored legacy SVGs in D2.

Consequences: counts stay `28` policies, `19` procedures, `70` triggers, and `41` test scripts; `tests/test-docs-audit.sh` verifies that `legacy` manifest rows fail the build and judge; both the final diagram batch and the readability epic close; the release is v7.21.1, PATCH.
