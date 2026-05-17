# GitOps

Everything ArgoCD reconciles. ArgoCD watches this subtree of the repo.

## Layout

- [bootstrap/](bootstrap/) — `AppProject`s and the root ApplicationSet (the "app-of-apps" entry point). Applied once after a cluster comes up.
- [platform/](platform/) — cluster-wide platform components: ESO, cert-manager, ingress, monitoring.
- [apps/](apps/) — your workloads.
- [environments/](environments/) — per-cluster config consumed by ApplicationSets to template the same app across `dev`/`staging`/`prod`.

## Promotion

Promotion = a PR that bumps a chart version, image tag, or values reference in `environments/<env>/`. There is no "deploy" step in CI — merge to `main` is the deploy.

## Rollback

Revert the PR. ArgoCD reconciles back.

## Sync policy

- `platform/` Applications: `automated` with `prune` and `selfHeal` enabled.
- `apps/` Applications: same, but production apps may use `syncWindows` to restrict apply windows.
