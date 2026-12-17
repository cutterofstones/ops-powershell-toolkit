# ops-powershell-toolkit

[![CI](https://github.com/cutterofstones/ops-powershell-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/cutterofstones/ops-powershell-toolkit/actions/workflows/ci.yml)


**Why it matters:** same on-call habits in PowerShell — triage a noisy log and gate on a backup health signal with exit codes monitors understand.

Small **PowerShell ops scripts** for portfolio / lab use: parse logs and check a fake backup health signal.

These are **sanitised demos** — not production tooling from any employer.

## When you’d use this

| Situation | Script |
|-----------|--------|
| Incident: noisy log, need ERROR/WARN counts fast | `Parse-SampleLog.ps1` |
| Confirm a backup job looks healthy before you walk away | `Test-BackupSignal.ps1` |
| Teach/demo the ops pattern: read signal → decide → exit 0/1 (monitors/CI care about exit codes) | both |

Same habits show up in real ops: log triage during outages, backup/restore checks, and health gates in automation.

## Requirements

- **Windows (easiest):** built-in **Windows PowerShell 5.1** is enough — you do **not** need `pwsh`
- **Optional:** [PowerShell 7+](https://learn.microsoft.com/powershell/scripting/install/installing-powershell) (`pwsh`) on Windows, Mac, or Linux

If Windows says scripts are disabled, allow them for **this window only**:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

## Test it (Windows PowerShell)

Clone or download the repo, then open PowerShell **in the repo folder** (you should see `scripts` and `samples` when you run `dir`):

```powershell
cd $HOME\Downloads\ops-powershell-toolkit
# if you downloaded the ZIP, the folder may be named ops-powershell-toolkit-main

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\scripts\Parse-SampleLog.ps1 -Path .\samples\app.log

.\scripts\Test-BackupSignal.ps1 -StatusPath .\samples\backup-status.json
echo $LASTEXITCODE

.\scripts\Test-BackupSignal.ps1 -StatusPath .\samples\backup-status-ok.json
echo $LASTEXITCODE
```

**Expect:**

- Log summary with **2 ERROR** lines  
- Failed backup sample → `FAIL` messages, exit code **1**  
- Healthy backup sample → `OK: backup signal healthy`, exit code **0**

### Alternative: PowerShell 7 (`pwsh`)

If you installed PowerShell 7:

```powershell
pwsh .\scripts\Parse-SampleLog.ps1 -Path .\samples\app.log
pwsh .\scripts\Test-BackupSignal.ps1 -StatusPath .\samples\backup-status.json
```

## What's inside

| Script | Purpose |
|--------|---------|
| `scripts/Parse-SampleLog.ps1` | Count INFO/WARN/ERROR in a simple log |
| `scripts/Test-BackupSignal.ps1` | Read JSON backup status; fail if not Success or low disk |

| Sample | Purpose |
|--------|---------|
| `samples/app.log` | Demo application log |
| `samples/backup-status.json` | Unhealthy backup (should fail) |
| `samples/backup-status-ok.json` | Healthy backup (should pass) |

## Author

cutterofstones
