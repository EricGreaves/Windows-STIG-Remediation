# WN11-CC-000325

Automatically signing in the last interactive user after a system-initiated restart must be disabled.

## Remediation

Run Remediate-WN11-CC-000325.ps1 in elevated PowerShell. It sets DisableAutomaticRestartSignOn to DWORD 1 under HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System.

## Validation

Tenable Windows Compliance Checks reported Failed before remediation and Passed after the rescan. PowerShell showed DisableAutomaticRestartSignOn = 1. The fail, PowerShell, and pass screenshots have been collected in the evidence archive.

For managed systems, configure the corresponding Group Policy or MDM setting to prevent later policy refreshes from overriding the local value.
