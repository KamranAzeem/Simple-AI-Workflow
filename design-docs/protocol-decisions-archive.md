# Protocol Design Decisions Archive

Historical archive of superseded, retired, and receipt entries moved out of `design-docs/protocol-decisions.md` to keep the active ADR store concise for Protocol Developer Mode. For current governing decisions, read `design-docs/protocol-decisions.md`.

## 2026-05-21: Git-ignore reminders at the point of use

Inline git-ignore override reminders appear at discovery and knowledge loading alongside the general rule covering `ai/`.

## 2026-05-21: The validation script is portable

The validation script resolves the home directory from the shell environment rather than a hardcoded path across Linux, macOS, and Windows Git Bash.

## 2026-05-21: Scripts write BOM-free files on PowerShell

PowerShell sync scripts write UTF-8 without BOM via .NET text-write calls because `Set-Content -Encoding UTF8` in PowerShell 5.1 breaks anchors.

## 2026-05-21: Peer review is a dedicated policy with a report location

Peer-review role, dimensions, severity, and report format live in `ai-policy-code-review.md`, writing non-overwriting reports to `ai/code-review-reports/`.

## 2026-05-21: The README title is "Simple AI Workflow"

The `README.md` H1 is `"Simple AI Workflow"`.

## 2026-06-18: The validator checks the current protocol surface

Validation verifies all current `AGENTS.md` features, procedure anchors, and configuration keys rather than a frozen subset.

## 2026-06-18: Full form for "load context" at session start

Use `"load context using AGENTS.md protocol"` at session start or restart; shorthand `"load context"` is safe mid-session only when `AGENTS.md` is already loaded.

## 2026-06-29: State files are read fresh, with observable proof

Boot reports each state file's line count and byte size; checkpoints read on-disk state files fresh before reconciling with memory.

## 2026-06-30: Operational files are full-loaded at boot

At boot and on post-compaction recovery, the AI fully loads settings, Global Knowledge, the common policy, and every policy referenced in the customization file. Token Rationing is scoped to Project Knowledge only, since those files can be large.

Note: supersedes the Global Knowledge indexing half of the 2026-06-18 entry. Superseded for Global Knowledge on 2026-10-06, which returned Global Knowledge to just-in-time indexing. The settings and policy full load stands.

## 2026-06-30: Single-writer ownership is by session, not by role label

State-file ownership follows session or process identity, not a role name. One session that changes role hats is still the single writer. Concurrent separate sessions writing the same state files are not blessed; per-agent status files under the shared directory are the recorded revisit path if real parallelism is introduced. Concurrent writes to distinct role-scoped knowledge files remain fine.

## 2026-07-04: Domain policies for accounting and academic research

`ai-policy-accounting.md` and `ai-policy-academic-researcher.md` live in the modular policy baseline.

## 2026-07-04: The compliance directory is not scanned separately

`ai/policies/compliance/` stays in structural checks, while recursive policy scans already include it; compliance standards are applied from AI knowledge, never stored as compliance files.

## 2026-07-04: Sync scripts auto-migrate the customization file

Sync scripts migrate legacy `ai/ai-customization.md` to root, warn on duplicates, verify **Workflow AI Directory**, and scaffold missing files from the template.

## 2026-07-04: The structural audit checks the customization gitignore entry

Load context checks `.gitignore` for `ai-customization.md` and informs the user when it is absent.

## 2026-07-28: READ-ONLY markers enforced on every policy file

Validation requires `READ-ONLY START` and `READ-ONLY END` in every policy file; `"robust"` is permitted prose.

## 2026-07-28: No invented facts

Never invent people, teams, infrastructure, config values, file contents, or past decisions, and never attribute statements or actions to people never mentioned. Verify a claim against context, project knowledge, or a live source before asserting it. If no evidence exists, say so and ask. Be ready to cite the source of any fact-based recommendation. The rule lives in the always-loaded common policy.

Note: generalized and replaced by the Investigation Contract on 2026-08-31.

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

## 2026-07-31: The load report covers all customization sections

The proof-of-load report states every section present in `ai-customization.md`.

## 2026-07-31: Configuration anchors are bold everywhere

Every reference to a configuration path anchor reference uses **bold anchor** formatting so it stands out from prose.

## 2026-07-31: A PreCompact hook re-arms the procedure

A user-level PreCompact hook shows a warning message before each mid-session compaction, which needs no text-instruction compliance from the AI. There is no PostCompact hook, so the PreCompact warning plus the human backstop covers the gap. The earlier memory trigger file was deleted after it failed to fire on two documented occasions.

Note: the re-arm claim is superseded on 2026-11-24; a PreCompact hook only warns the user and cannot run the recovery.

## 2026-08-05: Policy files do not use procedure letters or step numbers

Policy files reference procedures by a plain descriptive phrase or by the procedure's stable title, never by a positional letter or step number, which silently break when procedures are renumbered or renamed.

Note: updated 2026-10-06 to allow the canonical all-caps procedure name.

## 2026-08-09: Writing style is a distilled guide in global knowledge

A distilled writing-style guide captures the voice, a do-not-copy list, and an index of the style sources. The raw example corpus is not stored, so the always-loaded knowledge set stays small.

Note: the guide later moved into the always-loaded global user settings file on 2026-10-06.

## 2026-08-09: Custom-policy discovery in the policies directory is intentional

Loading every policy file found in the project policies directory is correct, because in an ordinary project that directory holds user-created custom policies meant to be loaded.

Note: for the workflow repository this was superseded on 2026-08-22.

## 2026-08-24: Full reads and no truncated evidence

Read every working file in full to end of file; only log-like bulk data such as logs, dumps, and large data files may be sliced by filter. Never pipe investigation output through head or tail, because that silently drops evidence.

## 2026-08-25: Non-Negotiables index in the common policy

The common policy opens with a short six-item Non-Negotiables index of the highest-cost rules: full reads, no truncated evidence, evidence before assertion, approval before side effects, secrets check, and protected-branch approval. It is capped at six and indexes rules that already have their own detailed sections.

## 2026-08-25: Agree on shared understanding before building

For feature or architectural work, reach a shared design concept with the user before creating files or writing implementation. This is an item in the Pre-Work Gate.

## 2026-08-25: The ubiquitous-language file idea is dropped

The standalone ubiquitous-language file is not adopted, because the design documentation standards already cover a glossary and a hardcoded filename would break on user machines.

Note: superseded by the broader cost/benefit drop of both ubiquitous language and ontology on 2026-08-31.

## 2026-08-25: Markdown lint tooling

