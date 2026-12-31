#Requires -RunAsAdministrator
# WN11-CC-000190: Disable AutoPlay for all drives.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name NoDriveTypeAutoRun -Value 255 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name NoDriveTypeAutoRun | Select-Object NoDriveTypeAutoRun
