#!/usr/bin/env bash
set -euo pipefail

echo "⚠️  This will destroy Azure infra and remove Docker lab containers/volumes."
read -r -p "Proceed? [y/N] " ans
if [[ "${ans:-N}" != "y" && "${ans:-N}" != "Y" ]]; then
  echo "Aborted."
  exit 0
fi

echo "Stopping Docker lab..."
(cd labs/docker && docker compose down --volumes --remove-orphans) || echo "Docker teardown skipped."

echo "Destroying Terraform stack..."
(cd azure/terraform && terraform destroy -auto-approve) || echo "Terraform destroy skipped or failed."
echo "Done."
