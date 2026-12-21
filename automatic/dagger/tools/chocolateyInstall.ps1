$ErrorActionPreference = 'Stop'

$packageName = 'dagger'
$url64       = 'https://dl.dagger.io/dagger/releases/1.0.0/dagger_v1.0.0_windows_amd64.zip'
$checksum64  = '1906713a0aa3ed8ed44ddbeeea086215a1912df0b7ca2a8fdf887c443109d0fe'

$packageArgs = @{
  packageName    = $packageName
  url64          = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path $MyInvocation.MyCommand.Definition
}
Install-ChocolateyZipPackage @packageArgs
