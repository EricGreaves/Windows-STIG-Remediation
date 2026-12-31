#Requires -RunAsAdministrator
# WN11-CC-000310: Prevent users from changing Windows Installer options.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Installer'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name EnableUserControl -Value 0 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name EnableUserControl | Select-Object EnableUserControl
