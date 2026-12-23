# Installs only the Toolkit Hub, for the current user. The tools are then chosen inside Revit.
# This folder is the library: the Hub keeps reading it for tools and updates, so do not move it afterwards.
param([string]$Source)
$ErrorActionPreference = 'Stop'
if (-not $Source) {
  $Source = $PSScriptRoot
  $remote = $true
  if ($Source -match '^[A-Za-z]:') {
    $disk = $null
    try { $disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$($Source.Substring(0, 2))'" } catch { }
    if ($disk -and $disk.DriveType -ne 4) { $remote = $false }
    # A drive letter can differ between computers and sessions, so keep the real network address behind it.
    if ($disk.ProviderName -and (Test-Path -LiteralPath ($disk.ProviderName + $Source.Substring(2)))) { $Source = $disk.ProviderName + $Source.Substring(2) }
  }
  # web.txt holds the internet address of the same library, for when this folder is out of reach.
  # A copy downloaded to this computer never changes, so there the internet address is used alone.
  $web = Join-Path $PSScriptRoot 'web.txt'
  if (Test-Path -LiteralPath $web) { $a = (Get-Content -LiteralPath $web -Raw).Trim(); if ($a) { if ($remote) { $Source += ";$a" } else { $Source = $a } } }
}
if (Get-Process Revit -ErrorAction SilentlyContinue) { Write-Host 'Revit is open. Save your work, close Revit, then run this file again.'; exit 1 }
$hub = (Get-Content -LiteralPath (Join-Path $PSScriptRoot 'catalog.json') -Raw -Encoding UTF8 | ConvertFrom-Json).hub
$root = Join-Path $env:APPDATA 'StructuralToolkit'; $done = 0
foreach ($f in $hub.files) {
  $r = $f.revit; $addins = Join-Path $env:APPDATA "Autodesk\Revit\Addins\$r"
  if (-not (Test-Path -LiteralPath $addins) -and -not (Test-Path -LiteralPath "$env:ProgramFiles\Autodesk\Revit $r\Revit.exe")) { continue }
  $from = Join-Path $PSScriptRoot $f.path
  if ((Get-FileHash -LiteralPath $from -Algorithm SHA256).Hash -ne $f.sha256) { Write-Host "Revit ${r}: the Hub file does not match the library list. Copy the library again."; exit 1 }
  $dir = Join-Path $root "hub\$r\app\$($hub.version)"; $dll = Join-Path $dir 'StructuralToolkit.Hub.dll'
  New-Item -ItemType Directory -Force $dir, $addins | Out-Null
  Copy-Item -LiteralPath $from -Destination $dll -Force
  Unblock-File -LiteralPath $dll
  $xml = @"
<?xml version="1.0" encoding="utf-8" standalone="no"?>
<RevitAddIns>
  <AddIn Type="Application">
    <Name>Structural Toolkit</Name>
    <Assembly>$([Security.SecurityElement]::Escape($dll))</Assembly>
    <AddInId>7C1E5B0A-93D4-4F6E-8A27-5D0B6E1F4C92</AddInId>
    <FullClassName>StructuralToolkit.Hub.HubApp</FullClassName>
    <VendorId>STKT</VendorId>
    <VendorDescription>Structural Toolkit for Revit</VendorDescription>
  </AddIn>
</RevitAddIns>
"@
  [IO.File]::WriteAllText((Join-Path $addins 'StructuralToolkit.addin'), $xml, (New-Object Text.UTF8Encoding $false))
  # The first release was one file with all tools; the Hub replaces it.
  $old = Join-Path $addins 'StructuralToolkit\StructuralToolkit.dll'
  if (Test-Path -LiteralPath $old) { Remove-Item -LiteralPath $old }
  Write-Host "Toolkit Hub $($hub.version) installed for Revit $r"; $done++
}
if ($done -eq 0) { Write-Host 'No Revit 2024, 2025, 2026 or 2027 was found. Nothing was installed.'; exit 1 }
[IO.File]::WriteAllText((Join-Path $root 'source.txt'), $Source, (New-Object Text.UTF8Encoding $false))
Write-Host "Library: $Source"
Write-Host 'Open Revit, go to the Structural Toolkit tab and press Toolkit Hub.'
