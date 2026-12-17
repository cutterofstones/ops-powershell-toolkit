<#
.SYNOPSIS
  Parse a simple application log and summarise error/warn/info counts.
.DESCRIPTION
  Lab/portfolio script. Works with the included samples/app.log format:
  TIMESTAMP LEVEL message
.PARAMETER Path
  Path to log file.
.EXAMPLE
  pwsh ./scripts/Parse-SampleLog.ps1 -Path ./samples/app.log
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Path
)

if (-not (Test-Path -Path $Path)) {
    Write-Error "File not found: $Path"
    exit 1
}

$counts = @{ INFO = 0; WARN = 0; ERROR = 0; OTHER = 0 }
$errors = @()

Get-Content -Path $Path | ForEach-Object {
    if ($_ -match '^\S+\s+(INFO|WARN|ERROR)\s+(.*)$') {
        $level = $Matches[1]
        $counts[$level]++
        if ($level -eq 'ERROR') { $errors += $_ }
    }
    else {
        $counts['OTHER']++
    }
}

Write-Host "=== Log summary: $Path ==="
Write-Host ("INFO : {0}" -f $counts.INFO)
Write-Host ("WARN : {0}" -f $counts.WARN)
Write-Host ("ERROR: {0}" -f $counts.ERROR)
Write-Host ("OTHER: {0}" -f $counts.OTHER)

if ($errors.Count -gt 0) {
    Write-Host "`n=== ERROR lines ==="
    $errors | ForEach-Object { Write-Host $_ }
}

exit 0
