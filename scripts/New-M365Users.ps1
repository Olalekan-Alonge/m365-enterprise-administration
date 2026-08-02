<#
.SYNOPSIS
    Creates new Microsoft 365 cloud users via Microsoft Graph.
.DESCRIPTION
    Creates users with a secure initial password and forces a password
    change at first sign-in. Edit the $Users array for your tenant.
.EXAMPLE
    .\New-M365Users.ps1 -Domain "yourtenant.onmicrosoft.com"
.NOTES
    Requires: Connect-MgGraph with User.ReadWrite.All (see Connect-M365.ps1)
#>

param(
    [Parameter(Mandatory)] [string]$Domain
)

$Users = @(
    @{ First = 'Test'; Last = 'UserOne';  Alias = 'test.user1' },
    @{ First = 'Test'; Last = 'UserTwo';  Alias = 'test.user2' }
)

foreach ($u in $Users) {
    $upn = "$($u.Alias)@$Domain"
    $password = [System.Web.Security.Membership]::GeneratePassword(16, 4)

    $body = @{
        AccountEnabled    = $true
        DisplayName       = "$($u.First) $($u.Last)"
        GivenName         = $u.First
        Surname           = $u.Last
        MailNickname      = $u.Alias
        UserPrincipalName = $upn
        UsageLocation     = 'CA'
        PasswordProfile   = @{
            Password                      = $password
            ForceChangePasswordNextSignIn = $true
        }
    }

    $new = New-MgUser @body
    Write-Host "Created $($new.UserPrincipalName)  (temp password: $password)" -ForegroundColor Green
}
