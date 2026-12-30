# WN11-CC-000180

AutoPlay must be turned off for non-volume devices. DISA Windows 11 STIG V2R11, CAT I.

## Remediation

Run Remediate-WN11-CC-000180.ps1 in an elevated PowerShell session. It sets NoAutoplayfornonVolume to DWORD 1 under HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer.

## Validation

Tenable Windows Compliance Checks (plugin 21156) reported Failed before remediation and Passed after the rescan. PowerShell verified NoAutoplayfornonVolume = 1. Screenshots were captured and are pending upload.

For managed systems, configure the corresponding GPO or MDM policy to prevent policy refreshes from overriding the local setting.
