# GitOps Bootstrap

The minimum manifests required to make a fresh cluster self-managing.

## Contents (planned)

- `argocd-projects.yaml` — `AppProject` definitions scoping which repos/destinations are allowed
- `root-applicationset.yaml` — generates one `Application` per directory under [../platform/](../platform/) and [../apps/](../apps/), per environment listed in [../environments/](../environments/)

## How it gets applied

1. Terraform's [eks module](../../terraform/modules/eks/) installs ArgoCD itself via Helm post-cluster-create.
2. A one-shot `kubectl apply -f gitops/bootstrap/` (run by [scripts/](../../scripts/) or a Terraform null_resource) seeds these objects.
3. ArgoCD then reconciles everything else — including itself.

After step 3, the cluster is hands-off. All future changes go through PRs.
