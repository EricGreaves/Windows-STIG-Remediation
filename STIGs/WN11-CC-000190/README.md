# WN11-CC-000190

AutoPlay must be disabled for all drives. DISA Windows 11 STIG V2R11.

## Remediation

Run Remediate-WN11-CC-000190.ps1 in an elevated PowerShell session. It sets NoDriveTypeAutoRun to DWORD 255 under HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer.

## Validation

Tenable Windows Compliance Checks (plugin 21156) reported Failed before the change and Passed after the rescan. PowerShell verified NoDriveTypeAutoRun = 255. Screenshots were captured and are pending upload.

For managed systems, configure the corresponding GPO or MDM policy to prevent policy refreshes from overriding the local setting.