Markdown checks use `markdownlint-cli2` with `.markdownlint-cli2.jsonc`, recording the tool path in **User AI Settings Directory**.

## 2026-08-31: Evidence-proposal items evaluated

The provenance-tagging item and the knowledge-file factual-review item are skipped. The decision-driving-fact gate is already covered by the contract. An "old-knowledge distrust" clause was added and removed the same day, because it broadened distrust to all stored knowledge, contradicted the authoritative stance of project knowledge, and read as an essay; the lesson is covered by the existing authority of project knowledge plus the mandatory checkpoint knowledge update.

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

## 2026-09-19: State-File Model v2

State files describe work, never version control, and the AI does not prompt about committing them. Daily checkpoints are the only archive; the progress and context archive files were deleted after a verified no-loss migration. Trimming uses a size budget of 20 KB total (context 8 KB, progress 7 KB, next-steps 5 KB) rather than fixed counts; the budget wins over the 14-day window; an unfinished next-steps item is never dropped. Checkpoints have no IDs and are labeled by date and short title. Each state file has one rule comment line, with presence checked at load. Context is the present, a status dashboard plus an active-working-context section, edited in place. Load context checks order, budget, comment, and diary mirror and reports in the load report; a repair procedure ("repair state files") reorders, trims, and repairs, writing a missing diary mirror first. Local sources precede the model's knowledge, the web, and official docs, with a bounded probe. Post-compaction recovery never reads the state files and never runs detection or repair.

Note: reverses the fixed-count horizon shield and its two archive files, checkpoint IDs, and the recorded-commit-hash note.

## 2026-09-19: Backlog triage decisions

Keep workflow capabilities tool-independent (no parallel external planner or fog-of-war wayfinding), and maintain distinct convergent Grilling and divergent Brainstorming modes.

## 2026-09-21: README overhaul decisions

`README.md` presents one linear setup flow in first-person voice, keeps `ai-customization.md` as the workflow pointer, and documents core prompts and user settings templates cleanly.

## 2026-09-22: Sensitive identifiers purged from history

The entire history from the first affected commit was rewritten so that identifiers read as redacted, author and committer emails were normalized to the user's address, and all release tags were recreated on the rewritten commits. The README gained a migration notice instructing existing clones to re-fetch and reset. The authoritative list of sensitive names moved out of the repo into the user's global settings, with a rule that the AI scans staged changes before any stage or commit and stops on a match.

## 2026-09-22: Documentation cleanup decisions

The tool-preferences document was removed, with its tool list living in the global user settings. One-time or implemented artifacts, such as the history-purge plan and the self-consistency LLD, were removed after use. Documentation and knowledge maintenance only, with no `AGENTS.md` or policy change.

## 2026-10-12: Issue-management policy upgrade

The Issue Management Protocol covers a creation channel (local or an external tracker), a Label field for insufficient-information or unworkable tickets, minimum prose, pre-work analysis through brainstorming or grilling, a refuse-even-if-insisted rule, a plan mandate with a dated-comment link, conditional test-first development, size-based plan depth (small: context and acceptance; medium and larger: HLD, LLD, acceptance, ADR), plan review with ADRs, and the merge sequences. Local work is close, squash-merge, delete branch; external work is merge first, then close. The delivery ledger stays in the design documentation standards and is not referenced by the issue rules. A test-first bullet was added to the universal testing standards.

## 2026-10-12: Tables are banned in protocol files, allowed in user-facing docs

Markdown tables are banned in protocol files, including `AGENTS.md`, policies, issues, and plans. Tables are allowed in slides and in user-facing documentation when they aid clarity, and whenever the user asks for one. This refines the Markdown Output entry.

## 2026-10-12: Grilling mode

A Grilling section in the common policy is the convergent shared-understanding mode, with a trigger phrase ("grill me on this"), an interviewer role, a recommended answer per question, design-tree rounds, a one-paragraph output gist, and a stop condition. It is cross-referenced from the Pre-Work Gate. No separate policy file and no `AGENTS.md` procedure.

## 2026-10-12: Brainstorming mode

A Brainstorming section in the common policy is the divergent mode, with a trigger phrase ("brainstorm this"), a generative-partner role, no criticism during divergence, deferred judgment, clustering, a grouped output list with a shortlist, and a handoff to Grilling or a design document. It sits next to Grilling. No separate policy file and no `AGENTS.md` procedure.

## 2026-10-12: The protocol ADR store relocated

The protocol's ADR store is `design-docs/protocol-decisions.md` at the protocol repository root, not under `ai/`, because design documents live beside the code and the store is a design document. The store is tracked, since `design-docs/` is not git-ignored.

## 2026-10-12: The decision store holds decisions only

The store records genuine design decisions in a short decision, context, consequence shape. Session bookkeeping (status, merge records, files changed, verification notes, review counts, commit and branch details) is not kept here; it lives in the daily checkpoints. The store was reduced from 1763 lines and 73 dated entries to this curated form.

## 2026-10-12: Open the branch before editing

Open the branch before making any file change on a work item, not merely before the first commit. Editing first and branching later risks changes landing on the trunk and breaks the single-branch rule. This refines the 2026-09-22 no-pre-work-commits decision.

## 2026-10-13: No em dashes in the shipped and living files

The shipped and living markdown (policies, docs, root markdown, and project knowledge) carries no em dashes. Each was replaced by a comma, colon, or parentheses as fit, not by a blind swap. This applies the Humanized Output no-em-dash rule to the existing corpus. The lint-exempt local directories and the historical issue and state files are out of scope.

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

## 2026-10-27: State-file size figures are soft targets

The 8 KB, 7 KB, 5 KB, and 20 KB figures are soft targets. Move completed entries to the diary first. Exceed a target only when the file is still over target after that move. Report the overage. Never drop an unfinished item or live work to meet a number.

This clarifies the State-File Model v2 budget rule. The target still guides trimming, but it never caps working ability.

## 2026-10-27: Matt Pocock backlog drops

Wayfinding, the dictionary vocabulary concepts, and Sandcastle are dropped. Wayfinding duplicates `ai/state/` plus `ai/plans/` and was already skipped by the 2026-09-19 backlog triage. The dictionary concepts add no value and get no glossary or policy addition. Sandcastle is an external sandbox dependency; its parallel planner was already dropped. Do not reopen these items without a new request.

## 2026-10-28: Local work uses one branch and one squash commit

