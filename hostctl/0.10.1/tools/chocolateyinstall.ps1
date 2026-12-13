$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/guumaster/hostctl/releases/download/v0.10.1/hostctl_0.10.1_windows_64-bit.zip'
  checksum64     = '1a0e7b9725d3a516d001b01933a488fc34e2c6f04b673dffb06b51cb596b1d92'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
# Chocolatey automatically creates a shim for tools\hostctl.exe
