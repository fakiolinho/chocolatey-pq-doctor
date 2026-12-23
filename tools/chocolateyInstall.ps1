$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$version = '0.52.0'
$baseUrl = "https://github.com/fakiolinho/pq-doctor/releases/download/v$version"

$processor = $env:PROCESSOR_ARCHITEW6432
if (-not $processor) { $processor = $env:PROCESSOR_ARCHITECTURE }

if ($processor -eq 'ARM64') {
  $url = "$baseUrl/pq-doctor-aarch64-pc-windows-msvc.zip"
  $checksum = '937c72990f612b52ce6d804f0732ab4ac763d6b583246cbe91d088ee659fb34f'
} else {
  $url = "$baseUrl/pq-doctor-x86_64-pc-windows-msvc.zip"
  $checksum = 'ca5d80c76e4273cc6d1041e4f69f59e59069cf19c50c298e48f54f0c3c511b82'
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
