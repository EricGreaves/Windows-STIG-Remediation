# WN11-CC-000010

The display of slide shows on the lock screen must be disabled. DISA Windows 11 STIG V2R11, CAT II.

## Remediation

Run Remediate-WN11-CC-000010.ps1 in an elevated PowerShell session. It sets HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization\NoLockScreenSlideshow to DWORD 1.

## Validation

Tenable Windows Compliance Checks (plugin 21156) reported Failed before the change and Passed after the rescan. PowerShell verified NoLockScreenSlideshow = 1. Screenshots were captured and are pending upload.

For managed systems, configure the corresponding GPO or MDM policy to prevent policy refreshes from overriding the local setting.
