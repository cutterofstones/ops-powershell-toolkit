<#
.SYNOPSIS
  Demo "backup health" checker against a JSON status file.
.DESCRIPTION
  Mimics the ops habit: read a status artefact, decide healthy vs fail.
  Not connected to any real backup product — portfolio/lab only.
.PARAMETER StatusPath
  Path to JSON like samples/backup-status.json
.EXAMPLE
  pwsh ./scripts/Test-BackupSignal.ps1 -StatusPath ./samples/backup-status.json
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$StatusPath
)

if (-not (Test-Path $StatusPath)) {
    Write-Error "Status file not found: $StatusPath"
    exit 2
}

$status = Get-Content -Raw -Path $StatusPath | ConvertFrom-Json
$ok = $true

Write-Host "=== Backup signal check ==="
Write-Host ("Job     : {0}" -f $status.jobName)
Write-Host ("LastRun : {0}" -f $status.lastRunUtc)
Write-Host ("Result  : {0}" -f $status.result)
Write-Host ("FreeGB  : {0}" -f $status.freeSpaceGb)

if ($status.result -ne 'Success') {
    Write-Host "FAIL: result is not Success" -ForegroundColor Red
    $ok = $false
}
if ([double]$status.freeSpaceGb -lt 5) {
    Write-Host "FAIL: free space below 5 GB threshold" -ForegroundColor Red
    $ok = $false
}

if ($ok) {
    Write-Host "OK: backup signal healthy" -ForegroundColor Green
    exit 0
}
exit 1
