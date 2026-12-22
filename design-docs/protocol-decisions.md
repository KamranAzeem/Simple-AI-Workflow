# Protocol Design Decisions

Curated active record of the protocol's design decisions, oldest first (soft target `<= 50 KB`). Superseded, retired, and receipt entries live in `design-docs/protocol-decisions-archive.md`. Each entry states a terse decision, context, and consequences.

<!-- ADR-INDEX:START -->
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
- 2026-12-22: Remove ai/pending and ai/secrets from mandatory layout with strict ignore-only handling for ai/secrets
- 2026-12-22: Standalone on-demand housekeeping policy and procedure analyze ai/ by usefulness and age
- 2026-12-22: Issue management does not open a branch for non-implementation ticket changes
- 2026-12-22: Standalone trigger-loaded documentation policy classifies requests and structures workload docs and short guides
- 2026-12-22: Retire low-value markdown-grep tests, the checkpoint checker, and the optional protocol-index helper
<!-- ADR-INDEX:END -->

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

Active decisions stay in `design-docs/protocol-decisions.md` (`<= 50 KB` soft target, synced with `ADR-INDEX`); retired, superseded, and receipt entries move to `design-docs/protocol-decisions-archive.md`. `ai-policy-meta.md` requires an ADR entry only for changes to protocol rules, contracts, procedure behavior, or script interfaces. Full original in archive.

## 2026-12-11: Documentation is checked for links only, not for wording or counts

`tests/test-docs-links.sh` checks local links in `README.md`/`docs/` and `ADR-INDEX` sync; `tests/test-docs-audit.sh` keeps slide tooling fixtures only; docs-only changes run `markdownlint-cli2` and link checks. Full original in archive.

## 2026-12-12: Review and fix-and-verify loops stop after 3 rounds, and the reference search replaces the CI provider list

`ai-policy-code-review.md` `## Loop Cap` stops review and fix-then-verify loops after 3 rounds with a stuck report and waits for the user; caller/CI search runs only when a name or path changes. Full original in archive.

## 2026-12-12: Load context does not read the diary, and diary sections stay short

`PROCEDURE LOAD-CONTEXT` lists daily checkpoints by filename only and reads the diary on demand; `PROCEDURE WRITE-CHECKPOINT` caps diary bullets at 300 chars with no fenced code, tables, or commands (`CK-08`, `CK-09`). Full original in archive.

## 2026-12-13: Questions to the user are written in plain words with an example

`ai-policy-common.md` `### Questions to the User` requires plain words, one real example, the effect of each answer, a default, one decision, and one recommended answer for consequential decisions. Full original in archive.

## 2026-12-13: Knowledge repair runs five files per run with its own policy

`repair knowledge files` repairs at most five files per store per run (`failing`, `full`, or `named` mode) with `ai-policy-knowledge-repair.md` (`Mode: procedure`) owning batch rules, pass memory, pre-scan, conservation, and manifests. Full original in archive.

## 2026-12-14: Grilling and planning read the live files first, and map freshness has two outcomes

Grilling runs an evidence read before round 1 and every plan runs a closing impact read before review; codebase-map freshness reports `fresh` or `changed` without rewriting the map (`ai-policy-codebase-examination.md`). Full original in archive.

## 2026-12-14: Rules are added only for cases that have happened

`ai-policy-common.md` forbids adding process/protocol rules, steps, or checks for remote edge cases with no failure, ticket, or user request (code, tests, security, data loss, and compliance stay outside). Full original in archive.

## 2026-12-14: The review gate blocks on Critical and Major findings, and plan review is proportional

`ai-policy-code-review.md` blocks only on Critical and Major findings in diff or ticket scope (security/compliance anywhere in read files); plan review runs only for protocol, `L`/`XL`, or architectural changes. Full original in archive.

## 2026-12-14: A docs-only change has no plan and no review, and its definition lives in the customization file

Changes touching only paths under `## Docs-Only Changes` in `ai-customization.md` skip plans and reviews while keeping the ticket, branch, listed checks, and checkpoint (no release). Full original in archive.

## 2026-12-14: The baseline chore commit is dropped, and dirty ai/ paths ride onto the feature branch

