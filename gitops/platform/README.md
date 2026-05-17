# Platform Components

Cluster-wide infrastructure that every workload depends on. Each subdirectory is one component.

## Components

| Component | Purpose |
|-----------|---------|
| [external-secrets/](external-secrets/) | ESO + `ClusterSecretStore` against AWS Secrets Manager via IRSA |
| [cert-manager/](cert-manager/) | TLS certificates (Let's Encrypt or ACM Private CA) |
| [ingress-nginx/](ingress-nginx/) | Ingress controller (or replace with AWS Load Balancer Controller) |
| [kube-prometheus-stack/](kube-prometheus-stack/) | Prometheus, Alertmanager, Grafana, exporters |

## Per-component layout

Each component directory contains:

- `application.yaml` (or `applicationset.yaml`) — ArgoCD `Application` pointing at the upstream chart
- `values/base.yaml` — defaults applied to all environments
- `values/dev.yaml`, `values/staging.yaml`, `values/prod.yaml` — env-specific overrides

Upstream charts are referenced by URL + pinned version. We do not vendor third-party charts.
