#!/usr/bin/env bash
set -euo pipefail

RG_NAME="kali-cli-lab-rg"
LOCATION="eastus"
VM_NAME="kali-cli-vm"
ADMIN_USERNAME="kaliadmin"
KALI_URN="kali-linux:kali:kali-rolling:2024.4.0"  # Replace with a discovered URN
MY_IP_CIDR="1.2.3.4/32"                           # Replace with your IP/32
SSH_PUBLIC_KEY_PATH="${HOME}/.ssh/kali-lab-key.pub"
NSG_NAME="${VM_NAME}-nsg"

echo "Deploying Kali to ${LOCATION} in RG ${RG_NAME} ..."
az group create --name "${RG_NAME}" --location "${LOCATION}"

az network vnet create   --resource-group "${RG_NAME}"   --name "${VM_NAME}-vnet"   --address-prefixes 10.0.0.0/16   --subnet-name "${VM_NAME}-subnet"   --subnet-prefixes 10.0.0.0/24

az network nsg create --resource-group "${RG_NAME}" --name "${NSG_NAME}"
az network nsg rule create   --resource-group "${RG_NAME}"   --nsg-name "${NSG_NAME}"   --name AllowSSHFromMyIP   --priority 100   --access Allow   --direction Inbound   --protocol Tcp   --source-address-prefixes "${MY_IP_CIDR}"   --destination-port-ranges 22

az vm create   --resource-group "${RG_NAME}"   --name "${VM_NAME}"   --image "${KALI_URN}"   --size "Standard_D2s_v5"   --admin-username "${ADMIN_USERNAME}"   --authentication-type ssh   --ssh-key-value @"${SSH_PUBLIC_KEY_PATH}"   --custom-data "../../cloud-init/kali-cloud-init.yaml"   --vnet-name "${VM_NAME}-vnet"   --subnet "${VM_NAME}-subnet"   --nsg "${NSG_NAME}"   --public-ip-address "${VM_NAME}-pip"   --public-ip-address-allocation Dynamic

IP=$(az vm show -d -g "${RG_NAME}" -n "${VM_NAME}" --query publicIps -o tsv)
echo "✅ Done. SSH: ssh ${ADMIN_USERNAME}@${IP}"
