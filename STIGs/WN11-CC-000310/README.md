# WN11-CC-000310

Users must be prevented from changing Windows Installer options.

## Remediation

Run Remediate-WN11-CC-000310.ps1 in elevated PowerShell. It sets EnableUserControl to DWORD 0 under HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer.

## Validation

Tenable Windows Compliance Checks reported Failed before remediation and Passed after the rescan. PowerShell confirmed EnableUserControl = 0. The fail, PowerShell, and pass screenshots are in the evidence archive.

For managed systems, configure the corresponding Group Policy or MDM policy to maintain the setting.
