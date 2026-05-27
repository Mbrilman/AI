# 🖥️ PowerShell Automation Scripts

This folder contains PowerShell scripts (`.ps1`) and modules (`.psm1`) used to automate Microsoft 365, Entra ID, and Azure administration.

---

## 🗂️ Folder Structure
* `/modules/` — Custom helper modules or wrappers (e.g., Graph API wrappers).
* `/templates/` — Standard templates for script headers, logging, and error handling.
* `/Test-M365Connection.ps1` — Utility to check connection to Entra ID, Exchange, and MSGraph.

---

## 💡 Best Practices

### 1. Naming & Verb Selection
Always use approved verbs for script filenames and internal function names:
* **Approved:** `Get-M365UserReport.ps1`, `New-EntraSecurityGroup.ps1`
* **Avoid:** `run-report.ps1`, `make-group.ps1`
* Run `Get-Verb` in PowerShell to see a list of approved verbs.

### 2. Secret Management
**Never commit passwords, App Secrets, or Connection Strings to this repo.**
* Recommended: Use Microsoft's official `Microsoft.PowerShell.SecretManagement` and `Microsoft.PowerShell.SecretStore` modules.
* Alternately, leverage Managed Identities or Azure Key Vault for automated runbooks.

### 3. Error Handling Block Template
Use the standard try/catch framework with error logging:
```powershell
try {
    # Specify -ErrorAction Stop to force cmdlets to trigger catch block
    Connect-MgGraph -Scopes "User.Read.All" -ErrorAction Stop
} catch {
    Write-Error "Failed to connect to Microsoft Graph: $_"
    # Take corrective action
}
```
