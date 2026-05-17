# Environment: prod

Production. Hardened, multi-AZ, monitored, change-controlled.

## Characteristics

- One NAT per AZ
- Private EKS endpoint only
- Larger node groups, autoscaling configured, PodDisruptionBudgets enforced upstream
- Long retention (logs, backups, snapshots)
- Apply gated by GitHub Environment with **required reviewers**
- All changes land via PR; no manual `terraform apply` from laptops

## Files (planned)

- `backend.tf`, `providers.tf`, `main.tf`, `variables.tf`, `outputs.tf`, `terraform.tfvars`

## Change discipline

- Every change must have been applied to `staging` first.
- Plans are reviewed by at least one other engineer.
- Out-of-hours applies require an incident or written approval.
