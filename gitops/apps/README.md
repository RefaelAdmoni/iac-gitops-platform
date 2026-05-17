# Apps

First-party application deployments, reconciled by ArgoCD.

## Per-app layout (convention)

```
apps/
└── <app-name>/
    ├── application.yaml         # ArgoCD Application (or ApplicationSet for multi-env)
    └── values/
        ├── base.yaml
        ├── dev.yaml
        ├── staging.yaml
        └── prod.yaml
```

The `application.yaml` points at either:

- A chart in [../../charts/](../../charts/) (first-party), or
- A remote chart (third-party app, e.g. a vendored tool)

## Secrets

Apps declare `ExternalSecret` resources alongside their manifests. Raw `Secret` YAML is forbidden — CI rejects it.

## Promotion

To promote `api-service` from staging to prod: PR that updates `apps/api-service/values/prod.yaml` (image tag, etc). Merge → ArgoCD syncs.
