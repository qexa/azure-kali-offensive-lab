# Docker Lab Targets

This lab spins up intentionally vulnerable apps on a **private** Docker bridge network.

## Run

```bash
cd labs/docker
cp env.sample .env
docker compose up -d
docker ps
```

- Juice Shop → http://localhost:3000
- DVWA → http://localhost:8080

**Never** expose these services publicly.
