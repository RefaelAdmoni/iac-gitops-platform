# Module: eks

EKS cluster and the minimum needed to make it usable.

## Provisions

- EKS control plane (private endpoint by default; public CIDR allowlist optional)
- KMS envelope encryption for Kubernetes secrets
- OIDC identity provider (consumed by [../irsa/](../irsa/))
- Managed node groups (configurable instance types, capacity, taints, labels)
- Core addons: `vpc-cni`, `coredns`, `kube-proxy`, `aws-ebs-csi-driver`
- aws-auth ConfigMap entries for CI role + admin role
- Optional: post-create Helm install of ArgoCD to bootstrap GitOps

## Key inputs

- `cluster_name`, `kubernetes_version`
- `vpc_id`, `subnet_ids`
- `node_groups` (map of group definitions)
- `cluster_endpoint_public_access`, `cluster_endpoint_public_access_cidrs`
- `enable_argocd_bootstrap` (bool)

## Key outputs

- `cluster_name`, `cluster_endpoint`, `cluster_oidc_issuer_url`, `oidc_provider_arn`