Treat a local ticket as one unit of work on one feature branch. Keep the plan, implementation, tests, documentation, release announcement, ADRs, ticket close, plan appendix, and checkpoint on the branch. Close the ticket on the branch before the squash merge. Do not make post-merge commits for a local work item. For an external PR/MR, merge first, then close the ticket, attach the plan, and delete the plan file. Put release documentation in the branch. Tag the release commit after the merge. This supersedes the 2026-09-17 close-only-when-merged wording for local work.

Context: post-merge maintenance commits and plan-only pushes created noise and inconsistent records.

Consequences: the plan file is transient; the closed ticket carries the plan; the external close, plan appendix, and plan-file deletion are the only post-merge changes.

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

## 2026-10-29: Knowledge files use size-based limits

A knowledge file uses a 10,000-byte soft target and a 15,000-byte automatic review trigger. No line target applies. The repair aims for 10 KB and reviews at 15 KB without splitting.

Context: The 100-line target forced 59 files into 233 in a live project.

Consequences: Size reflects actual content. A long file stays together and is reported if it remains over 15 KB.

## 2026-10-29: Knowledge repair never splits

The repair never splits a file. It trims and merges. A checklist stays one file. The file count cannot increase.

Context: Splitting produced 233 files from 59.

Consequences: File boundaries stay stable. A long checklist is reviewed and compressed, not divided.

## 2026-10-29: Knowledge repair is autonomous with a safety abort

The repair asks no question. It removes defined garbage and duplicates, preserves ambiguous content, backs up, verifies, runs an independent review, replaces only after an approved verdict, and reports. An incomplete manifest leaves the file unchanged. A dry run stops after the manifest.

Context: The approval questions made a live repair slow and intrusive.

Consequences: The repair is deterministic and reportable. An ambiguous item is preserved. An unsafe or unapproved file is not replaced.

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

## 2026-10-31: Feature-branch approval covers commits and pushes

Approval of a feature branch authorizes local commits and pushes on that branch. Trunk merge, tags, releases, and external system writes need separate approval.

Context: the protocol never said whether branch approval covered git writes, and a session stopped at "verified" because committing looked unapproved.

Consequences: The unblocked close actions run without another approval round. The protected-branch and external-system gates remain.

## 2026-10-31: Implementation opens the branch and moves the ticket

The explicit implement request opens the feature branch and moves the ticket from `open/` to `in-progress/`. The plan file joins the branch at that point.

Context: "start work" was ambiguous and fired at planning time.

Consequences: The branch boundary is the planning and implementation boundary. The one-branch and one-squash decision applies from implementation onward.

## 2026-10-31: The branch-before-edit rule exempts planning artifacts

Code and configuration changes require the feature branch. The plan file and the ticket status or comment are exempt while the ticket is in `open/`.

Context: the 2026-10-12 rule treated every file change as implementation work.

Consequences: Planning runs on the trunk working tree without committing. The exemption is narrow.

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

## 2026-11-09: INV-016 amendment for procedure triggers

INV-016 is amended: the trailing `#N` placeholder persists in procedure `## Triggers` after the `**Aliases**` form is removed. It remains the only pattern syntax and matches an optional `#` and one or more digits. The parameterized commands `plan issue #N` and `implement issue #N` use it.

Context: Stage 2 moves the procedure bodies to modules and replaces aliases with `## Triggers`. Dropping `#N` would break the two parameterized commands.

Consequences: the procedure-module trigger shape allows the suffix; policy triggers still forbid placeholders; the shared step and the meta policy name procedure triggers rather than aliases.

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

## 2026-11-18: Twelve policies declare their loading path and the common policy is exempt

All workflow policies declare `## Loading` except `ai-policy-common.md`, which stays undeclared because `STEP-WORKFLOW-ACCESS` loads it unconditionally before any scan.

## 2026-11-19: One read-only index helper and a built-in-first boot

The runtime index is produced by `(Global AI Workflow Directory)/support-files/index-protocol.sh` when bash exists, and by the AI with built-in tools otherwise. The helper calls the existing read-only `validate-policy-authoring.sh --index`; the dev output is the index format. The fallback emits a best-effort index in the same line format, reports `index-source=fallback` and its limits, and the boot continues. There is no v1 contract, no `--runtime` flag, and no byte-level parity. The helper skips every symlink; the plan's "escaping symlink" wording is narrower, and the helper's every-symlink behavior is the record.

INV-006 becomes: the index is ephemeral; no file or cache; one read-only helper may produce it; the helper is not a cache or a state file; the full authoring validator remains dev-time. INV-009 gains the index source and the summary. The boot reads and listings use built-in tools; the only commands are the version check, directory creation, the helper launch, the metadata step, the global listing and search, the backup archive, and the reported git-ignore fallback. Precedence is the always-on safety rules, then the user instruction, then `AGENTS.md` and the common policy, then the customization, then domain policies, then procedure steps. The ladder keeps nine bullets, names the allowed shell reads, and names the operations Python may not perform. A missing shell, bash, project `ai/`, or fallback contract reports and continues. The knowledge age source is the commit date for tracked files when git is available, and mtime otherwise. This supersedes only the `2026-11-08` clause "never produced by a runtime script"; the replacement sentence is the INV-006 text above, and the ephemeral, rebuild, and no-cache sentences stand. It supersedes the index-is-inline statement in the `2026-11-09` boot-discovery entry, the parity clause in the `2026-11-08` trigger-index entry, the error-count wording in that entry, and the missing-shell stop in the `2026-11-19` shell entry; it amends the pwsh 7+ sentence so it applies to a shell command when one runs, not to the boot. The delivery ledger is deferred because the repo has no ledger; this change follows the existing convention.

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

## 2026-11-24: The team store directory is team-knowledge

The team store keeps one flat lesson per file under `team-knowledge/`, matching `global-knowledge/` and `project-knowledge/`. The filename stays the id. This supersedes only the `lessons/` location clause of the 2026-11-22 flat-lessons decision; the flat-file and filename-id rules stand. The repository naming convention and the report-only check are a separate decision.

## 2026-11-25: The core gate ships alone

The plan template, the assertion floor, the proportional-depth alignment, and the clean-tree policy are deferred to a separate follow-up ticket; this change carries only the uniform gate. The broad plan ran six review rounds on the deferred rules, so the core gate ships alone.

## 2026-11-25: The checkpoint report shows the current position

The checkpoint report prints a `Current position` block before the transaction log. `Next up` lists the active item first, then the remaining open items from `ai/state/next-steps.md`; it lists all when ten or fewer, otherwise the active item plus a count and the `next-steps.md` pointer. `Last active` names the newest progress entry. The transaction log remains the delta, and the state files remain canonical.

## 2026-11-25: Review verdicts bind to the artifact hash

