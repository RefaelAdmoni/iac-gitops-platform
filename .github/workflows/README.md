# CI / CD Workflows

GitHub Actions pipelines. Authentication to AWS uses **GitHub OIDC** to short-lived IAM roles provisioned by [terraform/bootstrap/](../../terraform/bootstrap/) — never long-lived access keys.

## Planned workflows

| Workflow | Trigger | Purpose |
|----------|---------|---------|
| `terraform-plan.yml` | PR | `fmt`, `validate`, `tflint`, `tfsec`/`checkov`, `plan` per affected env; posts plan to PR |
| `terraform-apply.yml` | push to `main` | Apply to `dev` automatically; `staging`/`prod` gated by GitHub Environment approvals |
| `terraform-drift.yml` | schedule (nightly) | Detect drift and alert |
| `helm-lint.yml` | PR | `helm lint` + `helm template \| kubeconform` for charts and platform values |
| `manifests-validate.yml` | PR | `kustomize build \| kubeconform`, policy checks (conftest/Kyverno) |
| `security-scan.yml` | PR + schedule | tfsec, checkov, trivy, gitleaks |

## Conventions

- One job per environment for plan/apply; never loop envs in a single job.
- Required reviewers configured on `prod` GitHub Environment.
- Workflow files only — no shell scripts inline beyond a few lines. Reusable logic goes in [scripts/](../../scripts/).
