# Setup

## Windows path formats

File-manipulation tools on Windows require absolute paths (`C:\path\to\file`).

- Git Bash POSIX: `/c/Users/` → `C:\Users\`
- WSL POSIX: `/mnt/c/Users/` → `C:\Users\`

## Platforms

The helper scripts in `support-files/` (sync, backup, and the path probe) come in two versions with the same name.

- **Linux, macOS, and Git Bash**: the `.sh` script. It targets Bash 3.2, the version macOS ships, and uses only command options that both the GNU and the macOS tools support. It is tested on Linux, not on macOS hardware.
- **Windows**: the `.ps1` script under PowerShell 7 (`pwsh`). The sync script and the path probe were also verified on Windows PowerShell 5.1; `backup-ai.ps1` needs PowerShell 7.
- The validators and slide tools are maintainer tools and run on Linux only. You do not need them to use the workflow.

## Manual setup

- Manually create your **User AI Directory** structure. The default is `[HOME]/.ai/`, resolved from `User AI Directory` in `ai-customization.md`.
- Create a personal settings file (e.g., `user-settings.md`) in the **User AI Settings Directory**. This file holds your personal preferences, tool configurations, and cross-project context that the AI fully loads at every session start.
- **Reading the protocol**: Open `AGENTS.md` with the assistant's built-in file-read tool. If a client hides a git-ignored path, use the reported fallback in `AGENTS.md`; never treat the file as unreadable.

## Kilo Code Setup

Kilo Code is the recommended VS Code extension for this workflow.

1. Install VS Code, then install the Kilo Code extension from the Marketplace.
2. Open Kilo Code and choose a provider. See the [provider guide](ai-provider-selection-guide.md) if you are unsure.
3. Paste the provider API key and choose a model.
4. Open the project root with `AGENTS.md` and `ai-customization.md`, then run `"bootstrap using AGENTS.md protocol"`.
5. Start each session with `"load context using AGENTS.md protocol"`.

## How It Works

```text
Simple-AI-Workflow/              Your Project/
|-- AGENTS.md            -->     |-- AGENTS.md
|-- ai-customization.md  -->     |-- ai-customization.md
|-- ai/policies/                 |-- ai/ (state, notes, issues, skills)
|-- ai/procedures/               |-- src/
|-- ai/skills/                   |
|-- docs/                        |-- ...
|-- support-files/
```

The clone holds the workflow, the policy and procedure store, and the workflow skills. The project copies `AGENTS.md` and `ai-customization.md`. The procedure modules stay in the clone and load from `(Workflow AI Directory)/ai/procedures/`.

## Initialize a new project

Use `--init` to scaffold a new project root from a role preset. Init writes only `AGENTS.md` and `ai-customization.md`; it creates no `ai/` directory, copies no skills, and does not run bootstrap.

1. Pick a role from the [presets table](ai-customization-guide.md#11-presets-by-role).
2. Run init from the clone:
   - Linux or Git Bash: `./support-files/sync-agents-md.sh --init --target-path ~/Projects/new-project --role web-developer`
   - Windows PowerShell: `.\support-files\sync-agents-md.ps1 -Init -TargetPath 'C:\Users\<you>\Projects\new-project' -Role web-developer`
3. Start an AI session in the new project and run `"bootstrap using AGENTS.md protocol"`.

To see the available roles, run `./support-files/sync-agents-md.sh --list-presets` (Bash) or `.\support-files\sync-agents-md.ps1 -ListPresets` (PowerShell). The list reads the live `docs/examples/customization-presets/` directory; the guide table documents the same roles.

Add `--dry-run` (Bash) or `-WhatIf` (PowerShell) to preview the two writes.

The target directory may contain other files and subdirectories. Init refuses when `AGENTS.md` or `ai-customization.md` already exists, when either path is a symlink, when the target is the workflow clone or inside it, or when the target is not a directory. Init exits 0 on success, 2 for validation errors, and 1 when it refuses an existing project or a packaging check fails.

## Updating an Existing Project

1. Run a checkpoint in the project and close the assistant.
2. In the clone, run `git pull`.
3. Check the release announcement in `docs/announcements/`. A release that changes `AGENTS.md` says to run the sync; a release that does not says that pulling is enough, because the policies and procedures load from the clone.
4. When the announcement asks for it, run the sync script from the clone:
   - Linux or Git Bash: `./support-files/sync-agents-md.sh --source ./AGENTS.md --target-path ~/Projects`
   - Windows PowerShell: `.\support-files\sync-agents-md.ps1 -Source '.\AGENTS.md' -TargetPath 'C:\Users\<you>\Projects'`
5. Reopen the project and run `"load context using AGENTS.md protocol"`. The proof of load prints the release of your clone, for example `up to date (v7.31.1-0-gb985fd0)`, and tells you when a pull is available.
6. After an upgrade that changed the knowledge rules, run `"repair knowledge files"` once in each project; add `user` for your user knowledge or `both` for both stores. A run repairs at most five files, so run it again until it reports `pass complete`. The repair can use a lot of tokens: run it outside your focus time and on a lower-cost model.

The sync script updates `AGENTS.md`, checks or creates `ai-customization.md`, adds `## Merge Policy` when it is missing, and migrates the state layout. Sync does not create `AGENTS.md` for a new project; use `--init` for that. The sync script does not copy skills.

## Restoring from a Backup

- To recover accidentally deleted project AI files, run `"restore ai"` in your project directory. It locates the latest matching archive in `<User AI Directory>/backups/`, warns if the backup is older than 24 hours or older than live workspace state, checks entries before unpacking, and restores missing files by default after confirmation.
- When moving to a new computer, copy your `<User AI Directory>` (`~/.ai/`) and project folders, clone `Simple-AI-Workflow`, and update `Workflow AI Directory` in `ai-customization.md` if the clone path changed.
