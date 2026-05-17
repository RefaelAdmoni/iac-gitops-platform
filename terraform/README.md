# Terraform

All AWS infrastructure as code.

## Layout

- [bootstrap/](bootstrap/) — one-time foundational stack (state backend, GitHub OIDC). Applied manually, once per AWS account.
- [modules/](modules/) — reusable, opinionated building blocks. No environment-specific values.
- [environments/](environments/) — thin composition stacks. One state per environment.

## State

Remote state in S3 with DynamoDB locking and KMS encryption. The backend itself is provisioned by [bootstrap/](bootstrap/) — chicken-and-egg solved by applying that stack with local state, then migrating.

## Conventions

- Pin provider versions in every stack.
- Modules expose narrow interfaces — no `var.tags` dumping grounds.
- Environment stacks contain wiring only; logic belongs in modules.
- `terraform fmt` and `tflint` enforced by pre-commit and CI.
