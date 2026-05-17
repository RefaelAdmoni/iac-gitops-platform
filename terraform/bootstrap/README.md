# Terraform Bootstrap

One-time foundational stack, applied **manually** by a human with admin credentials, once per AWS account.

## What it provisions

- S3 bucket for remote Terraform state (versioned, encrypted, public-access blocked)
- DynamoDB table for state locking
- KMS key for state encryption
- GitHub OIDC identity provider
- IAM roles that GitHub Actions assumes (one per environment, least-privilege)

## Why it's separate

The state backend can't store its own state remotely until it exists. This stack uses **local state** (committed via an encrypted-by-other-means path, or not committed at all and re-derived on demand). Every other stack uses the S3 backend it creates.

## When to touch it

- Adding a new AWS account
- Rotating the KMS key
- Changing CI's IAM permission boundary

Otherwise: leave it alone.
