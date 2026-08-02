# Task 4 — Exchange Online Administration

Recipient management and mail-flow validation in the **Exchange Admin Center**, plus a review of the tenant's anti-malware protection.

> Scripted equivalent: [`scripts/New-SharedMailboxAndDL.ps1`](../scripts/New-SharedMailboxAndDL.ps1)

## 4.1 Shared mailbox

Created a shared mailbox (`<name>-Shared`) and granted both Task 2 users access, enabling a common team address without an additional license.

![Shared mailbox](../assets/screenshots/task4-1-shared-mailbox.png)

## 4.2 Distribution list

Created a distribution list (`<name>-Dist`) and added both users as members for one-to-many mail delivery.

![Distribution list](../assets/screenshots/task4-2-distribution-list.png)

## 4.3 Mail-flow verification

Sent test messages to both the distribution list and the shared mailbox, then confirmed delivery in each member's mailbox.

![Delivery 1](../assets/screenshots/task4-3a-mail-delivery-test.png)
![Delivery 2](../assets/screenshots/task4-3b-mail-delivery-test.png)
![Delivery 3](../assets/screenshots/task4-3c-mail-delivery-test.png)
![Delivery 4](../assets/screenshots/task4-3d-mail-delivery-test.png)

## 4.4 Anti-malware settings

Reviewed the tenant's anti-malware policy sections in Microsoft Defender for Office 365 — common attachment filtering, zero-hour auto purge, and notification settings.

![Anti-malware 1](../assets/screenshots/task4-4a-anti-malware-settings.png)
![Anti-malware 2](../assets/screenshots/task4-4b-anti-malware-settings.png)

---
◀ [Task 3](03-m365-apps-deployment.md) · [Next: SharePoint & OneDrive ▶](05-sharepoint-onedrive.md)
