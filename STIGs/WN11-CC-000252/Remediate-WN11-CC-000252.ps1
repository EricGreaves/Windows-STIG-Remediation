#Requires -RunAsAdministrator
# WN11-CC-000252: Disable Windows Game Recording and Broadcasting.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name AllowGameDVR -Value 0 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name AllowGameDVR | Select-Object AllowGameDVR
