#Requires -RunAsAdministrator
# WN11-AU-000510: Configure the System event log maximum size.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\System'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
# The policy value is measured in KB.
New-ItemProperty -Path $path -Name MaxSize -Value 32768 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name MaxSize | Select-Object MaxSize
