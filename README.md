<p align="center">
  <a href="https://www.terraform.io/"><img src="https://img.shields.io/badge/Terraform-1.5%2B-blue?logo=terraform" alt="Terraform"/></a>
  <a href="https://azure.microsoft.com/"><img src="https://img.shields.io/badge/Azure-Cloud-0078D4?logo=microsoft-azure&logoColor=white" alt="Azure"/></a>
  <a href="https://www.kali.org/"><img src="https://img.shields.io/badge/Kali%20Linux-rolling-5294E2?logo=kali-linux&logoColor=white" alt="Kali Linux"/></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-green" alt="MIT License"/></a>
</p>

# azure-kali-offensive-lab

**ETHICS & SCOPE FIRST:** This repository is for lawful security testing of assets **you own** or are operating under **explicit, written authorization**. Never test third‑party systems. See [docs/ROE.md](docs/ROE.md) and [SECURITY.md](SECURITY.md).

Provision a **Kali Linux** VM on **Microsoft Azure** with **IaC (Terraform)** and **cloud‑init**, plus a safe, isolated **Docker target lab** (OWASP Juice Shop, DVWA) you run on your workstation or a separate host. The Azure side is locked down with a least‑privilege NSG (SSH from your IP only) and a clean **tear‑down** path.

---

## Overview & Diagram

Kali lives in an Azure VNet/Subnet with an NSG that allows **SSH (22/tcp) from `MY_IP` only**. Targets (DVWA, Juice Shop) run on a **private Docker bridge** on your machine or a lab host. You can reach them via localhost (same host) or port‑forward/VPN from the Kali VM.

```
+------------------------------------------- Azure --------------------------------------------+
|  Resource Group                                                                   (eastus)   |
|   +----------------------------+                                                         |
|   | VNet (10.0.0.0/16)        |                                                         |
|   |  +---------------------+  |                     SSH (22) from MY_IP                 |
|   |  | Subnet (10.0.0.0/24)|  |<--------------------------------------------------------+
|   |  |  +---------------+  |  |                +--------------------+
|   |  |  | Kali VM       |--+--+-- NSG (allow 22/tcp from MY_IP)     |
|   |  |  +---------------+  |                +--------------------+
|   |  +---------------------+  |
|   +----------------------------+
+---------------------------------------------------------------------------------------------+

+------------------------------------------ Local / Lab Host ---------------------------------+
|  Docker bridge network: kali-targets                                                        |
|   +-------------------+        +-------------------+                                        |
|   |  DVWA (80->8080)  |        |  Juice Shop (3000)|                                        |
|   +-------------------+        +-------------------+                                        |
|    localhost:8080                localhost:3000                                            |
+---------------------------------------------------------------------------------------------+
```

---

## Prerequisites

- Azure subscription and **Azure CLI** (`az login`).
- **Terraform** >= 1.5.
- **SSH keys** (or generate via `./scripts/make-keys.sh`).
- **Docker Desktop/Engine** (optional, for targets).

---

## Quickstart — Terraform

1. Generate keys (or use existing):
   ```bash
   ./scripts/make-keys.sh
   ```

2. Initialize Terraform folder:
   ```bash
   cd azure/terraform
   ```

3. Discover the **Kali image URN** and update `terraform.tfvars`:
   ```bash
   ../scripts/../scripts/discover-kali-image.sh
   cp terraform.tfvars.example terraform.tfvars
   # edit terraform.tfvars and set:
   # my_ip_cidr      = "X.X.X.X/32"
   # kali_image_urn  = "publisher:offer:sku:version"
   # admin_username  = "kaliadmin"   # optional override
   # ssh_public_key_path = "~/.ssh/kali-lab-key.pub"
   ```

4. Deploy:
   ```bash
   terraform init
   terraform validate
   terraform apply -auto-approve
   ```

5. Connect (use output IPs):
   ```bash
   ssh -i ~/.ssh/kali-lab-key <admin_username>@<public_or_private_ip>
   ```

**Marketplace terms:** Some images require legal plan acceptance. See comments in Terraform if apply fails due to plan terms.

---

## Quickstart — Azure CLI (alt path)

The script [`azure/scripts/deploy-cli.sh`](azure/scripts/deploy-cli.sh) shows a CLI‑only flow using `--custom-data` to pass cloud‑init. Update variables in the script (resource group, region, MY_IP_CIDR, URN) then run:

```bash
./azure/scripts/deploy-cli.sh
```

---

## Start Target Lab (Docker)

```bash
cd labs/docker
cp env.sample .env
docker compose up -d
docker ps
```

- Juice Shop → http://localhost:3000
- DVWA → http://localhost:8080

**Do NOT** expose these services to the Internet.

---

## Safety Defaults

- **NSG**: inbound SSH **only** from `my_ip_cidr`. All other inbound blocked.
- **Outbound**: open by default (documented; you can restrict further in the NSG if required).
- **Cloud-init** installs a modest set of Kali metapackages (no exploit PoCs).

---

## Teardown / Costs

Azure costs accrue while the VM runs. Destroy lab resources and containers when finished:

```bash
./scripts/destroy-all.sh
```

Consider Azure **auto‑shutdown** on the VM for additional protection.

---

## FAQ / Troubleshooting

- **Cloud‑init logs**: `/var/log/cloud-init.log`, `/var/log/cloud-init-output.log`.
- **SSH fails**: Confirm `my_ip_cidr` matches your public IP; verify the key path; ensure VM has a public route or use VPN/jump host when `create_public_ip=false`.
- **Terraform marketplace error**: Accept plan terms or use an older explicit `version` in `kali_image_urn`.
- **Image discovery**: Use `azure/scripts/discover-kali-image.sh` to print a valid URN for your region.

---

## Out of Scope

- No guidance for attacking real, third‑party targets.
- No exploit PoCs or weaponized scripts.
