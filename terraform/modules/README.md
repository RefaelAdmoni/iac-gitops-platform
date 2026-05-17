# Terraform Modules

Reusable, versioned, opinionated building blocks. Consumed by [../environments/](../environments/).

## Modules

| Module | Purpose |
|--------|---------|
| [vpc/](vpc/) | VPC, public/private subnets, NAT, VPC flow logs |
| [eks/](eks/) | EKS cluster, managed node groups, OIDC provider, KMS envelope encryption, core addons |
| [irsa/](irsa/) | IAM Roles for Service Accounts — factory for per-workload roles |
| [ecr/](ecr/) | Image repositories with lifecycle policies and scan-on-push |
| [secrets/](secrets/) | KMS keys + Secrets Manager scaffolding consumed by External Secrets Operator |
| [observability/](observability/) | IAM/S3/AMP pieces if using managed Prometheus or remote-write |

## Rules

- A module never references an environment by name.
- Inputs are explicit variables — no implicit dependencies on provider config beyond what's documented.
- Each module ships with its own `README.md`, `variables.tf`, `outputs.tf`, `versions.tf`.
- Breaking changes get a new major version (tag or directory) — environments opt in.
