# GitOps Environment: staging

Cluster config for the `staging` EKS cluster.

## Files (planned)

- `cluster.yaml` — cluster URL, `targetRevision: main`, env name `staging`

Components pick up `values/staging.yaml` from each [../../platform/](../../platform/) and [../../apps/](../../apps/) directory.
