$ErrorActionPreference = 'Stop'

$packageName = 'aztfexport'
$url32       = 'https://github.com/Azure/aztfexport/releases/download/v0.21.1/aztfexport_v0.21.1_windows_386.zip'
$url64       = 'https://github.com/Azure/aztfexport/releases/download/v0.21.1/aztfexport_v0.21.1_windows_amd64.zip'
$checksum32  = '13bfea9323df72a2c7c1d134f4bdbe0a6f8c80e752919e830d6742105d49e4b3'
$checksum64  = '4d50ec83f3031b5afac1d94a32c61510a09ba86d15102b76da2064b64fc2806b'

$packageArgs = @{
  packageName    = $packageName
  url            = $url32
  url64Bit       = $url64
  checksum       = $checksum32
  checksum64     = $checksum64
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  unzipLocation  = Split-Path $MyInvocation.MyCommand.Definition
}
Install-ChocolateyZipPackage @packageArgs
