# GitOps Environment: prod

Cluster config for the `prod` EKS cluster.

## Files (planned)

- `cluster.yaml` — cluster URL, `targetRevision` pinned to a release tag (not `main`), env name `prod`

## Notes

- Production tracks a **release tag**, not `main`. Promotion = tagging a release.
- `syncWindows` on the `prod` AppProject can restrict apply windows (e.g. no Fridays).
- Required reviewers enforced on PRs that touch this directory.

Components pick up `values/prod.yaml` from each [../../platform/](../../platform/) and [../../apps/](../../apps/) directory.
