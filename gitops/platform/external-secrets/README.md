# Platform: External Secrets Operator

Syncs secrets from AWS Secrets Manager into Kubernetes `Secret`s.

## Files (planned)

- `application.yaml` — ArgoCD Application installing the `external-secrets` Helm chart
- `cluster-secret-store.yaml` — `ClusterSecretStore` pointing at AWS Secrets Manager, auth via IRSA
- `values/base.yaml`, `values/{dev,staging,prod}.yaml`

## How it fits together

1. [Terraform secrets module](../../../terraform/modules/secrets/) creates KMS keys and an IAM policy granting `secretsmanager:GetSecretValue` on a prefix.
2. [Terraform IRSA module](../../../terraform/modules/irsa/) binds that policy to the `external-secrets` ServiceAccount in this cluster.
3. ESO uses that role to fetch values and project them into `Secret`s referenced by workloads.

Workloads declare `ExternalSecret` resources in their own manifests (under [../../apps/](../../apps/)), never raw `Secret` YAML.
