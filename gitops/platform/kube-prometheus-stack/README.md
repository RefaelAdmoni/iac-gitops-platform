# Platform: kube-prometheus-stack

Prometheus, Alertmanager, Grafana, node-exporter, kube-state-metrics — installed as a single chart.

## Files (planned)

- `application.yaml` — ArgoCD Application installing the `kube-prometheus-stack` chart
- `values/base.yaml` — common scrape configs, default dashboards, retention
- `values/{dev,staging,prod}.yaml` — env-specific retention, storage class, alert routing, ingress hostnames
- `alerts/` — first-party `PrometheusRule` CRDs for SLOs and platform health
- `dashboards/` — Grafana dashboards as ConfigMaps (sidecar-loaded)

## Storage

- `dev`: gp3 PVC, short retention (7d)
- `staging`/`prod`: gp3 PVC, longer retention (30d), optional remote-write to AMP via [observability module](../../../terraform/modules/observability/)

## Alerting

Alertmanager routes to Slack/PagerDuty. Receivers and routing tree live in env-specific values — credentials come from ESO, never inline.