Implementation no longer makes a baseline chore commit; dirty `ai/` paths ride onto the feature branch and commit together while dirty paths outside `ai/` pause for the user. Full original in archive.

## 2026-12-14: Tests check structure and behavior, never prose or live counts, and the policy floor is removed

Dev tests in this repository check structure and behavior only (no prose sentence pins or live counts); `POLICY_FLOOR` is removed from `support-files/validate-protocol.sh`. Full original in archive.

## 2026-12-14: The PowerShell 7 checkpoint checker is retired because development tooling runs on Linux only

The Bash checkpoint checker is the sole implementation; the PowerShell 7 copy is removed because protocol development runs on Linux only (Windows VM stays for end-user scripts). Full original in archive.

## 2026-12-14: End-user helper scripts need a Bash and a PowerShell 7 version, and maintainer tools stay Linux only

End-user helpers (sync, backup, probe) ship both a Bash 3.2/POSIX-portable `.sh` and a PowerShell 7 `.ps1` listed in `support-files/README.md`; maintainer tools stay Linux only (`ai-policy-meta.md`). Full original in archive.

## 2026-12-14: The HTML slide deck is rebuilt only when the user asks, and no test compares it with a fresh build

The AI rebuilds `docs/slides/simple-ai-workflow-slides.html` only when asked to build, render, audit, or review the deck; `tests/test-docs-audit.sh` drops the fresh-build comparison. Full original in archive.

## 2026-12-15: Load context reports the workflow release

`STEP-WORKFLOW-VERSION-CHECK` reads `git describe --tags --long --always --abbrev=7` read-only and displays the local release in `ITEM WORKFLOW-VERSION` (falling back to short hash if untagged). Full original in archive.

## 2026-12-15: Full file reads cover protocol files and work files under 15 KB

`AGENTS.md` reads protocol, state, settings, knowledge, handoff, review, and notes files in full at any size; other files are read in full under 15,000 bytes and by needed parts at or above 15,000 bytes. Full original in archive.

## 2026-12-16: The handoff policy is a trigger plug-in that owns a fixed-shape coordination board

`ai-policy-handoff.md` is `Mode: trigger` (`handoff standards`, `claim and execute the handoff`) and alone owns the verbatim-header coordination board of live handoff claims; solo sessions never write to it. Full original in archive.

## 2026-12-22: Planning requests route through the issue contract, external keys work directly, and recovery lists unloaded trigger policies

`ai-policy-common.md` `## Issue Invariant` routes planning requests through `PROCEDURE MANAGE-ISSUES` (without naming `ai-policy-*.md`), adds 4 plan triggers, supports external keys directly in plan headers with manual CLI fallback, and lists unloaded `Mode: trigger` policies in post-compaction recovery (`AGENTS.md` unchanged). Full original in archive.

## 2026-12-22: Repair procedures write manifests, candidates, and backups only under User AI Backups Directory

Knowledge-repair and user-settings repair write manifests, backups, and `candidates/` under `<User AI Backups Directory>/<project-prefix>/` or `user-store/` (never `ai/artifacts/`); `AGENTS.md` line 103 permits repair/backup access; legacy backup dirs are retired as write targets and sync scripts notify only. Full original in archive.

## 2026-12-22: Remove ai/pending and ai/secrets from mandatory layout with strict ignore-only handling for ai/secrets

Decision: `Project Pending Directory` and `Project Secrets Directory` are removed from `AGENTS.md`, `support-files/validate-protocol.sh`, and `load-context.md` mandatory lists. `ai-policy-common.md` prohibits any read, scan, index, list, write, or other operation inside `ai/secrets/` when it exists; `load-context.md` keeps `ai/secrets/` pruned from every boot traversal (including `design-docs/`), says nothing when absent, and reports it ignored when present. `create-backup.md` stays unchanged and backs up `ai/` as is with no exclusions. `.gitignore`, `.markdownlint-cli2.jsonc`, and `backup-ai.{sh,ps1}` `--exclude-secrets` stay unchanged as safety nets.

Context: New projects should not create unused `ai/pending/` or `ai/secrets/` folders at boot, while existing user-created `ai/secrets/` folders require strict AI isolation.

