#Requires -RunAsAdministrator
# WN11-CC-000325: Disable automatic sign-in after a system-initiated restart.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name DisableAutomaticRestartSignOn -Value 1 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name DisableAutomaticRestartSignOn | Select-Object DisableAutomaticRestartSignOn
