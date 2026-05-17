variable "project_name" {
  description = "Name of the platform project. Used as a prefix for resource names and as the `Project` tag on every resource."
  type        = string
  default     = "aws-platform"
}

variable "environment" {
  description = "Environment name. Drives tagging, resource sizing, and the assumed-role session name."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "aws_region" {
  description = "Primary AWS region for this environment."
  type        = string
}

variable "aws_account_id" {
  description = "AWS account ID this stack targets. The provider is constrained to this account, so an apply against the wrong account will fail before any resource is touched."
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.aws_account_id))
    error_message = "aws_account_id must be a 12-digit AWS account ID."
  }
}

variable "terraform_role_arn" {
  description = "IAM role ARN that Terraform assumes to manage resources in this environment. Created by the bootstrap stack; trusted by CI via GitHub OIDC and (optionally) by named human principals."
  type        = string

  validation {
    condition     = can(regex("^arn:aws:iam::[0-9]{12}:role/.+", var.terraform_role_arn))
    error_message = "terraform_role_arn must be a valid IAM role ARN."
  }
}

variable "common_tags" {
  description = "Additional tags merged with the default tag set. Use for cost center, business unit, owner, etc. Reserved keys (`Project`, `Environment`, `ManagedBy`, `TerraformStack`) are set automatically and should not be overridden here."
  type        = map(string)
  default     = {}
}
