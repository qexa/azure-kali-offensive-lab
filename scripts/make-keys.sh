#!/usr/bin/env bash
set -euo pipefail

KEY_PATH="${HOME}/.ssh/kali-lab-key"

if [[ -f "${KEY_PATH}" ]]; then
  read -r -p "Key exists at ${KEY_PATH}. Overwrite? [y/N] " ans
  if [[ "${ans:-N}" != "y" && "${ans:-N}" != "Y" ]]; then
    echo "Aborting."
    exit 1
  fi
fi

echo "Generating Ed25519 keypair at ${KEY_PATH} ..."
ssh-keygen -t ed25519 -f "${KEY_PATH}" -N "" -C "kali-lab-key"
chmod 600 "${KEY_PATH}"
echo "Done. Public key: ${KEY_PATH}.pub"