A review verdict binds to the reviewed artifact's SHA-256. After fixes, one delta verification covers the changes. A post-approval edit invalidates the approval and needs a new hash and a delta verification. A new post-approval finding becomes a follow-up ticket unless it is a regression. The existing blocking gate owns the zero-open rule.

Context: a verdict could approve one revision while a later edit shipped without a matching verification, and the sequencing rules lived only in a verification note.

Consequences: the code-review policy owns the operative rules; the ADR is the decision record; the verification runbook keeps the commands and checks, not a second copy.

## 2026-11-26: The checkpoint queue is separate from the current position

The checkpoint report separates status from the queue. `Current position` carries the milestone or status and `Last active` only. A distinct `[NEXT-STEPS]` section follows: `Active` names the active item first and its ticket path or slug, and `Remaining` lists every other open item when ten or fewer remain, otherwise a count and the `ai/state/next-steps.md` pointer. The transaction log remains separate; its `[NEXT-STEPS]` line is a delta, not the queue display. This supersedes the 2026-11-25 layout that put `Next up` and the remaining items inside `Current position`.

## 2026-11-26: The checkpoint next steps are a plain list

The checkpoint report uses a plain `Next steps` heading, not the `[NEXT-STEPS]` marker. It lists every open item from `ai/state/next-steps.md` in order, with no cap, and names the ticket path or slug for every ticket-backed item. The transaction log stays separate and keeps the `[NEXT-STEPS]` delta line. This supersedes the `[NEXT-STEPS]` queue and the ten-item cap in the 2026-11-26 layout. The user rejected the doubled marker and the count-only queue as hard to read; a readable full list is the chosen trade-off.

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

## 2026-11-26: A policy change plan carries the protocol ADR entry

Plans changing `AGENTS.md`, policies, or procedures apply the meta policy's ADR entry rule, checked during plan review (`ai-policy-code-review.md`).

## 2026-12-10: Checkpoint artifact checker provides a PowerShell 7 equivalent for Windows 11

`tests/test-write-checkpoint-artifacts.ps1` mirrors `tests/test-write-checkpoint-artifacts.sh` under PowerShell 7 using named `-Range`, `-Live`, `-ExpectCheckpoint`, and `-Help` parameters, UTF-8 without BOM I/O, Unicode scalar counting, integer calendar math parity, and `tests/verify-powershell-scripts.ps1` parse and execution coverage without cutting a release.

Context: Windows 11 developer environments using PowerShell 7 lacked a native counterpart to the Bash checkpoint checker, while `.gitattributes` CRLF checkouts also required `\r` stripping in Bash spec and header extraction.

Consequences: Windows 11 and POSIX sessions enforce identical `CK-01` through `CK-07` artifact rules; both scripts remain dev-only until the 2027-01-10 review decides broader rollout.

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

## 2026-12-10: Active protocol decisions stay under 50 KB with an archive and narrow meta ADR trigger (full original)

Active decisions remain in `design-docs/protocol-decisions.md` (`<= 50 KB` soft target, synced with `ADR-INDEX`), while retired, superseded, and receipt entries move to `design-docs/protocol-decisions-archive.md`. `ai-policy-meta.md` requires an ADR entry only for changes that add, modify, or remove a protocol rule, contract, procedure behavior, or validator/script interface, keeping entries terse without file inventories or count tables.

Context: loading `230 KB` in Protocol Developer Mode exceeded the `140 KB` project boot baseline due to inline superseded chains, migration receipts, and release inventories.

Consequences: Protocol Developer Mode stays lean while preserving full searchable history in `design-docs/`; `tests/test-docs-links.sh` verifies archive presence and unique headings alongside active `ADR-INDEX` sync.

## 2026-12-10: Checkpoint artifacts use an LLM-free acceptance spec and git-range checker (full original)

Mechanical verification of `PROCEDURE WRITE-CHECKPOINT` uses a declarative contract in `design-docs/specs/write-checkpoint-artifacts.md` (`CK-01` through `CK-07`) enforced by a standalone, LLM-free checker (`tests/test-write-checkpoint-artifacts.sh`) across fixture trees, git ranges, and working-tree checks, governed by a dev-only rule in `ai-customization.md` with a 2027-01-10 review.

Context: validators checked static headers and diary titles only, leaving retention, chronological order, 14-day archiving, backlog completion markers, length limits, diary append-only rules, and commit-hash prohibitions unchecked without adding end-user token overhead.

Consequences: artifact regressions and real checkpoint drift are caught deterministically at zero token cost without modifying `support-files/validate-protocol.sh` or end-user policies; transcript-only behavior and further pilots remain deferred pending the 2027-01-10 catch-and-waiver review.

## 2026-12-11: Documentation is checked for links only, not for wording or counts (full original)

Decision: `tests/test-docs-links.sh` checks local markdown links in `README.md` and `docs/` and the `ADR-INDEX` sync; `tests/test-docs-audit.sh` keeps only the slide tooling fixtures; a docs-only change (prose under `README.md` and `docs/`, excluding `docs/ai-customization.md`, `docs/user-settings.md`, and `docs/examples/`) runs `markdownlint-cli2` and the link check instead of the full suite, plus the slide fixture when slides change.

Context: pins on retired-doc lists, release banners, word bans, live protocol counts, and README size made every doc or trigger change break unrelated tests and slowed documentation work without protecting any end-user behavior.

Consequences: `tests/test-readme-shape.sh` is removed; docs and slide prose carry no volatile counts; the customization and user-settings templates, presets, and the sync and repair fixtures that consume them stay fully tested.

## 2026-12-12: Review and fix-and-verify loops stop after 3 rounds, and the reference search replaces the CI provider list (full original)

Decision: `ai-policy-code-review.md` `## Loop Cap` stops every review loop and every fix-then-verify loop after 3 rounds, writes a stuck report (open findings, the pattern behind them, revisit the issue or the approach, one alternative), and waits for the user; unattended runs also write it to the coordination board and never merge while waiting. Plans carry `Max review rounds: 3` and reports carry `Round: N of 3`, and only the user raises the max. Round 1 is complete; rounds 2 and 3 check only earlier findings and changed text. The caller and CI search runs only when a name or path changes, with the built-in search, excluding git-ignored files and dependency folders; the CI provider list is removed. A PR or MR review runs once per request. Plans state decisions, files, and acceptance criteria, not final wording. Policy tests check sections and tokens, not sentences.

Context: shipped procedures re-reviewed until approval with no cap, and a token investigation found review loops, the v7.16.0 repo-wide search, and sentence-level test pins to be the main cost drivers.

