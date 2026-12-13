# Runs before upgrade and uninstall: stop the WarpDL background daemon
# so warpdl.exe is not locked when Chocolatey replaces or removes it.
$ErrorActionPreference = 'Continue'

$exe = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) 'warpdl.exe'
if (Test-Path $exe) {
  try {
    & $exe stop-daemon 2>&1 | Out-Null
  } catch {
    Write-Warning "Could not stop the WarpDL daemon: $($_.Exception.Message)"
  }
}
