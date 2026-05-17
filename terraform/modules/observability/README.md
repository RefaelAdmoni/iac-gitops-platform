# Module: observability

AWS-side resources for observability — IAM, storage, optional managed Prometheus.

## Provisions

- S3 bucket for long-term metrics/logs archival (lifecycle to Glacier)
- IAM roles for Prometheus remote-write (if using AMP) and Loki/Fluent Bit
- Optional: AMP workspace, AMG workspace
- CloudWatch log group retention policies

## What this module does NOT do

- It does not install Prometheus/Grafana/Loki — those are Helm releases reconciled by ArgoCD from [../../../gitops/platform/kube-prometheus-stack/](../../../gitops/platform/kube-prometheus-stack/).
- It only owns the AWS resources those Helm releases depend on.

## Key inputs

- `cluster_name`, `enable_amp`, `enable_amg`, `log_retention_days`

## Key outputs

- `amp_workspace_id`, `archive_bucket_name`, `prometheus_remote_write_role_arn`
