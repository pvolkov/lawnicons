# List SVGs added on Tip relative to Base (git name-status A).
param(
    [Parameter(Mandatory = $true)]
    [string]$Base,
    [Parameter(Mandatory = $true)]
    [string]$Tip,
    [string]$OutFile
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..\..\..\..")
Set-Location $repoRoot

$lines = git diff --name-status --diff-filter=A "$Base...$Tip" -- svgs/
$added = @()
foreach ($line in $lines) {
    if ($line -match '^A\s+(.+)$') {
        $path = $Matches[1].Trim()
        $name = [System.IO.Path]::GetFileNameWithoutExtension($path)
        $added += $name
    }
}

$added = $added | Sort-Object -Unique
Write-Output ("New SVGs: {0}" -f $added.Count)
$added | ForEach-Object { Write-Output $_ }

if ($OutFile) {
    $dir = Split-Path -Parent $OutFile
    if ($dir -and -not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
    $added | Set-Content -Path $OutFile -Encoding utf8
    Write-Output ("Wrote list: {0}" -f $OutFile)
}
