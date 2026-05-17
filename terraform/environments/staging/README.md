# Environment: staging

Production-shaped at smaller scale. Used to verify changes before they reach `prod`.

## Characteristics

- Multi-AZ NAT
- Same module wiring as `prod`, smaller node capacity
- Private EKS endpoint (or restricted public)
- Same retention and hardening posture as `prod`
- Apply on merge to `main` gated by GitHub Environment approval

## Files (planned)

- `backend.tf`, `providers.tf`, `main.tf`, `variables.tf`, `outputs.tf`, `terraform.tfvars`
