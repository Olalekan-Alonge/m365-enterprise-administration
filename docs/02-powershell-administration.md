# Task 2 — PowerShell Administration

Administering the tenant from PowerShell: installing the management module, connecting to Microsoft 365, creating users, and assigning licenses.

> Reusable, sanitized versions of these commands live in [`/scripts`](../scripts): `Connect-M365.ps1`, `New-M365Users.ps1`, `Set-UserLicenses.ps1`.

## 2.1 Install the module and connect

Installed the Microsoft 365 PowerShell module and established an authenticated session with the tenant.

![Connect](../assets/screenshots/task2-1-powershell-module-connect.png)

## 2.2 Create two new users

Created two cloud user accounts from PowerShell with display names, UPNs, and initial passwords.

![Create users](../assets/screenshots/task2-2-create-users-powershell.png)

## 2.3 Assign licenses

Set the users' usage location and assigned Microsoft 365 licenses from PowerShell — required before Exchange/SharePoint workloads become available to the accounts.

![Assign licenses](../assets/screenshots/task2-3-assign-licenses-powershell.png)

---
◀ [Task 1](01-organization-profile.md) · [Next: M365 Apps Deployment ▶](03-m365-apps-deployment.md)
