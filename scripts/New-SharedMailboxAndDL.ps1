<#
.SYNOPSIS
    Creates a shared mailbox and a distribution list in Exchange Online.
.DESCRIPTION
    Mirrors Task 4 of the project: creates <Name>-Shared with Full Access and
    Send As for the specified users, and <Name>-Dist containing both users.
.EXAMPLE
    .\New-SharedMailboxAndDL.ps1 -Name 'Olalekan' -Domain 'tenant.onmicrosoft.com' -Members 'user1@tenant.onmicrosoft.com','user2@tenant.onmicrosoft.com'
.NOTES
    Requires: Connect-ExchangeOnline (see Connect-M365.ps1)
#>

param(
    [Parameter(Mandatory)] [string]$Name,
    [Parameter(Mandatory)] [string]$Domain,
    [Parameter(Mandatory)] [string[]]$Members
)

# --- Shared mailbox ---
$sharedAlias = "$Name-Shared"
New-Mailbox -Shared -Name $sharedAlias -DisplayName $sharedAlias `
    -PrimarySmtpAddress "$($sharedAlias.ToLower())@$Domain"

foreach ($m in $Members) {
    Add-MailboxPermission -Identity $sharedAlias -User $m -AccessRights FullAccess -InheritanceType All
    Add-RecipientPermission -Identity $sharedAlias -Trustee $m -AccessRights SendAs -Confirm:$false
}
Write-Host "Shared mailbox '$sharedAlias' created; Full Access + Send As granted." -ForegroundColor Green

# --- Distribution list ---
$dlAlias = "$Name-Dist"
New-DistributionGroup -Name $dlAlias -DisplayName $dlAlias `
    -PrimarySmtpAddress "$($dlAlias.ToLower())@$Domain" -Type Distribution

foreach ($m in $Members) {
    Add-DistributionGroupMember -Identity $dlAlias -Member $m
}
Write-Host "Distribution list '$dlAlias' created with $($Members.Count) members." -ForegroundColor Green
