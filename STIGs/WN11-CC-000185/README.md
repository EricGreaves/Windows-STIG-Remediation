# WN11-CC-000185

The default AutoRun behavior must be configured to prevent AutoRun commands. DISA Windows 11 STIG V2R11, CAT I.

## Remediation

Run Remediate-WN11-CC-000185.ps1 in an elevated PowerShell session. It sets NoAutorun to DWORD 1 under HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer.

## Validation

Tenable Windows Compliance Checks (plugin 21156) reported Failed before the change and Passed after the rescan. PowerShell verified NoAutorun = 1. Screenshots were captured and are pending upload.

For managed systems, configure the corresponding GPO or MDM policy to prevent policy refreshes from overriding the local setting.
