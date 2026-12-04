$ErrorActionPreference = 'Stop'

$packageName = 'goreleaser'
$url32       = 'https://github.com/goreleaser/goreleaser/releases/download/v2.20.4/goreleaser_Windows_i386.zip'
$url64       = 'https://github.com/goreleaser/goreleaser/releases/download/v2.20.4/goreleaser_Windows_x86_64.zip'
$checksum32  = 'f9512350b15894cd09a12769b64d2a767fd4fee14185096ef1675bbd13102415'
$checksum64  = '3b5e25996943988bf3046cc040876783f640f0ba98ae1a1abb1efd71845a1e03'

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

