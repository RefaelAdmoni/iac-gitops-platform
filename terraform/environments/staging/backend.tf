# Partial backend configuration.
# Real values are supplied at init time via `backend.hcl`:
#
#   terraform -chdir=terraform/environments/staging init -backend-config=backend.hcl
#
# This keeps bucket/region/key out of shared .tf files and makes the target
# state explicit on every `init`.
terraform {
  backend "s3" {}
}
