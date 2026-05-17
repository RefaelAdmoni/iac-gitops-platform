# Runbooks

Operational procedures. One file per procedure. Written so an on-call engineer who has never done the task can complete it at 3am.

## Planned runbooks

- `cluster-upgrade.md` — EKS minor version upgrades, node group rotation
- `secret-rotation.md` — rotating Secrets Manager values and forcing ESO re-sync
- `argocd-recovery.md` — recovering ArgoCD if it gets into a bad state
- `disaster-recovery.md` — full cluster rebuild from Terraform + GitOps
- `incident-response.md` — paging escalation, comms, postmortem template

## Format

- Preconditions / who to notify
- Step-by-step commands (copy-pasteable)
- Verification step after each phase
- Rollback procedure
- Links to relevant dashboards and alerts
