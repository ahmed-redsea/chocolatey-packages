$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/warpdl/warpdl/releases/download/v1.5.4/warpdl_1.5.4_windows_amd64.zip'
  checksum64     = '5b3a0e8dacbbf1f27027f89b2ea98eb90c5c5f72cabb57fdbb4bc7a8077b9780'
  checksumType64 = 'sha256'
}

# Use the native ARM64 build on Windows on ARM
$arch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
if ($arch -eq 'ARM64') {
  $packageArgs.url64bit   = 'https://github.com/warpdl/warpdl/releases/download/v1.5.4/warpdl_1.5.4_windows_arm64.zip'
  $packageArgs.checksum64 = 'a729a6ef86837322ea98b0c69ff5b0488334c0549c120f782fc58a7cde92c5e9'
}

Install-ChocolateyZipPackage @packageArgs
# Chocolatey automatically creates a shim for tools\warpdl.exe
