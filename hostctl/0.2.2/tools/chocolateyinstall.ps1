$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/guumaster/hostctl/releases/download/v0.2.2/hostctl_0.2.2_windows_64-bit.zip'
  checksum64     = '043a01eb16a5e7310a1653658da8eb7aa2e4403c664ef8b44e02958f01610b9c'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
# Chocolatey automatically creates a shim for tools\hostctl.exe
