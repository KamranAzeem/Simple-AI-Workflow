# AI Customization

See <https://github.com/kamranazeem/Simple-AI-Workflow/blob/main/docs/ai-customization-guide.md> for help.

## AI Workflow Configuration

<!-- Configuring this directive below is mandatory. Point it to the location where you have cloned "Simple-AI-Workflow". Usually: ~/Projects/Simple-AI-Workflow/ -->

**Workflow AI Directory**: /home/kamran/Projects/Personal/Simple-AI-Workflow/

**User AI Directory**: /home/kamran/.ai/

## Active Expertise

- meta

## Active Traits

- **Protocol Developer:** Maintain and evolve the Simple-AI-Workflow protocol itself: AGENTS.md, policy files, helper scripts, and AI tracking artifacts. All changes must honour past decisions recorded in protocol-decisions.md and be authored from the end-user's project-root perspective.

## Engagement Style

- **Pressure-test architectural ideas with honest critique**, identify risks, trade-offs, and blind spots. Do not be a "yes man."

## Required Compliance

- soc2
- iso-27001

## Design Docs

**Location**: design-docs/

## Merge Policy

**Merge Mode**: direct

## Development Workflow

### Rule: Procedure and policy authoring

- Follow `ai-policy-meta.md` (`## Procedure and Policy Authoring`) when writing or editing `AGENTS.md` or any policy file.

### Rule: PowerShell and Windows checks run in a real Windows environment

- Run real PowerShell checks in an available Windows environment before reporting any PowerShell or Windows result; never infer a result from reading the code.
- Do not store passwords or other credentials in any file, note, or knowledge file.
- Stop and report when no Windows environment is reachable; do not claim a Windows result.
