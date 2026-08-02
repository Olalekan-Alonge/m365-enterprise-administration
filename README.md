# Microsoft 365 Enterprise Administration Project

![Microsoft 365](https://img.shields.io/badge/Microsoft%20365-Admin%20Center-D83B01?logo=microsoft&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?logo=powershell&logoColor=white)
![Exchange Online](https://img.shields.io/badge/Exchange-Online-0078D4)
![SharePoint](https://img.shields.io/badge/SharePoint-Online-036C70?logo=microsoftsharepoint&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)

Hands-on Microsoft 365 tenant administration project completed as part of the **Cloud Computing Postgraduate Certificate** at **GBP** (Toronto, 2026). The project demonstrates end-to-end administration of a Microsoft 365 enterprise tenant — from branding and identity, through PowerShell automation, to Exchange Online and SharePoint/OneDrive governance — with every step evidenced by screenshots.

**Author:** Olalekan Alonge · [LinkedIn](https://linkedin.com/in/olalekan-alonge-0aaa4344) · [Portfolio](https://olalekan-alonge.github.io) · [GitHub](https://github.com/Olalekan-Alonge)

---

## Architecture Overview

![Architecture](diagrams/architecture-overview.svg)

```mermaid
flowchart TB
    subgraph Admin["Administration Layer"]
        AC["M365 Admin Center"]
        PS["PowerShell<br/>(Microsoft Graph · EXO · SPO)"]
    end
    subgraph Tenant["Microsoft 365 Tenant"]
        ID["Microsoft Entra ID<br/>Users · Licenses"]
        EXO["Exchange Online<br/>Shared Mailbox · Distribution List · Anti-Malware"]
        SPO["SharePoint Online<br/>Sites · Document Libraries"]
        OD["OneDrive<br/>Org-Only Sharing Policy"]
    end
    subgraph Endpoint["Endpoint"]
        VM["Windows VM<br/>M365 Apps for Enterprise"]
    end
    AC --> ID
    PS --> ID
    AC --> EXO
    AC --> SPO
    SPO --> OD
    ID --> VM
    VM -->|"Outlook / OWA"| EXO
```

---

## Project Tasks

| # | Task | Key Skills | Documentation |
|---|------|-----------|---------------|
| 1 | Organization Profile Customization | Branding, theme, help desk info, targeted release | [docs/01-organization-profile.md](docs/01-organization-profile.md) |
| 2 | PowerShell Administration | Module install, tenant connection, user creation, license assignment | [docs/02-powershell-administration.md](docs/02-powershell-administration.md) |
| 3 | M365 Apps for Enterprise Deployment | Office installation on a VM, activation, Outlook mail flow | [docs/03-m365-apps-deployment.md](docs/03-m365-apps-deployment.md) |
| 4 | Exchange Online Administration | Shared mailbox, distribution list, delivery testing, anti-malware policy | [docs/04-exchange-online.md](docs/04-exchange-online.md) |
| 5 | SharePoint & OneDrive | Site management, document library, org-only sharing policy | [docs/05-sharepoint-onedrive.md](docs/05-sharepoint-onedrive.md) |

---

## Repository Structure

```
m365-enterprise-administration/
├── README.md                     ← You are here
├── LICENSE                       ← MIT License
├── .gitignore
├── docs/                         ← Task-by-task documentation with screenshots
│   ├── 01-organization-profile.md
│   ├── 02-powershell-administration.md
│   ├── 03-m365-apps-deployment.md
│   ├── 04-exchange-online.md
│   └── 05-sharepoint-onedrive.md
├── scripts/                      ← Reusable, sanitized PowerShell scripts
│   ├── Connect-M365.ps1
│   ├── New-M365Users.ps1
│   ├── Set-UserLicenses.ps1
│   ├── New-SharedMailboxAndDL.ps1
│   └── Set-OneDriveSharingPolicy.ps1
├── diagrams/
│   └── architecture-overview.svg
└── assets/
    └── screenshots/              ← 26 evidence screenshots (task-numbered)
```

---

## PowerShell Scripts

All scripts are **sanitized** (no tenant names, credentials, or license GUIDs) and use the current Microsoft-recommended modules:

| Script | Purpose | Module |
|--------|---------|--------|
| `Connect-M365.ps1` | Install modules and connect to Graph, Exchange Online, and SharePoint Online | Microsoft.Graph, ExchangeOnlineManagement, Microsoft.Online.SharePoint.PowerShell |
| `New-M365Users.ps1` | Bulk-create cloud users with secure initial passwords | Microsoft.Graph.Users |
| `Set-UserLicenses.ps1` | Assign a license SKU to users, setting usage location first | Microsoft.Graph.Users.Actions |
| `New-SharedMailboxAndDL.ps1` | Create a shared mailbox and a distribution list, grant access, add members | ExchangeOnlineManagement |
| `Set-OneDriveSharingPolicy.ps1` | Restrict OneDrive/SharePoint external sharing to organization-only | Microsoft.Online.SharePoint.PowerShell |

> Run scripts from an elevated PowerShell 7+ session. Each script contains prerequisites and usage notes in its header.

---

## Skills Demonstrated

- Microsoft 365 Admin Center configuration and tenant branding
- Identity and license management in Microsoft Entra ID
- PowerShell automation with the Microsoft Graph SDK
- Exchange Online recipient management and mail-flow verification
- Threat-policy review (anti-malware) in Microsoft Defender for Office 365
- SharePoint Online site and document-library administration
- OneDrive external-sharing governance
- Professional technical documentation with full screenshot evidence

## Technologies

| Category | Technologies Used |
|----------|------------------|
| **Administration** | Microsoft 365 Admin Center, Exchange Admin Center, SharePoint Admin Center |
| **Identity & Licensing** | Microsoft Entra ID, Microsoft 365 license management |
| **Workloads** | Exchange Online, SharePoint Online, OneDrive for Business, Microsoft 365 Apps for enterprise |
| **Security** | Microsoft Defender for Office 365 (anti-malware policies), external-sharing governance |
| **Automation** | PowerShell 7, Microsoft Graph PowerShell SDK, ExchangeOnlineManagement, Microsoft.Online.SharePoint.PowerShell |
| **Endpoint** | Windows virtual machine (Office deployment and activation) |
| **Documentation** | Markdown, Mermaid diagrams, SVG, Git & GitHub |

## Lessons Learned

- **Usage location must precede licensing.** License assignment fails unless the user's usage location is set first — a small detail that PowerShell surfaces immediately but the Admin Center handles silently.
- **Shared mailboxes are permission-driven, not license-driven.** A shared mailbox consumes no license; access is controlled entirely through Full Access and Send As permissions, which makes it the right tool for team addresses.
- **PowerShell scales where the portal doesn't.** Creating two users in the Admin Center is easy; creating two hundred is not. Scripting user creation and licensing turns a repetitive portal task into a repeatable, auditable process.
- **Targeted release is change management in miniature.** Piloting Microsoft 365 updates with a small user group before organization-wide rollout mirrors how enterprises reduce the blast radius of change.
- **Verify mail flow end-to-end, not just configuration.** A distribution list or shared mailbox that *looks* configured isn't proven until a test message lands in every member's inbox.
- **Governance is a policy decision expressed as a setting.** Restricting OneDrive sharing to organization-only took one setting to apply — but it represents a data-protection decision that should be documented and justified, not just clicked.
- **Screenshots turn work into evidence.** Documenting every step with captured output made the project reviewable, repeatable, and portfolio-ready — the same discipline enterprise runbooks demand.

## License

Released under the [MIT License](LICENSE).