Consequences: a stuck loop costs at most 3 rounds and tells the user why; the limit is visible in each plan and report after compaction; the user can still raise it; a text rule cannot force a weak model to stop.

## 2026-12-12: Load context does not read the diary, and diary sections stay short (full original)

Decision: `PROCEDURE LOAD-CONTEXT` reads the three state files and the coordination file and lists the daily checkpoints by filename only; the diary is read on demand, when the state files do not answer the question. `PROCEDURE WRITE-CHECKPOINT` writes short diary bullets of at most 300 characters and never copies the `Current position` block, the `Next steps` list, or the transaction log into the diary; archived progress entries go under `## Archived progress entries (>14 days)` and condensed originals under `## Condensed originals`, each appended as its own section. The checkpoint checker gains `CK-08` (an appended line over 300 characters outside those two sections and waiver lines) and `CK-09` (an appended report heading). `AGENTS.md` and the canonical diary header do not change, and existing diaries stay as they are. The diary never holds a fenced code block, a table, or a command; the checkers keep skipping `#` lines inside a fence for the older diaries that still have them.

Context: the diary is read in full at every boot, and it grew to 125 KB in a day, mostly from copied report blocks (the next-steps lists alone were 37%). A last-section read would need an `AGENTS.md` exception and a project sync, so boot stops reading the diary instead.

Consequences: boot cost no longer depends on the diary size; history questions need an on-demand diary read; a long diary bullet or a copied report block fails the checker; a project that has not pulled the new procedures keeps its old behavior.

## 2026-12-13: Questions to the user are written in plain words with an example (full original)

Decision: `ai-policy-common.md` gains `### Questions to the User` under `## Communication Standards`. A question where the user decides something with consequences (a design choice, a behavior, a scope, a trade-off, or a review finding) uses plain words, one real example, the effect of each answer, the default the AI proposes, one decision, and one recommended answer. A routine confirmation stays one line. A default never settles a decision and never replaces an approval. `## Grilling` points to the common rule and keeps its numbering, short title, and recommended-answer line.

Context: a review finding about `##` lines inside a code fence reached the user as a bare question with no example or effect, and led to extra engineering. The question came up during a review, and the thinking-modes policy loads only on a trigger, so the rule belongs in the policy that is always loaded.

Consequences: every decision question is longer and carries an example; boot reads about a dozen more bullets; no test changes, because the policy test checks only that `## Grilling` exists; the full form is bounded to decisions with consequences.

## 2026-12-13: Knowledge repair runs five files per run with its own policy (full original)

Decision: `repair knowledge files` repairs at most five files per store per run in every mode. Below 50 countable files, with no `deep` and no unfinished full pass, it takes the files the pre-scan flags (`failing` mode). At 50 or more files, or with `deep`, or until an unfinished full pass ends, it reads every file in full, flagged files first and then in filename order (`full` mode). A named target is `named` mode. Manifests under `ai/artifacts/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/` are the only memory between runs: `Mode`, `Status` (`in progress`, `complete`, `restored`), `Remaining`, and a `## Files` section with one outcome per file. A pass ends when `Remaining` is `none`. A later run skips a file whose most recent outcome is `aborted unchanged` or `cannot be split`, and a run that finds an `in progress` manifest restores its files from the backups first. The store keeps no size ceiling. The repair rules (batch rules, pass memory, pre-scan, conservation contract, manifest template) move from `ai-policy-knowledge.md` to `ai-policy-knowledge-repair.md` (`Mode: procedure`, `Load in: repair-knowledge-files`). The pre-scan adds a heading-shape check.

Context: a 58-file store of 15 KB to 30 KB files made one repair read, rewrite, and review every file, and the knowledge policy loaded the repair rules at every boot.

Consequences: a run does a fixed amount of work and a large store needs several runs. `deep` no longer audits the whole store in one pass, and duplicates across batches are found only when both files share a batch. Manifests are local and git-ignored, so a fresh clone starts a new pass. The boot-loaded knowledge policy drops from 17,569 to about 11,900 bytes. The 2026-12-08 pre-scan decision holds in `failing` mode only.

## 2026-12-14: Grilling and planning read the live files first, and map freshness has two outcomes (full original)

Decision: Grilling runs an evidence read before round 1: it reads in full the files the topic names and the live files a reference search finds for the same names, paths, keys, and triggers, and each question cites its fact. For a new stateful mechanism, grilling asks the interrupted, second-run, shrinking, and legacy or empty cases. Every plan gets a closing impact read on the draft before plan review, and the whole plan is re-read after each later edit. The codebase map is an index only. Its freshness has two advisory outcomes, fresh or changed, decided by `Last examined`, later commits in mapped paths, and the top-level and build paths. A changed map is reported to the user with an offer to rebuild it, and it is never rewritten by the check. `codebase refresh` and `examine this codebase` rebuild the map with a fresh examination that overwrites the map file, and there is no incremental refresh. A missing map is built only for an `M`, `L`, or `XL` ticket that changes code, infrastructure, or protocol files, after one question. `ai-policy-codebase-examination.md` owns the mechanics (`## Evidence Read`, `## Freshness Check`), `ai-policy-thinking-modes.md` owns the grilling behaviors, and `ai-policy-issue-management.md` owns the plan-time use (`### Evidence Reads`). Tests check headings, order, and tokens inside their section, not the words of a rule. This amends the 2026-12-08 decision on recent-change staleness.

Context: plans kept hitting conflicts and missed facts after grilling, so one plan review had 2 Critical and 21 Major findings, and a mechanism rule had edge cases found only in review rounds. A full examination before every grilling was rejected: it has no topic filter, a summary loses the exact lines, it goes stale in a long session, and it does not fit a large codebase.

Consequences: grilling and planning start with more file reads and, as expected, need fewer review rounds, which is not measured yet. A stale map can hide a change, which weakens the index and never supplies a wrong fact, and the AI helps the user decide on a rebuild instead of the rules covering every edge case. The user rebuilds a changed map with `codebase refresh`, and the check never edits a knowledge file. Map reads for filing and triage are unchanged. No boot-loaded file changes.

## 2026-12-14: Rules are added only for cases that have happened (full original)

Decision: `ai-policy-common.md` gains three bullets after the YAGNI bullet in `## Universal Engineering Standards`: add no rule, step, or check to a process or protocol for a remote edge case, meaning a case that no failure, ticket, or user request has shown; state in one line what the process does not cover and let the user decide; and keep code, tests, and every security, data-loss, or compliance case outside the rule. `ai-policy-meta.md` `### Enforcement` gains one bullet that tells protocol authors to remove a rule that guards a remote edge case. This amends no existing rule: the state questions in grilling stay as questions, and the reviewer wording about unhandled edge cases is left to the review-gate ticket.

