# [JIRA-XXXX] Issue Title

* **Assigned To:** @me
* **Status:** `Backlog` | `In Progress` | `Testing` | `Done`
* **Target Date:** YYYY-MM-DD
* **Azure Service:** `Entra ID` | `Exchange Online` | `SharePoint` | `Intune` | `Teams` | `Other`

---

## 🎯 Goal & Scope
Briefly describe the objective of this task. What is the business or technical requirement?

## 🔑 Prerequisites & M365 Roles
List any Entra ID roles, Graph API permissions, or subscription privileges needed to complete this task:
- [ ] Role / Permission: E.g., Global Reader, Exchange Administrator
- [ ] API Access: E.g., `User.Read.All` (Application/Delegated)

## 📋 Implementation Plan
Step-by-step breakdown of commands, portal configurations, or script executions.

- [ ] **Step 1:** Prepare (Verify prerequisites)
- [ ] **Step 2:** Execute (Run PowerShell scripts or configure Azure resources)
- [ ] **Step 3:** Post-Execution Check (Confirm target behavior)

## 🖥️ PowerShell Commands / Snippets
*Document any specific scripts or command-line instructions used.*

```powershell
# Example: Get verification data
Get-MgUser -UserId "user@tenant.onmicrosoft.com" | Select-Object DisplayName, UserPrincipalName, AccountEnabled
```

## 📝 Verification Logs / Output
*Paste command outputs, CSV links, or screenshots confirming completion.*

```
AccountEnabled DisplayName UserPrincipalName
-------------- ----------- -----------------
          True John Doe    john.doe@tenant.onmicrosoft.com
```

---

## 📅 Progress & Updates
*Use this section to log daily status or blocker notes.*
* **YYYY-MM-DD:** Initial discovery and permission checks completed.
