# ops-powershell-toolkit

Small **PowerShell ops scripts** for portfolio / lab use: parse logs and check a fake backup health signal.

These are **sanitised demos** — not production tooling from any employer.

## Requirements

- [PowerShell 7+](https://learn.microsoft.com/powershell/scripting/install/installing-powershell) (`pwsh`)
- Or Windows PowerShell 5.1 (`powershell`) for most scripts

## Test it

```bash
cd ops-powershell-toolkit

# Summarise sample app log (expect ERROR count = 2)
pwsh ./scripts/Parse-SampleLog.ps1 -Path ./samples/app.log

# Backup signal should FAIL (exit code 1)
pwsh ./scripts/Test-BackupSignal.ps1 -StatusPath ./samples/backup-status.json
echo Exit: $?

# Healthy signal should OK (exit code 0)
pwsh ./scripts/Test-BackupSignal.ps1 -StatusPath ./samples/backup-status-ok.json
echo Exit: $?
```

On Windows without `pwsh`, use `powershell -File ...` instead.

## What's inside

| Script | Purpose |
|--------|---------|
| `scripts/Parse-SampleLog.ps1` | Count INFO/WARN/ERROR in a simple log |
| `scripts/Test-BackupSignal.ps1` | Read JSON backup status; fail if not Success or low disk |

## Author

Matthew Gray (`cutterofstones`) — built for learning and job applications.