Consequences: Existing projects run `sync-agents-md` to update `AGENTS.md` (155 lines). Slide diagram `project-brain.d2` stays deferred to the open slide-deck update ticket.

## 2026-12-22: Standalone on-demand housekeeping policy and procedure analyze ai/ by usefulness and age

Decision: Add `ai/policies/ai-policy-housekeeping.md` (`Mode: trigger`, `housekeeping standards`) and `ai/procedures/housekeeping.md` (`run housekeeping`, `run full cleanup`, `clean up ai directory`). They skip `ai/state/`, `ai/knowledge/`, `ai/secrets/` (never read, list, or enter), `ai/policies/`, `ai/procedures/`, and `ai/skills/`, protect `ai/daily-checkpoints/` (inspect and report only, preserving the append-only archive) and `ai/shared/coordination.md`, and analyze all other files under `ai/` using optional `**Housekeeping Age Days**` (default `30`) as an inspection signal alongside six cited usefulness categories (`outdated`, `consumed`, `implemented`, `superseded`, `wrong`, `garbage`). They report first, offer `backup ai`, require explicit per-group or per-path approval before deletion, log deletions in the daily checkpoint, and warn users to run during off-focus maintenance time on a lower-cost model. `STEP-HOUSEKEEPING-AND-STALE-SCAN` in `write-checkpoint.md` points to `PROCEDURE HOUSEKEEPING`.

Context: Boot scans exclude working directories under `ai/` (`artifacts/`, `plans/`, `notes/`, `code-review-reports/`), so stale, consumed, superseded, wrong, or scratch files accumulate without an owner.

Consequences: Adds zero boot cost, leaves `AGENTS.md` and `validate-protocol.sh` unchanged (downstream projects only pull), and keeps checkpoints cheap. Housekeeping runs consume substantial tokens and time on large `ai/` trees.

## 2026-12-22: Issue management does not open a branch for non-implementation ticket changes

Decision: Open a feature branch only for implementation changes. Close any local ticket with no implementation change by appending a dated disposition note and moving it to `closed/` without a branch, and reopen local tickets to `open/` without a branch. When `ai/` is tracked in git, leave non-implementation moves uncommitted on the current branch for the next feature branch to carry unless the user explicitly approves committing directly on trunk. Tickets closed with a merged implementation change still close in the branch commit.

Context: Issue management previously required a branch for local closes and reopens even when no implementation existed, adding unnecessary branch ceremony and conflicting with gitignored `ai/` workflows.

Consequences: Local triage, abandonment, and reopen operations stay lightweight and match create and plan operations, while protected-branch gating stays intact for tracked repositories.

## 2026-12-22: Standalone trigger-loaded documentation policy classifies requests and structures workload docs and short guides

Decision: Add a standalone trigger-loaded documentation policy (`Mode: trigger`, seven triggers covering standards, workload documentation, how-tos, tutorials, runbooks, reference docs, and explanations). Classify each request under Diátaxis (`tutorial`, `how-to`, `reference`, `explanation`) before writing. Use an overview, five Well-Architected pillars (each with requirement, design decision, verifiable evidence or `not verified`, and gap with owner), and an operations guide for complete workload documents; use a fixed six-part shape without pillars for short guides. Reject arc42 and leave the design-docs and knowledge policies unchanged.

Context: Assistants previously improvised layouts for workload docs and how-tos with unowned evidence gaps while the design-docs policy covered only planned solutions.

Consequences: Zero boot cost, repeatable workload and operational documentation, and downstream updates by pull only.

## 2026-12-22: Retire low-value markdown-grep tests, the checkpoint checker, and the optional protocol-index helper

Decision: Retire the mechanical checkpoint-artifact checker and its spec, the optional protocol-index wrapper helper and its contract, and per-policy markdown-grep fixture tests. Keep end-user script behavior tests, the internal path probe, link and slide checks, core boundary and shape checks, and both validators.

Context: Those checks added disproportionate maintenance overhead for content already governed by the structural validators and peer review, and boot already uses the built-in index.

Consequences: A leaner maintainer suite with zero loss of executable script, validator, or protocol-boundary coverage.