Context: while the evidence-read change was built, its map refresh rules went through about 25 review reports, and each safety rule added to them gave the next review a new edge case to find. The user ended the loop by choosing the smallest design and asked that the protocol and its end-users carry no unnecessary rules, over-engineering, ceremony, or edge-case handling. The common policy had only the one-line YAGNI rule for functionality. The rule lives in the common policy because it applies to every end-user, and AI state stays under `ai/`, never in an external memory tool.

Consequences: the AI states a limit and asks the user instead of writing a rule for a case nobody has met. A reviewer can still flag an unhandled edge case in code until the review-gate ticket ships. The boot-loaded common policy grows by three short bullets and the meta policy by one. The rule is text for the AI, so no script proves it is followed.

## 2026-12-14: The review gate blocks on Critical and Major findings, and plan review is proportional (full original)

Decision: `ai-policy-code-review.md` blocks approval only on Critical findings (a security vulnerability or a data loss risk) and Major findings (a contradiction, a rule nothing can verify, a missed required update, a test that would break, or a defect that makes the change fail its purpose) that sit in the changed lines or the ticket scope. A security or compliance finding blocks anywhere in a file the review reads, until it is fixed or waived. A Minor finding, a Suggestion, and a finding outside both scopes is a note the author may fix, and no ticket is filed for it. Every caller of the gate inherits this. Plan review runs for a protocol change, an `L` or `XL` ticket, and an architectural change (a boundary between components, a public interface, a data model, or infrastructure). Any other plan is not reviewed and waits for the user's approval, which `PROCEDURE IMPLEMENT-PLAN` accepts in place of an `APPROVED` review. The closing impact read still runs for every plan. An acceptance criterion on protocol text is proved by a structural check or the implementation review, and an executable check stays required for a script, a validator, or a test. This amends the 2026-11-25 entries on the uniform blocking gate and the plan-quality rules, and the 2026-10-28 entry on automatic plan review.

Context: most blocking findings in recent reviews were Major, not Minor, and many were what-if cases that no failure had shown, so small changes ran through several rounds. Making Minor non-blocking alone saves little. The narrow Major list does the work, and it fits the 2026-12-14 rule against remote edge cases.

Consequences: fewer rounds are expected, which is not measured yet and is a follow-up. A reviewer can call a real defect Minor to avoid a block, and the Major case for defects limits that. A plan with no plan review relies on the user's approval and the closing impact read. The docs-only path and the baseline commit stay with their own tickets.

## 2026-12-14: A docs-only change has no plan and no review, and its definition lives in the customization file (full original)

Decision: A change that touches only the files listed under `## Docs-Only Changes` in `ai-customization.md` is a docs-only change. It runs with the ticket as its spec, with no plan, no plan review, and no implementation peer review, and it keeps the ticket, a feature branch, the listed checks, the baseline commit, and the checkpoint. The AI classifies the change from the files the ticket names, states the result in one line, and writes a plan when the work needs another file or when the user asks for one. The user's implementation request approves the baseline commit, the branch, the commits, the squash merge, and the push (the push and the pull request in `pr` mode), and no other action. The definition lives only in that customization section, so the shipped issue policy and `PROCEDURE IMPLEMENT-PLAN` carry no repository-specific path or check, and a project with no such section has no light path. The meta policy and the release practices point to the section. The whole-sentence approval pin in the issue-policy test is replaced by a section-token check. This amends the 2026-12-11 entry (the definition moves), the 2026-11-25 plan-quality entry, the 2026-11-24 entry on the implementation request, and the 2026-12-14 entry on plan review.

Context: a typo fix in a doc ran through the same plan, review loops, and baseline as production code, and the docs-only meaning sat as the same sentence in two files. The shipped policy cannot name this repository's checks, because end-user projects have neither them nor the meta policy.

Consequences: a docs-only change gets no review, so a wrong fact in a doc is caught only by the user and by the lint and link checks, and "plan it" restores the normal path. A ticket that names no file, a plan that already exists, or a missing section makes the change a normal change. Slide previews render only the changed slides. The common policy changes by one phrase in its approval line, and the baseline commit stays with its own ticket.

## 2026-12-14: The baseline chore commit is dropped, and dirty ai/ paths ride onto the feature branch (full original)

Decision: Implementation no longer commits a baseline chore commit to the trunk, and no policy or procedure names a baseline file list. A dirty path under `ai/` (plans, tickets, state, diary, knowledge, and policy files) stays dirty on the trunk and rides onto the feature branch when it opens, and the branch commit includes every `ai/` path that git reports. The AI stops and asks the user about a dirty path outside `ai/` before it opens the branch. The terminal gate stays (one commit ahead and a clean tree) and holds because the branch commit carries every `ai/` path. A post-merge change under `ai/` stays uncommitted for the next branch, and the rules against a post-merge commit and against a plan-only commit to the trunk stay. The branch-first rule of the common policy now covers files outside `ai/`, so planning under `ai/plans/` no longer conflicts with it. The exemption covers every path under `ai/`, including policy and procedure files, which ride onto the branch like any record. The text names no project setup. This amends the 2026-09-22 entry (the baseline exception goes), the 2026-10-31 entries on the bound close sequence (no baseline field) and on planning, the 2026-11-25 plan-quality entry, and the 2026-12-14 docs-only entry (no baseline commit).

Context: the baseline commit landed the plan and the ticket on the trunk before the branch opened, carried the post-merge state and diary edits because no commit may follow a merge, and needed an exact path list that broke across midnight diary boundaries. It matters only where `ai/` is tracked, as in this repository. An end-user project keeps `ai/` git-ignored or in its own repository, so nothing under `ai/` is dirty there and the rule changes nothing.

Consequences: another ticket's waiting plan or ticket file lands in the next commit and squash merge, an accepted trade-off, and the squash commit shows what rode along. Not covered, for the user to decide: deleting a branch before its merge loses the `ai/` records it carries, and a trunk pull can conflict with dirty `ai/` files. The older entries that name the baseline commit stay as history, and this entry is the record.

## 2026-11-19: The boot builds its own index and the helper is optional

Boot builds `STEP-PROTOCOL-INDEX` inline via built-in reader, glob, and search (`index-source=builtin`); `support-files/index-protocol.sh` and `validate-policy-authoring.sh --index` are dev/release tools only. (Archived on 2026-12-22 when `support-files/index-protocol.sh` was retired.)

