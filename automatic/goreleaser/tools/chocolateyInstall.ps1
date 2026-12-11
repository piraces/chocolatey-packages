$ErrorActionPreference = 'Stop'

$packageName = 'goreleaser'
$url32       = 'https://github.com/goreleaser/goreleaser/releases/download/v2.20.6/goreleaser_Windows_i386.zip'
$url64       = 'https://github.com/goreleaser/goreleaser/releases/download/v2.20.6/goreleaser_Windows_x86_64.zip'
$checksum32  = 'de1c3d68c11a5b74c6f4c0dc61d7a6bbb783ae8e04f73efa22f74af5fe1f8549'
$checksum64  = '1c0a7e20eda1e5c03218fc115b4da21044f1657281b1b459dc36fa2fd5b787b2'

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

