# Module: secrets

KMS keys and AWS Secrets Manager scaffolding consumed by External Secrets Operator.

## Provisions

- KMS Customer Managed Key for application secrets (separate from EKS envelope key)
- Optional: empty Secrets Manager secrets with structural metadata (rotation config, replica regions)
- IAM policy fragment granting `secretsmanager:GetSecretValue` on a specific prefix — attached via [../irsa/](../irsa/) to the ESO ServiceAccount

## What this module does NOT do

- It never stores secret **values**. Values are written out-of-band (CLI, console, rotation lambda).
- It does not create `ExternalSecret` resources — those live in [../../../gitops/](../../../gitops/).

## Key inputs

- `environment`, `secret_prefixes`
- `kms_administrators`, `kms_users`

## Key outputs

- `kms_key_arn`, `eso_read_policy_arn`
