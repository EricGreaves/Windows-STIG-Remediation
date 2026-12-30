#Requires -RunAsAdministrator
# WN11-CC-000010: Disable lock-screen slide shows.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name NoLockScreenSlideshow -Value 1 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name NoLockScreenSlideshow | Select-Object NoLockScreenSlideshow
