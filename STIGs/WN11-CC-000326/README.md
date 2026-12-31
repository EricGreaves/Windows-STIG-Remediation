# WN11-CC-000326

PowerShell script block logging must be enabled on Windows 11.

## Remediation

Run Remediate-WN11-CC-000326.ps1 in elevated PowerShell. It sets EnableScriptBlockLogging to DWORD 1 under HKLM\SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging.

## Validation

Tenable Windows Compliance Checks reported Failed before remediation and Passed after the rescan. PowerShell confirmed EnableScriptBlockLogging = 1. The fail, PowerShell, and pass screenshots are in the evidence archive.

On managed systems, configure the corresponding Group Policy or MDM policy to maintain the setting. Script block logs can contain sensitive data, so restrict access to the logs.
