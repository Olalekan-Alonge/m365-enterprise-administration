<#
.SYNOPSIS
    Installs required modules and connects to Microsoft 365 services.
.DESCRIPTION
    Connects to Microsoft Graph, Exchange Online, and SharePoint Online.
    Run in PowerShell 7+ as Administrator for module installation.
.NOTES
    Author : Olalekan Alonge
    Project: M365 Enterprise Administration — GBP (2026)
#>

param(
    # e.g. "contoso" for https://contoso-admin.sharepoint.com
    [Parameter(Mandatory)] [string]$TenantName
)

$modules = @('Microsoft.Graph', 'ExchangeOnlineManagement', 'Microsoft.Online.SharePoint.PowerShell')
foreach ($m in $modules) {
    if (-not (Get-Module -ListAvailable -Name $m)) {
        Write-Host "Installing module: $m" -ForegroundColor Cyan
        Install-Module $m -Scope CurrentUser -Force -AllowClobber
    }
}

# Microsoft Graph — scopes needed for user and license management
Connect-MgGraph -Scopes 'User.ReadWrite.All', 'Organization.Read.All', 'Directory.ReadWrite.All'

# Exchange Online
Connect-ExchangeOnline

# SharePoint Online admin
Connect-SPOService -Url "https://$TenantName-admin.sharepoint.com"

Write-Host 'Connected to Microsoft Graph, Exchange Online, and SharePoint Online.' -ForegroundColor Green
