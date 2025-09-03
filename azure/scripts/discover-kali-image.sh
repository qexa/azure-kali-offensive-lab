#!/usr/bin/env bash
set -euo pipefail

REGION="${1:-eastus}"

echo "🔎 Searching for Kali images in region: ${REGION}"
echo "Tip: ensure you're logged in: az login"

CANDIDATES=$(az vm image list --all -l "${REGION}"   --query "[?contains(urn, 'kali') || contains(offer, 'kali') || contains(sku, 'kali')].urn" -o tsv || true)

if [[ -z "${CANDIDATES}" ]]; then
  echo "❌ Could not discover a Kali URN automatically. Please check Azure Marketplace."
  exit 1
fi

echo "✅ Potential Kali URNs (pick one, prefer latest version):"
echo "${CANDIDATES}" | sort -u

echo
echo "Copy the chosen URN into azure/terraform/terraform.tfvars e.g.:"
echo 'kali_image_urn = "publisher:offer:sku:version"'
