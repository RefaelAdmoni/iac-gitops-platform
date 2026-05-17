# Module: irsa

Factory for IAM Roles for Service Accounts (IRSA).

## Provisions

For each requested role:
- IAM role with trust policy bound to the cluster's OIDC provider
- Scoped to a specific `namespace:serviceaccount`
- Attached policies (managed or inline)

## Typical consumers

- External Secrets Operator → read `secretsmanager:GetSecretValue` for specific prefixes
- AWS Load Balancer Controller → manage ALBs/NLBs
- Cluster Autoscaler / Karpenter → manage ASGs / EC2
- Per-workload roles → access S3 buckets, DynamoDB tables, SQS queues

## Key inputs

- `cluster_oidc_provider_arn`, `cluster_oidc_issuer_url`
- `roles` — map of `{ name, namespace, service_account, policy_arns, inline_policy }`

## Key outputs

- `role_arns` — map keyed by role name; consumed by Helm values / ServiceAccount annotations
