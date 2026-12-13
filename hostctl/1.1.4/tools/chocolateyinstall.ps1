$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/guumaster/hostctl/releases/download/v1.1.4/hostctl_1.1.4_windows_64-bit.zip'
  checksum64     = '81a1f26f70ee7c60a3e1c6d50f745b538086168a591bef5d8e330d21cedc32aa'
  checksumType64 = 'sha256'
}

# Use the native ARM64 build on Windows on ARM
$arch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
if ($arch -eq 'ARM64') {
  $packageArgs.url64bit   = 'https://github.com/guumaster/hostctl/releases/download/v1.1.4/hostctl_1.1.4_windows_arm64.zip'
  $packageArgs.checksum64 = '98c130eb695be6e1ae039ae7db40f5452a044a67932c821e42476b86f18ee583'
}

Install-ChocolateyZipPackage @packageArgs
# Chocolatey automatically creates a shim for tools\hostctl.exe
