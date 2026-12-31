# WN11-AU-000510

The System event log size must be configured to meet the Windows 11 STIG requirement.

## Remediation

Run Remediate-WN11-AU-000510.ps1 in elevated PowerShell. It sets the System event log policy MaxSize to DWORD 32768 KB under HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\System.

## Validation

The supplied Tenable screenshot shows Failed. PowerShell verified MaxSize = 32768 after the change. A passing Tenable rescan screenshot is still needed to document the result.

For managed systems, configure the corresponding Group Policy or MDM policy to maintain the setting.
