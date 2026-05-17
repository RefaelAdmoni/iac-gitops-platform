# Scripts

Operator helper scripts. Nothing here is required for CI — CI calls the underlying tools directly. These exist for human ergonomics.

## Planned scripts

- `bootstrap-cluster.sh` — apply [../gitops/bootstrap/](../gitops/bootstrap/) against a freshly Terraform'd cluster
- `assume-role.sh <env>` — assume the per-env CI role locally for read-only debugging
- `kubeconfig.sh <env>` — fetch and merge kubeconfig from an EKS cluster
- `tf.sh <env> <cmd>` — wrapper that `cd`s into the right env, sets backend, and runs `terraform <cmd>`
- `secret-put.sh <env> <name>` — write a value to AWS Secrets Manager under the env's prefix

## Conventions

- POSIX `bash`, `set -euo pipefail`, no Bashisms that break on macOS.
- Every script supports `--help`.
- No script writes to `main` or applies to `prod` without `--confirm`.
