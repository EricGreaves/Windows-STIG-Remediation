#Requires -Version 5.1
#Requires -RunAsAdministrator

<#
.SYNOPSIS
    Remediates Windows 11 STIG WN11-AU-000500.

.DESCRIPTION
    Sets the Application event log maximum size policy
    to at least 32768 KB (32 MB).

    Preserves a larger existing DWORD value.
    Verifies the registry setting after remediation.

.NOTES
    Original Template Author : Josh Madakor
    LinkedIn                 : linkedin.com/in/joshmadakor/
    GitHub                   : github.com/joshmadakor1
    Template Date Created    : 2024-09-09
    Remediation Adaptation   : Eric Greaves
    Version                  : 1.0
    CVEs                     : N/A
    Plugin IDs               : N/A
    STIG-ID                  : WN11-AU-000500
    Category                 : CAT II
    Documentation            : https://stigaview.com/products/win11/v2r7/WN11-AU-000500/

.TESTED ON
    Date Tested    : 2026-12-28 (manual remediation)
    Tested By      : Eric Greaves
    Systems Tested : Windows 11 VM2
    PowerShell Ver : 5.1
    Tenable Result : PASS after manual remediation
    Script Test    : Pending

.USAGE
    Open PowerShell ISE as Administrator.
    Open this script and press F5.

    Example
    .\WN11-AU-000500.ps1
#>

$RegistryPath = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application'
$MinimumSize = 32768

try {
    # Create the registry key if it does not exist
    if (-not (Test-Path -LiteralPath $RegistryPath -ErrorAction Stop)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null
    }

    # Read the current policy value and check its type
    $Key = Get-Item -LiteralPath $RegistryPath -ErrorAction Stop
    $CurrentSize = $Key.GetValue('MaxSize', $null)

    $IsDWord = $Key.GetValueNames() -contains 'MaxSize' -and
        $Key.GetValueKind('MaxSize') -eq [Microsoft.Win32.RegistryValueKind]::DWord

    # Apply remediation if the value is missing or below the minimum
    if (-not $IsDWord -or $CurrentSize -lt $MinimumSize) {
        New-ItemProperty -Path $RegistryPath -Name 'MaxSize' -PropertyType DWord -Value $MinimumSize -Force -ErrorAction Stop | Out-Null

        Write-Host '[FIXED] Application log policy updated.' -ForegroundColor Green
    }
    else {
        Write-Host '[OK] Existing policy meets the minimum.' -ForegroundColor Green
    }

    # Verify the registry setting
    $Key = Get-Item -LiteralPath $RegistryPath -ErrorAction Stop
    $VerifiedSize = $Key.GetValue('MaxSize', $null)

    if ($null -eq $VerifiedSize -or $VerifiedSize -lt $MinimumSize -or
        $Key.GetValueKind('MaxSize') -ne [Microsoft.Win32.RegistryValueKind]::DWord) {
        throw 'Registry verification failed.'
    }

    Write-Host "[VERIFIED] MaxSize: $VerifiedSize KB" -ForegroundColor Cyan
}
catch {
    Write-Error "Remediation failed. $_"
    throw
}
