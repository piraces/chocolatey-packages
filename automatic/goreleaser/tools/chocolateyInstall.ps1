$ErrorActionPreference = 'Stop'

$packageName = 'goreleaser'
$url32       = 'https://github.com/goreleaser/goreleaser/releases/download/v2.20.5/goreleaser_Windows_i386.zip'
$url64       = 'https://github.com/goreleaser/goreleaser/releases/download/v2.20.5/goreleaser_Windows_x86_64.zip'
$checksum32  = '174bcb9f38bb2c5ec745ff1155e78360615dfc36c41b9aecae244eda85aefeac'
$checksum64  = '0fc5d2d9b4d4fb28c624a6f3b046b56c452506338ba2db5f616ce839994c9fb8'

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

