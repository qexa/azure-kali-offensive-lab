# Architecture

## Azure Topology

```
Resource Group
  └── VNet (10.0.0.0/16)
      └── Subnet (10.0.0.0/24)
          └── Kali VM (NIC)
              └── NSG (allow 22/tcp from MY_IP only)
              └── Public IP (optional)
```

## Local Lab Topology (Docker)

```
Docker Host
  └── Bridge Network: kali-targets
      ├── DVWA (80)
      └── Juice Shop (3000)
```

Use SSH port‑forwarding, VPN, or run Docker on the same workstation to access targets securely.
