#!/bin/bash
# Azure Immune System (AIS) - Core Scanner v0.1
# Purpose: Identify critical security and compliance drifts in Azure environments.

set -e

echo "===================================================="
echo "   Azure Immune System (AIS) - Core Scanner v0.1    "
echo "===================================================="

# Check for Azure CLI login
if ! az account show > /dev/null 2>&1; then
    echo "[ERROR] Not logged into Azure CLI. Please run 'az login' first."
    exit 1
fi

SUBSCRIPTION_NAME=$(az account show --query name -o tsv)
echo "[INFO] Target Subscription: $SUBSCRIPTION_NAME"
echo "----------------------------------------------------"

# 1. Identity Shield: Check for Global Admins
echo "[*] Scanning for Global Administrators..."
az ad user list --filter "userType eq 'Member'" --query "[?contains(userPrincipalName, '@')].{Name:displayName, UPN:userPrincipalName}" -o table

# 2. Network Fortress: Check for Open RDP/SSH
echo "[*] Scanning for Open RDP (3389) and SSH (22) in NSGs..."
az network nsg rule list --query "[?access=='Allow' && direction=='Inbound' && (destinationPortRange=='22' || destinationPortRange=='3389' || destinationPortRanges[?contains(@, '22')] || destinationPortRanges[?contains(@, '3389')]) && sourceAddressPrefix=='*'].{NSG:nsgName, Rule:name, Port:destinationPortRange}" -o table

# 3. Data Armor: Check for Public Storage Accounts
echo "[*] Scanning for Storage Accounts with Public Access enabled..."
az storage account list --query "[?allowBlobPublicAccess==true].{Name:name, ResourceGroup:resourceGroup}" -o table

echo "----------------------------------------------------"
echo "[SUCCESS] Scan completed. Review the findings above."
echo "===================================================="
