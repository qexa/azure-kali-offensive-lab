# OPSEC

- **Isolation**: Keep lab networks separate from prod. Do not bridge Docker lab to public networks.
- **Logging**: Review `/var/log/cloud-init*`, tool outputs, and shell history. Store findings centrally if needed.
- **Snapshots**: Consider managed disk snapshots for checkpoints (costs apply).
- **Cost Controls**: Use Azure auto‑shutdown and destroy resources when done.
- **Secrets**: Do not hard‑code secrets. Use environment variables or secret stores.
