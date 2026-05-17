# AWS Platform

Production-grade AWS platform built on EKS, managed with Terraform and ArgoCD.

## Stack

- **Terraform** — AWS infrastructure (VPC, EKS, IAM, ECR, KMS)
- **AWS EKS** — managed Kubernetes
- **ArgoCD** — GitOps continuous delivery
- **Helm** — application packaging
- **External Secrets Operator** — secrets sync from AWS Secrets Manager
- **kube-prometheus-stack** — Prometheus, Grafana, Alertmanager
- **GitHub Actions** — CI (plan, lint, validate, security scan)

## Layout

| Path | Purpose |
|------|---------|
| [terraform/](terraform/) | All AWS infrastructure as code |
| [gitops/](gitops/) | Everything ArgoCD reconciles (platform + apps) |
| [charts/](charts/) | First-party Helm charts |
| [.github/workflows/](.github/workflows/) | CI pipelines |
| [scripts/](scripts/) | Operator helper scripts |
| [docs/](docs/) | Architecture, ADRs, runbooks |

## Getting started

1. Bootstrap state backend and CI OIDC: see [terraform/bootstrap/](terraform/bootstrap/).
2. Provision an environment: see [terraform/environments/](terraform/environments/).
3. Bootstrap ArgoCD on the cluster: see [gitops/bootstrap/](gitops/bootstrap/).

## Environments

`dev`, `staging`, `prod` — identical in shape, differ in scale and hardening.
