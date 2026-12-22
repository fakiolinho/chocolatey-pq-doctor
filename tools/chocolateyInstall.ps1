$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$version = '0.34.0'
$baseUrl = "https://github.com/fakiolinho/pq-doctor/releases/download/v$version"

$processor = $env:PROCESSOR_ARCHITEW6432
if (-not $processor) { $processor = $env:PROCESSOR_ARCHITECTURE }

if ($processor -eq 'ARM64') {
  $url = "$baseUrl/pq-doctor-aarch64-pc-windows-msvc.zip"
  $checksum = '76746ce56d161f261508f93e31e30b7acac45c5ee0919ca9289e0d4f158a2b99'
} else {
  $url = "$baseUrl/pq-doctor-x86_64-pc-windows-msvc.zip"
  $checksum = '311ee8ed4e7d3e9268cfeb61b11015cca8409530d5d2c15388beed1f10b4ca05'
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
