$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/guumaster/hostctl/releases/download/v1.1.3/hostctl_1.1.3_windows_64-bit.zip'
  checksum64     = 'abf76e28456a474563e85b91d98971de2f38e37814fe5cd3e32391caec6c2bf2'
  checksumType64 = 'sha256'
}

# Use the native ARM64 build on Windows on ARM
$arch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
if ($arch -eq 'ARM64') {
  $packageArgs.url64bit   = 'https://github.com/guumaster/hostctl/releases/download/v1.1.3/hostctl_1.1.3_windows_arm64.zip'
  $packageArgs.checksum64 = 'a384f975241615fdc1fd0e3102b2b6c617723926df7a15cf7c50427c72d15c3e'
}

Install-ChocolateyZipPackage @packageArgs
# Chocolatey automatically creates a shim for tools\hostctl.exe
