$ErrorActionPreference = 'Stop'

$packageName = 'goreleaser'
$url32       = 'https://github.com/goreleaser/goreleaser/releases/download/v2.20.7/goreleaser_Windows_i386.zip'
$url64       = 'https://github.com/goreleaser/goreleaser/releases/download/v2.20.7/goreleaser_Windows_x86_64.zip'
$checksum32  = '90ee7ef81c44a67cc62abc181a89a0eb6353df28c4f9177d5b90df241fc94f6b'
$checksum64  = '7c8eec455ecc93437efc4ce64c17d5f59a90f290f6b6c9b98cd91c94954d0c92'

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

