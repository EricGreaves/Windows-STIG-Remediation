#Requires -RunAsAdministrator
# WN11-CC-000326: Enable PowerShell script block logging.
$ErrorActionPreference = 'Stop'
$path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging'
if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}
New-ItemProperty -Path $path -Name EnableScriptBlockLogging -Value 1 -PropertyType DWord -Force | Out-Null
Get-ItemProperty -Path $path -Name EnableScriptBlockLogging | Select-Object EnableScriptBlockLogging
