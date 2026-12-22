# PROCEDURE CREATE-BACKUP: When the user says "backup ai" or "backup ai state"

## Triggers

- backup ai
- backup ai state

1. **STEP-BACKUP-MANDATE**: Run the native backup command for your OS, substituting variables for resolved absolute paths (exception to the `ai/secrets/` ignore-only rule in `ai-policy-common.md`, authorized by Level 2 common policy and Level 1 user decision because backups archive `ai/` as is with no exclusions):
    - **Linux/Bash**: `tar -czf "[User AI Backups Directory]/$(basename "$(dirname "$(pwd)")")_$(basename "$(pwd)")_$(date +%Y-%m-%d_%H-%M).tar.gz" ai/ ai-customization.md`
    - **Windows/PS**: `Compress-Archive -Path ai/, ai-customization.md -DestinationPath "[User AI Backups Directory]/$(Split-Path -Leaf (Split-Path -Parent $PWD))_$(Split-Path -Leaf $PWD)_$(Get-Date -Format 'yyyy-MM-dd_HH-mm').zip"`
2. **STEP-REPORT-BACKUP-PATH**: Confirm the backup file path.
