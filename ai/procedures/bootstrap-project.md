# PROCEDURE BOOTSTRAP-PROJECT: Empty repository

## Triggers

- bootstrap
- bootstrap using agents.md protocol

1. **STEP-ENSURE-DIRECTORIES**: Run PROCEDURE LOAD-CONTEXT, STEP-STRUCTURAL-AUDIT. It audits and idempotently creates the mandatory directories and the issue template. Then read the **User AI Directory** from the customization or use the default `[HOME]/.ai/`, and create its `settings/`, `knowledge/`, `skills/`, and `backups/` subdirectories. Leave the two repair backup directories untouched and report them as exceptions.
2. **STEP-CREATE-MISSING-FILES**: Load `ai-policy-handoff.md` from the **Workflow AI Policies Directory** and create the **Project Coordination File** from its `## Coordination Board Template` if it is missing.
3. **STEP-INITIALIZE-CUSTOMIZATION**: Create `ai-customization.md` at the project root with a `## AI Workflow Configuration` section containing a `**Workflow AI Directory**` entry pointing to the workflow repository. See `(Workflow AI Directory)/docs/ai-customization.md` for the template.
4. **STEP-INITIALIZE-STATE-FILES**: Create `ai/state/next-steps.md`, `ai/state/progress.md`, and `ai/state/context.md` in the v2 shape (the canonical block for each file copied verbatim from `ai-policy-common.md` (`### Canonical State-File Headers`); progress and next-steps chronological; context a dashboard plus an `## Active Working Context` section), and an initial daily checkpoint with the canonical daily-checkpoint block and the `# Daily Checkpoint YYYY-MM-DD` heading.
5. **STEP-GIT-SETUP**: Ensure `ai/**`, `ai-customization.md`, and `AGENTS.md` are in `.gitignore`.
6. **STEP-GIT-WORKSPACE-DETECTION**: Before offering git operations on the project root, scan for `.git` subdirectories within the project tree, excluding `ai/`. If one is found, the root is part of a larger workspace: do not treat it as its own repo, do not offer `git init`, and do not run `git log` on the root. Honor explicit workspace rules in the **Project Customization File**.
7. **STEP-AUTHOR-IDENTITY**: Resolve the author identity (project git identity, then global `~/.gitconfig`, then the user settings file). If no global `~/.gitconfig` exists, offer to create one from the common policy template. If the current directory is a git repository with an inadequate config, suggest creating one. If `git` is not available, use the settings fallback and skip the offer. Offer only; never write without approval.
8. **STEP-FINALIZE-BOOTSTRAP**: Proceed to PROCEDURE LOAD-CONTEXT.
