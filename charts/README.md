# Helm Charts

First-party Helm charts authored in this repo. Third-party charts are referenced by URL from [../gitops/](../gitops/) — never vendored here.

## When to add a chart here

- You own the application and need to template it.
- You need a thin wrapper around a third-party chart with non-trivial logic (rare — prefer values overrides).
- You're packaging a shared platform abstraction (e.g. an internal "standard service" chart).

## Per-chart layout

```
charts/<chart-name>/
├── Chart.yaml
├── values.yaml          # safe defaults
├── values.schema.json   # JSON schema enforced at install time
├── templates/
└── tests/               # helm test hooks
```

## CI

`helm lint` and `helm template | kubeconform` run on every PR via [../.github/workflows/](../.github/workflows/).
