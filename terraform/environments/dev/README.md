# Environment: dev

Fast-iteration environment. Optimized for cost and developer ergonomics, not HA.

## Characteristics

- Single NAT Gateway
- Smaller node groups (e.g. `t3.medium` / `t3.large`), low min capacity
- EKS public endpoint with CIDR allowlist (office/VPN)
- Shorter retention (logs, backups)
- Auto-apply on merge to `main` — no manual gate

## Files (planned)

- `backend.tf` — S3 backend config for this env
- `providers.tf` — AWS provider, region, assume-role
- `main.tf` — module wiring (vpc → eks → irsa → ecr → secrets → observability)
- `variables.tf`, `outputs.tf`
- `terraform.tfvars` — env-specific values
