<#
.SYNOPSIS
    Restricts OneDrive (and SharePoint) external sharing to organization-only.
.DESCRIPTION
    Mirrors Task 5.3: sets sharing capability to Disabled (only people in the
    organization can share), at both the tenant and OneDrive level.
.EXAMPLE
    .\Set-OneDriveSharingPolicy.ps1 -TenantName 'yourtenant'
.NOTES
    Requires: Connect-SPOService (see Connect-M365.ps1)
#>

param(
    [Parameter(Mandatory)] [string]$TenantName
)

# Tenant-wide: no external sharing (org-only)
Set-SPOTenant -SharingCapability Disabled
Write-Host 'Tenant sharing capability set to Disabled (organization-only).' -ForegroundColor Green

# Explicitly enforce on the OneDrive (MySite) host as well
$mySiteHost = "https://$TenantName-my.sharepoint.com"
Set-SPOSite -Identity $mySiteHost -SharingCapability Disabled
Write-Host "OneDrive host $mySiteHost restricted to organization-only sharing." -ForegroundColor Green
