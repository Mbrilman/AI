<#
.SYNOPSIS
    Tests connection status and availability of Microsoft 365 / Azure management modules.
.DESCRIPTION
    Checks if the necessary modules (Microsoft.Graph, ExchangeOnlineManagement, Az)
    are installed on the system, and detects any active connection context.
.EXAMPLE
    .\Test-M365Connection.ps1
#>

[CmdletBinding()]
param()

Clear-Host
Write-Host "========================= M365 Connectivity Checker =========================" -ForegroundColor Cyan

# Define modules to inspect
$modules = @("Microsoft.Graph", "ExchangeOnlineManagement", "Az")

# Check module installation status
foreach ($module in $modules) {
    Write-Host "Checking module: $module..." -NoNewline
    $installed = Get-Module -ListAvailable -Name $module
    if ($installed) {
        $latestVersion = ($installed | Sort-Object Version -Descending | Select-Object -First 1).Version
        Write-Host " Installed (v$latestVersion)" -ForegroundColor Green
    } else {
        Write-Host " Not Found" -ForegroundColor Yellow
        Write-Host "  -> To install, run: Install-Module -Name $module -Scope CurrentUser -Force" -ForegroundColor Gray
    }
}

Write-Host "`nChecking current active sessions..." -ForegroundColor Cyan

# 1. Test Graph Connection
Write-Host "Microsoft Graph Session: " -NoNewline
try {
    # Check if Microsoft.Graph.Authentication is loaded
    if (Get-Module -Name Microsoft.Graph.Authentication -ErrorAction SilentlyContinue) {
        $graphContext = Get-MgContext -ErrorAction SilentlyContinue
        if ($graphContext) {
            Write-Host "Connected (Account: $($graphContext.Account), Tenant: $($graphContext.TenantId))" -ForegroundColor Green
        } else {
            Write-Host "Not Connected (Run Connect-MgGraph to authenticate)" -ForegroundColor Yellow
        }
    } else {
        Write-Host "Authentication Module Not Loaded (Run Import-Module Microsoft.Graph)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "Error checking Graph session: $_" -ForegroundColor Red
}

# 2. Test Exchange Online Connection
Write-Host "Exchange Online Session: " -NoNewline
try {
    $exoSessions = Get-PSSession | Where-Object { $_.ConfigurationName -like "*Exchange*" -and $_.State -eq 'Opened' }
    if ($exoSessions) {
        Write-Host "Connected ($($exoSessions.Count) active session(s))" -ForegroundColor Green
    } else {
        Write-Host "Not Connected (Run Connect-ExchangeOnline to authenticate)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "Error checking Exchange session: $_" -ForegroundColor Red
}

# 3. Test Azure Az Connection
Write-Host "Azure Az (Resource Manager): " -NoNewline
try {
    if (Get-Module -ListAvailable -Name Az.Accounts -ErrorAction SilentlyContinue) {
        $azContext = Get-AzContext -ErrorAction SilentlyContinue
        if ($azContext) {
            Write-Host "Connected (Subscription: $($azContext.Subscription.Name), Account: $($azContext.Account))" -ForegroundColor Green
        } else {
            Write-Host "Not Connected (Run Connect-AzAccount to authenticate)" -ForegroundColor Yellow
        }
    } else {
        Write-Host "Az.Accounts Module Not Found" -ForegroundColor Yellow
    }
} catch {
    Write-Host "Error checking Azure Az session: $_" -ForegroundColor Red
}

Write-Host "=============================================================================" -ForegroundColor Cyan
