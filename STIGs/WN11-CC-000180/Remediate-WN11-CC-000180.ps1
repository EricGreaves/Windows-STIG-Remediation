#Requires -RunAsAdministrator
# WN11-CC-000180: Disable AutoPlay for non-volume devices.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name NoAutoplayfornonVolume -Value 1 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name NoAutoplayfornonVolume | Select-Object NoAutoplayfornonVolume
