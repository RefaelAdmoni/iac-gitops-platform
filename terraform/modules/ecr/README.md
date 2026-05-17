# Module: ecr

Container image repositories.

## Provisions

- ECR repositories (one per workload)
- Lifecycle policies — expire untagged after N days, keep last M tagged
- `scanOnPush` enabled
- Repository policies — pull access for the EKS node role, push for CI

## Key inputs

- `repositories` — list of repo names
- `expire_untagged_days`, `keep_tagged_count`
- `pull_principal_arns`, `push_principal_arns`

## Key outputs

- `repository_urls` — map keyed by repo name
