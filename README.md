# Azure & M365 Engineering Hub

Welcome to your central workspace. This repository is structured to manage **Jira Projects** (via Markdown documentation and planning files) and **PowerShell Scripts** for Microsoft 365, Azure AD/Entra ID, and general cloud infrastructure automation.

---

## 📂 Repository Structure

| Directory | Purpose | Managed Formats |
| :--- | :--- | :--- |
| [`/jira`](file:///D:/AI/jira) | Jira epics, user stories, sprint tracking, and project requirements. | `.md` |
| [`/scripts`](file:///D:/AI/scripts) | PowerShell automation scripts, admin utilities, and Entra ID/M365 tools. | `.ps1`, `.psm1` |
| [`/docs`](file:///D:/AI/docs) | Standard operating procedures (SOPs), tenant runbooks, and configurations. | `.md`, `.json.template` |

---

## 🛠️ Workspace Guidelines

### 1. Jira Project Files (`/jira`)
To maintain consistency across project tracking, document items using the following naming structure:
* **Format:** `JIRA-[PROJECT-KEY]-[ISSUE-NUMBER]-[short-description].md`
* **Example:** `JIRA-M365-104-exchange-hybrid-migration.md`
* Focus on keeping requirements, decisions, and progress logs directly in the file.

### 2. PowerShell Scripting Best Practices (`/scripts`)
* **Security First:** Never hardcode credentials. Use `SecretManagement` modules or Azure Key Vault integration.
* **Modular Code:** Write reusable functions with standard verb-noun naming conventions (e.g., `Get-M365UserLicenseReport.ps1`).
* **Error Handling:** Always wrap API requests and critical cmdlets in `try { ... } catch { ... }` blocks with descriptive warnings.

---

## ⚡ Azure / M365 Quick Links & Tools
* [Microsoft Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer) — Test queries before scripting.
* [Entra ID Admin Center](https://entra.microsoft.com/) — Identity and access management.
* [Jira Software](https://www.atlassian.com/software/jira) — Issue tracking.
