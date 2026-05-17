# GitOps Environment: dev

Cluster config for the `dev` EKS cluster.

## Files (planned)

- `cluster.yaml` — cluster URL (from [terraform/environments/dev/](../../../terraform/environments/dev/) outputs), `targetRevision: main`, env name `dev`

Components pick up `values/dev.yaml` from each [../../platform/](../../platform/) and [../../apps/](../../apps/) directory.
