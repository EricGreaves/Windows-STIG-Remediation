# WN11-CC-000252

Windows 11 must be configured to disable Windows Game Recording and Broadcasting. DISA Windows 11 STIG V2R11, CAT II.

## Remediation

Run Remediate-WN11-CC-000252.ps1 in an elevated PowerShell session. It sets the GameDVR policy value AllowGameDVR to DWORD 0.

## Validation

Tenable Windows Compliance Checks (plugin 21156) reported Failed before remediation and Passed after the rescan.

- [Failed audit](01-tenable-failed.webp)
- [PowerShell verification](02-powershell-verification.webp)
- [Passed audit](03-tenable-passed.webp)

For managed systems, configure the authoritative GPO or MDM policy to prevent refreshes from overriding the local setting.
