# Terraform Environments

Thin composition stacks. Each environment has its own Terraform state and its own AWS account (recommended) or at least its own VPC.

## Environments

- [dev/](dev/) — fast iteration, single NAT, smaller node groups, public EKS endpoint with CIDR allowlist
- [staging/](staging/) — production-shaped, smaller scale, used for change verification
- [prod/](prod/) — multi-AZ NAT, private endpoint, stricter SCPs, larger capacity, longer retention

## Rules

- Environments differ in **values**, not in **shape**. Same modules, same wiring.
- One state per environment. Never share state across envs.
- `terraform.tfvars` holds env-specific values; sensitive values come from SSM/Secrets Manager or CI.
- An apply against the wrong env should be impossible — backend config and IAM role assumption are per-env.
