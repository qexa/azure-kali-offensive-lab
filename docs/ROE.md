# Rules of Engagement (ROE) — Template

**Scope**: Only the Azure resources created by this project and the containers defined in `labs/docker/docker-compose.yaml` (DVWA, Juice Shop). No other hosts, networks, or data.

**Time Window**: Testing occurs only between the start and end timestamps below.
- Start: ____________________
- End:   ____________________

**Allowed Techniques**: Tools included with installed Kali metapackages; additional tools via `apt`/`pip` allowed within scope.

**Prohibited Actions**: DoS, resource exhaustion, phishing/social engineering, targeting out‑of‑scope assets, data exfiltration beyond proof, persistence in shared/public infra.

**Data Handling**: Store artifacts in a dedicated directory; remove at project close. No distribution of sensitive data.

**Cleanup**: Run `./scripts/destroy-all.sh` to tear down Azure and Docker resources. Ensure costs stop accruing.

**Approvals/Sign‑off**:
- Requestor: ____________________  Signature/Date: ____________________
- Approver:  ____________________  Signature/Date: ____________________