## 2026-12-14: Tests check structure and behavior, never prose or live counts, and the policy floor is removed (full original)

Decision: this repository's dev tests check structure and behavior only: headings, section order, tokens inside a named section, trigger and mode declarations, step names, file existence, and real script behavior against fixtures. No test asserts a whole policy sentence, a prose word that no contract names, or a live count such as the number of procedures, triggers, or policies. Nine wording-only policy tests are deleted, the sixteen mixed tests lose those pins, and `tests/test-protocol-index.sh` runs the helper twice: once on the real repository, which must report no errors and no conflicts, and once on a fixture with a duplicate trigger. `support-files/validate-protocol.sh` loses its policy-count floor and keeps the guard-marker check on every policy.

Context: a reworded policy sentence broke tests that protected no behavior, the suite spent a large share of its time in one helper fixture, and a count pin failed whenever a procedure or policy was added or retired. The validators, the shape tests, and the implementation review already check policy structure. This applies to this repository only; tests in an end-user project are not governed here.

Consequences: a policy rewrite no longer breaks a test unless it changes a heading, a trigger, a mode, or a step name. Nothing fails on a policy count, so an accidentally deleted policy is caught only when something still names it. A new sentence pin can return in a later change, and no permanent test guards against it; the implementation review is the check. The 2026-12-14 entry on rules for cases that have happened stays as it is, and this entry applies it.

## 2026-12-14: The PowerShell 7 checkpoint checker is retired because development tooling runs on Linux only (full original)

Decision: the checkpoint artifact checker has one implementation, the Bash script. The PowerShell 7 copy is deleted, `tests/verify-powershell-scripts.ps1` no longer runs or parses it, and the acceptance spec names only the Bash script (two spec lines are removed and no `CK` rule changes). The validation doc lists the `CK-NN` rules without a range, so it cannot go stale again. The Windows VM and PowerShell stay for the end-user scripts and their tests only. This supersedes the archived entry of 2026-12-10 on the PowerShell checker.

Context: no end user runs the checker, so it was development tooling that needed a second copy of every rule change and a Windows run to prove it. The 2026-12-13 direction is that development work runs on Linux only.

Consequences: a rule change is made once, in the Bash checker, and nothing proves the checker under Windows. The 2027-01-10 review of the checker stays. Released announcements keep their old wording as history.

## 2026-12-14: End-user helper scripts need a Bash and a PowerShell 7 version, and maintainer tools stay Linux only (full original)

Decision: a script that syncs, backs up, or probes a user's projects or directories is an end-user helper. It has a Bash script that runs on Bash 3.2 and uses only the command options that both the GNU and the macOS tools document, with a guarded fallback or a clear error for a tool that only GNU ships, and a PowerShell 7 script with the same base name. A script that develops, validates, or publishes the protocol (the validators, the index tool, and the slide tools) is a maintainer tool and stays Linux only. A script the docs call a developer or maintainer tool is a maintainer tool. The meta policy owns the rule in `## Helper Script Authoring`; the common policy does not change. `support-files/README.md` lists every Bash script under "End-user helpers" or "Maintainer tools", and one structural test fails on an unlisted script or an end-user Bash script with no PowerShell sibling.

Context: the three end-user helpers already had both versions, a full read found no GNU-only option, and a one-time run under Bash 3.2 passed, but nothing stopped a future helper from shipping without a sibling or with a GNU-only flag. A test that searches for GNU flags was rejected because it can pass while macOS still fails, and a permanent container test was rejected because no failure has shown a need.

Consequences: macOS is not tested on real hardware or with macOS tools, and the README says so. A maintainer tool that a user runs on macOS is not covered; the index tool needs Bash 4. A new helper fails the suite until it is listed and has its sibling. This extends the 2026-11-19 entries on the backup scripts and the index helper.

## 2026-12-14: The HTML slide deck is rebuilt only when the user asks, and no test compares it with a fresh build (full original)

Decision: the AI edits the Markdown deck and the diagram sources and never rebuilds the HTML deck by itself. It rebuilds when the user asks to build, render, audit, or review the deck, because the render and the audit gate read the built HTML and not the Markdown. `ai-policy-presentation.md` states this in `## Source of Truth` and `## Review`, and the review names its gate (`support-files/audit-slides.sh`). `tests/test-docs-audit.sh` no longer fails when the committed HTML differs from a fresh build; its manifest, static SVG, judge, collector, and builder fixtures stay. This extends the 2026-11-26 and 2026-12-09 slide entries.

Context: a rebuild after every deck or diagram edit, and a test that failed without one, forced the build on every issue closure that touched a slide. The user wants the build to run on request.

Consequences: a committed HTML deck can lag the Markdown until the user asks for a rebuild, and nothing in the suite reports it. A review, render, or audit request always includes a fresh build, so the gate never inspects an old deck by accident. The policy is text for the AI, so no script proves it is followed.

## 2026-12-15: Load context reports the workflow release (full original)

Decision: `STEP-WORKFLOW-VERSION-CHECK` reads the local release with `git describe --tags --long --always --abbrev=7` and prints it in `ITEM WORKFLOW-VERSION` where the outcome lines printed the local short hash, for example `up to date (v7.29.0-4-g80b0257)`. The remote side stays a short hash. `describe` joins the read-only operations the step permits, and its output is the one captured value the step may print. An untagged clone prints the short hash only and is not skipped; a failed read takes the skip path with `revision unreadable`. This extends the 2026-11-07 entry.

Context: a short hash does not tell a user, or the person helping that user, which release the clone runs, so a report such as high token use could not be matched to the fixes that a release carries. The ticket's proposal said to skip without a tag while its acceptance criteria said to print the hash, and the acceptance criteria won.

Consequences: no new network call is added, and the line is longer. A fork with its own tags prints its own tag. The remote release is not shown, because reading it would need a fetch. The step is text for the AI, so no script proves the printed value.

## 2026-12-15: Full file reads cover protocol files and work files under 15 KB (full original)

Decision: the three `AGENTS.md` bullets Full File Reads, No Sliced Evidence, and Auditable Reads are rewritten in place. The AI reads in full at any size the protocol files (`AGENTS.md`, policies, procedures, skills), the customization file, user settings, the three state files, the coordination file, handoffs, knowledge files in the project, user, and team stores, review reports, notes, and any file a procedure step names for a full read. It reads any other file in full when the file is under 15,000 bytes, except log-like bulk data. For a file of 15,000 bytes or more, and for log-like bulk data, it reads the parts the task needs, by any method, until every needed fact is found, states the line ranges read, and concludes nothing from text it did not read. The size comes from the harness's file-info tool or the active shell's own size command, and the rule names no command. The ban on cutting command output that must be checked in full stays. The review, codebase-examination, and handoff policies, the examination guide, the workflow guide, and the slide Markdown drop their "in full" wording for work files. This amends the 2026-08-25 entry "Full file reads are an unconditional mandate". The common policy pointer lines, the boot step that measures state-file sizes, and the tests do not change.

