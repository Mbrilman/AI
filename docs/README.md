# 📖 Documentation & Tenant Configuration Runbooks

This folder stores tenant configurations, architectures, Standard Operating Procedures (SOPs), and general reference manuals for your M365 environment.

---

## 📂 Runbook Guidelines

To keep document files easy to search, structure runbooks as follows:

1. **Title & Purpose:** Clear explanation of what settings or environment this document covers (e.g., `M365 Tenant Security Baseline`).
2. **Configuration Summary:** High-level overview of active settings.
3. **Audit Commands:** Standard PowerShell command snippets used to verify compliance.
4. **Remediation Procedures:** Step-by-step instructions (M365 admin portal actions or PowerShell scripts) to resolve drift or non-compliance.

---

## 🗂️ Recommended Naming Conventions
* `runbook-[service]-settings.md` (e.g., `runbook-exchange-transport-rules.md`)
* `sop-[task-description].md` (e.g., `sop-entra-guest-access-review.md`)
* `architecture-[topic].md` (e.g., `architecture-conditional-access-design.md`)
