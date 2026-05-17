# GitOps Environments

Per-cluster configuration consumed by ApplicationSets.

## Layout

```
environments/
├── dev/
│   └── cluster.yaml      # cluster URL, target revision, feature flags
├── staging/
│   └── cluster.yaml
└── prod/
    └── cluster.yaml
```

## How it's used

The root ApplicationSet in [../bootstrap/](../bootstrap/) iterates over these entries (typically via a Git generator or List generator) and templates an `Application` per (component × environment) pair, pulling the correct `values/<env>.yaml` from each component directory.

This is what lets one ApplicationSet definition manage the same component across three clusters without three copies of the manifest.

## Typical fields

- `cluster.name`, `cluster.url` — destination ArgoCD cluster
- `targetRevision` — branch or tag this env tracks (`main`, or a release tag)
- `valuesFile` — `values/dev.yaml` etc.
- Feature flags / toggles that gate optional components
