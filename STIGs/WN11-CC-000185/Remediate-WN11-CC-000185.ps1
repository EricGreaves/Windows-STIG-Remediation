#Requires -RunAsAdministrator
# WN11-CC-000185: Prevent AutoRun commands.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name NoAutorun -Value 1 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name NoAutorun | Select-Object NoAutorun
