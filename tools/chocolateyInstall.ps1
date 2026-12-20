$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$version = '0.28.0'
$baseUrl = "https://github.com/fakiolinho/pq-doctor/releases/download/v$version"

$processor = $env:PROCESSOR_ARCHITEW6432
if (-not $processor) { $processor = $env:PROCESSOR_ARCHITECTURE }

if ($processor -eq 'ARM64') {
  $url = "$baseUrl/pq-doctor-aarch64-pc-windows-msvc.zip"
  $checksum = 'e5765bc14a4244c1d38e62aa00f7077a87a32461bbc72a87960b5519ff58f3d8'
} else {
  $url = "$baseUrl/pq-doctor-x86_64-pc-windows-msvc.zip"
  $checksum = '9d758026522aa108c01e13d279a097331aadf8c7837e676ce63c12fd6fde2cbb'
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
