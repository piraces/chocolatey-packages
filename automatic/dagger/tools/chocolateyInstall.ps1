$ErrorActionPreference = 'Stop'

$packageName = 'dagger'
$url64       = 'https://dl.dagger.io/dagger/releases/1.0.1/dagger_v1.0.1_windows_amd64.zip'
$checksum64  = '6da4d1c50e4db4a5d10f6572fba7572b7bc9a18a379cd905b99193960ee8b0a7'

$packageArgs = @{
  packageName    = $packageName
  url64          = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path $MyInvocation.MyCommand.Definition
}
Install-ChocolateyZipPackage @packageArgs
