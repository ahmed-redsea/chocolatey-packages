$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/guumaster/hostctl/releases/download/v0.9.0/hostctl_0.9.0_windows_64-bit.zip'
  checksum64     = '8b8a0f8c15deacd303a2872725f8294455e9f95ace00759d439106a7241a55d5'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
# Chocolatey automatically creates a shim for tools\hostctl.exe
