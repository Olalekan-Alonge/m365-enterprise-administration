<#
.SYNOPSIS
    Assigns a Microsoft 365 license to one or more users.
.DESCRIPTION
    Looks up the SKU by part number (e.g. ENTERPRISEPACK for Office 365 E3,
    Microsoft_365_Business_Standard for trial tenants), ensures a usage
    location is set, then assigns the license.
.EXAMPLE
    .\Set-UserLicenses.ps1 -Upns 'user1@tenant.onmicrosoft.com','user2@tenant.onmicrosoft.com' -SkuPartNumber 'ENTERPRISEPACK'
.NOTES
    Requires: Connect-MgGraph with User.ReadWrite.All, Organization.Read.All
#>

param(
    [Parameter(Mandatory)] [string[]]$Upns,
    [Parameter(Mandatory)] [string]$SkuPartNumber,
    [string]$UsageLocation = 'CA'
)

$sku = Get-MgSubscribedSku | Where-Object SkuPartNumber -eq $SkuPartNumber
if (-not $sku) { throw "SKU '$SkuPartNumber' not found in this tenant. Run Get-MgSubscribedSku to list available SKUs." }

foreach ($upn in $Upns) {
    # License assignment requires a usage location
    Update-MgUser -UserId $upn -UsageLocation $UsageLocation

    Set-MgUserLicense -UserId $upn `
        -AddLicenses @(@{ SkuId = $sku.SkuId }) `
        -RemoveLicenses @()

    Write-Host "Assigned $SkuPartNumber to $upn" -ForegroundColor Green
}
