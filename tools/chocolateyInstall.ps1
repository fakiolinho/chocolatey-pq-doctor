$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$version = '0.58.0'
$baseUrl = "https://github.com/fakiolinho/pq-doctor/releases/download/v$version"

$processor = $env:PROCESSOR_ARCHITEW6432
if (-not $processor) { $processor = $env:PROCESSOR_ARCHITECTURE }

if ($processor -eq 'ARM64') {
  $url = "$baseUrl/pq-doctor-aarch64-pc-windows-msvc.zip"
  $checksum = '50da58cfb8b6886d3b2a8ccd6f30a1e36ac6b8d6365df2abf20195c81d328911'
} else {
  $url = "$baseUrl/pq-doctor-x86_64-pc-windows-msvc.zip"
  $checksum = '752d3428dafc695162fdff3d039840405a31b14cc69a78384911e58d46badac2'
}

Install-ChocolateyZipPackage `
  -PackageName 'pq-doctor' `
  -Url $url `
  -Url64bit $url `
  -Checksum $checksum `
  -Checksum64 $checksum `
  -ChecksumType 'sha256' `
  -ChecksumType64 'sha256' `
  -UnzipLocation $toolsDir
