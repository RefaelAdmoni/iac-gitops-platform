variable "project_name" {
  description = "Name of the platform project. Used as a prefix for the state bucket, lock table, KMS aliases, and per-environment IAM roles."
  type        = string
  default     = "aws-platform"
}

variable "aws_region" {
  description = "AWS region where the state backend (S3 bucket, DynamoDB table, KMS key) is provisioned. Typically the same region used by the workloads, but does not have to be."
  type        = string
}

variable "aws_account_id" {
  description = "AWS account ID this bootstrap stack targets. Provider is constrained to this account to prevent accidental cross-account applies."
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.aws_account_id))
    error_message = "aws_account_id must be a 12-digit AWS account ID."
  }
}

variable "environments" {
  description = "List of environment names to provision per-environment Terraform IAM roles for. Each role is assumed by CI (via GitHub OIDC) and trusted humans when running plan/apply against that environment."
  type        = list(string)
  default     = ["dev", "staging", "prod"]

  validation {
    condition     = length(var.environments) > 0
    error_message = "At least one environment must be specified."
  }
}

variable "github_org" {
  description = "GitHub organization (or user) that owns the platform repository. Used in the OIDC provider trust policy to scope which workflows may assume the per-environment Terraform roles."
  type        = string
}

variable "github_repo" {
  description = "GitHub repository name (without owner). Combined with github_org to form the `repo:OWNER/REPO:*` subject claim in the OIDC trust policy."
  type        = string
}

variable "state_bucket_name_override" {
  description = "Optional override for the S3 state bucket name. If empty, defaults to `${project_name}-tfstate-${aws_account_id}`. Bucket names are global; override only if you have a naming convention to follow."
  type        = string
  default     = ""
}

variable "state_lock_table_name_override" {
  description = "Optional override for the DynamoDB state-lock table name. If empty, defaults to `${project_name}-tflock`."
  type        = string
  default     = ""
}
