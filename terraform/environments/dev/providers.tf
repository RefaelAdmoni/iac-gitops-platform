locals {
  default_tags = merge(
    {
      Project        = var.project_name
      Environment    = var.environment
      ManagedBy      = "Terraform"
      TerraformStack = "environments/${var.environment}"
    },
    var.common_tags,
  )
}

provider "aws" {
  region              = var.aws_region
  allowed_account_ids = [var.aws_account_id]

  assume_role {
    role_arn     = var.terraform_role_arn
    session_name = "terraform-${var.environment}"
  }

  default_tags {
    tags = local.default_tags
  }
}

provider "aws" {
  alias               = "us_east_1"
  region              = "us-east-1"
  allowed_account_ids = [var.aws_account_id]

  assume_role {
    role_arn     = var.terraform_role_arn
    session_name = "terraform-${var.environment}-use1"
  }

  default_tags {
    tags = local.default_tags
  }
}

# kubernetes and helm providers are declared in versions.tf but configured
# only once the EKS module exists and exposes the cluster endpoint, CA, and
# auth token. They will be wired in alongside the EKS module.
