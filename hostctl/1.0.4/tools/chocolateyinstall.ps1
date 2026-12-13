$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/guumaster/hostctl/releases/download/v1.0.4/hostctl_1.0.4_windows_64-bit.zip'
  checksum64     = 'f38bbcb4a3dde2dc5be8bef98eb30928cd6e84ba4c4e283d9c958fbf1d3ef627'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
# Chocolatey automatically creates a shim for tools\hostctl.exe