Context: a user's reviewers read source files of 70 to 90 KB and a 115 KB product document in full, and a reviewer that reads ten such files spends over 100k tokens before it writes anything. The protocol and store files must stay whole, because the AI cannot follow a rule it has not read.

Consequences: a partial read can miss a fact outside the parts read, and the stated line ranges and the no-conclusion rule limit that; nothing proves the rule is followed. A project reaches the change only through the sync of `AGENTS.md`, so the announcement says to run it. The committed HTML slide deck keeps the old "full files" phrase until the user asks for a rebuild, which the 2026-12-14 on-request rebuild entry accepts.

## 2026-12-16: The handoff policy is a trigger plug-in that owns a fixed-shape coordination board (full original)

Decision: only an AI session that works on a handoff reads or writes the coordination board. A sub-agent the main session starts is part of that session, a reviewer never uses the board, and a solo or parallel session with no handoff has no board line. `ai-policy-handoff.md` becomes `Mode: trigger` with the triggers `handoff standards` and `claim and execute the handoff`, and the receiver no longer types `load ai-policy-handoff.md`. `PROCEDURE CREATE-HANDOFF` and `PROCEDURE BOOTSTRAP-PROJECT` still load it explicitly. The common and meta policies lose all board and handoff text except the sentence in `## Feature Development and Branch-Gating` that lets a valid handoff carry its own trunk-merge authorization. The board is a verbatim header block (what to write, what never to write, who writes, how to restore) followed by one `## Active Handoffs` list of live claims: `- [AGENT-NAME] [YYYY-MM-DDTHH:MMZ] - CLAIMED: <handoff path>`, rewritten by the receiver to `DONE: <output paths>`, and deleted by the orchestrator at checkpoint. A handoff session checks the exact header before it writes, stops and tells the user on a mismatch, and restores the board only when the user asks, keeping each live claim. The review loop stuck report goes to chat, and also to the repair report in a repair procedure, never to the board. This amends the 2026-12-08 entry on board shapes, the 2026-11-13 entry on handoffs, and the 2026-12-12 entry "Review and fix-and-verify loops stop after 3 rounds" (the board destination goes).

Context: the rules in the common and meta policies read as general, so a solo session wrote a completion line to the board during one release, and the live board held a dozen such lines. The board is a handoff channel, and the handoff policy is the one place that owns it.

Consequences: a solo session loads no board rule and writes nothing there. The header check is policy text only, so a weak model can skip it, and no validator or sync step checks it. A project keeps its old board until the user asks for a replacement, and a handoff session that finds one stops and says so. An old `DONE` line whose handoff still waits for a checkpoint is not a live claim and is not restored. `AGENTS.md` and the four state-file headers do not change, so users only pull.

## 2026-12-22: Planning requests route through the issue contract, external keys work directly, and recovery lists unloaded trigger policies (full original)

Decision: `ai-policy-common.md` `## Issue Invariant` dispatches every planning request through `PROCEDURE MANAGE-ISSUES`, requires loading the issue contract before writing any plan under `ai/plans/`, names `Plan Template` and `Close Sequence`, and runs plan review after drafting, without naming any `ai-policy-*.md` file. `ai/procedures/manage-issues.md` adds `plan the ticket`, `plan this work`, `create a plan`, and `plan ticket #N` to `## Triggers`. External ticket keys such as `PROJECT-123` are recorded directly in the plan header without creating a local stub ticket, resolving `Blocked by`, `Size`, and `Severity` via the configured host CLI or asking the user when unavailable, and falling back to scrubbed text plus the ticket URL for manual posting when no authenticated CLI exists. Every plan delivery reply names the governing procedure, policy, and review status. `ai/procedures/post-compaction-recovery.md` lists each unloaded `Mode: trigger` policy with its trigger phrases in step 6 and `STEP-RELOAD-REPORT` without auto-loading it. `AGENTS.md` and `support-files/validate-protocol.sh` stay unchanged.

Context: After context compaction, a planning request without the literal `plan the issue` trigger for an external Jira ticket wrote a free-form plan under `ai/plans/` because `ai-policy-issue-management.md` is trigger-loaded, `ai-policy-common.md` lacked a pointer to the plan contract, and post-compaction recovery did not list unloaded trigger policies.

Consequences: Downstream projects receive the fix by pulling alone because `AGENTS.md` did not change. End users still run no shell scripts or validators. Planning requests without a literal trigger rely on the always-loaded `ai-policy-common.md` pointer and the broader trigger set.

## 2026-12-22: Repair procedures write manifests, candidates, and backups only under User AI Backups Directory (full original)

Decision: `PROCEDURE REPAIR-KNOWLEDGE-FILES` and `PROCEDURE REPAIR-USER-SETTINGS` store every manifest, backup copy, and temporary candidate under **User AI Backups Directory** (`<project-prefix>/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/` for project knowledge, `user-store/knowledge-repair-<YYYY-MM-DD>_<HH-MM-SS>/` for user knowledge, and `user-store/settings-repair-<YYYY-MM-DD>_<HH-MM-SS>/` for user settings). Nothing from repair runs is written under project `ai/artifacts/`. `knowledge-repair-backups/` and `settings-repair-backups/` are retired as write targets and removed as exceptions from `ai-policy-knowledge-repair.md`, `ai-policy-user-settings.md`, and `bootstrap-project.md`. `AGENTS.md` **Backup Directory Exclusion** is extended in place (no extra lines) to allow repair and backup procedures to access their own folders inside **User AI Backups Directory**. `PROCEDURE MIGRATE-DESIGN-DOCS` keeps its move-only behavior and states the same root if it ever writes backups. Old manifests stay untouched with no legacy-read logic; `sync-agents-md.sh` and `sync-agents-md.ps1` only print a notice when old repair backup directories exist and never modify them.

Context: Repair runs previously split output between project `ai/artifacts/` and two sibling directories under `<User AI Directory>`, cluttering project directories and duplicating backup roots.

Consequences: Project `ai/artifacts/` stays free of repair clutter and one backups root governs all backups. Repair manifests no longer travel with the project, so a fresh clone starts a fresh `full` pass. Existing projects run `sync-agents-md` to get the updated `AGENTS.md` exception line.
