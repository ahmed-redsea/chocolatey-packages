# Packs every version, oldest first. Run from this folder in PowerShell.
# Add -Push to also push each .nupkg to the Chocolatey community repo
# (set your key first: choco apikey --key <KEY> --source https://push.chocolatey.org/)
param([switch]$Push)
$ErrorActionPreference = 'Stop'
$id  = 'warpdl'
$out = Join-Path $PSScriptRoot 'nupkg'
New-Item -ItemType Directory -Force $out | Out-Null
foreach ($v in Get-Content (Join-Path $PSScriptRoot 'versions.txt')) {
  if (-not $v) { continue }
  Write-Host "== $id $v" -ForegroundColor Cyan
  choco pack (Join-Path $PSScriptRoot "$v\$id.nuspec") --outputdirectory $out
  if ($LASTEXITCODE -ne 0) { throw "pack failed for $v" }
  if ($Push) {
    choco push (Join-Path $out "$id.$v.nupkg") --source https://push.chocolatey.org/
    if ($LASTEXITCODE -ne 0) { throw "push failed for $v" }
  }
}
