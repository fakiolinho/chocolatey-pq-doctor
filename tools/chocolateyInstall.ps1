$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$version = '0.49.0'
$baseUrl = "https://github.com/fakiolinho/pq-doctor/releases/download/v$version"

$processor = $env:PROCESSOR_ARCHITEW6432
if (-not $processor) { $processor = $env:PROCESSOR_ARCHITECTURE }

if ($processor -eq 'ARM64') {
  $url = "$baseUrl/pq-doctor-aarch64-pc-windows-msvc.zip"
  $checksum = 'a47041af807a1278e9282b134342e1318afeabb89eac19fdb78091497a249f1f'
} else {
  $url = "$baseUrl/pq-doctor-x86_64-pc-windows-msvc.zip"
  $checksum = '616b80731a0222b3e789ed16ea7bffa78dcd728623760dc0df553b0650eb8e2c'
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
