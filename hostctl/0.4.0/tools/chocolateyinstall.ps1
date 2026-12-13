$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/guumaster/hostctl/releases/download/v0.4.0/hostctl_0.4.0_windows_64-bit.zip'
  checksum64     = 'e0303ccdbc89f748ab508e521b28d5be7be79dd4fefd0f216ac54389bcb60182'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
# Chocolatey automatically creates a shim for tools\hostctl.exe
