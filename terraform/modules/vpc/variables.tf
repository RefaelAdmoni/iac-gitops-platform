variable "name" {
  description = "Name prefix applied to all resources and used in the `Name` tag (e.g. `aws-platform-dev`)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{1,32}$", var.name))
    error_message = "name must be 1-32 chars of lowercase alphanumerics or hyphens."
  }
}

variable "cidr_block" {
  description = "Primary IPv4 CIDR for the VPC. Should be large enough that private subnets can be sized for pod-per-IP usage (recommend /16)."
  type        = string

  validation {
    condition     = can(cidrhost(var.cidr_block, 0))
    error_message = "cidr_block must be a valid IPv4 CIDR."
  }
}

variable "subnets" {
  description = <<-EOT
    Map of AZ name to subnet CIDR pair. One entry per AZ. Use ≥2 AZs (≥3 in prod).

    Example:
      {
        "eu-west-1a" = { public = "10.0.0.0/24",  private = "10.0.16.0/20" }
        "eu-west-1b" = { public = "10.0.1.0/24",  private = "10.0.32.0/20" }
        "eu-west-1c" = { public = "10.0.2.0/24",  private = "10.0.48.0/20" }
      }

    Private subnets should be sized for pods (~30 IPs per node with default CNI; far more
    with prefix delegation). Public subnets only carry NATs and load balancers — /24 is plenty.
  EOT
  type = map(object({
    public  = string
    private = string
  }))

  validation {
    condition     = length(var.subnets) >= 2
    error_message = "At least 2 AZs are required for EKS. 3 is recommended in production."
  }

  validation {
    condition = alltrue([
      for s in values(var.subnets) :
      can(cidrhost(s.public, 0)) && can(cidrhost(s.private, 0))
    ])
    error_message = "Every subnet CIDR must be a valid IPv4 CIDR."
  }
}

variable "nat_gateway_mode" {
  description = <<-EOT
    NAT gateway topology:
      - "per_az" — one NAT per AZ. Highest availability and lowest cross-AZ data transfer. Production default.
      - "single" — one NAT shared by all private subnets. Cheaper but a single AZ outage takes down all egress. Dev only.
      - "none"   — no NAT created. Private subnets have no internet egress. Useful with VPC endpoints + no public dependencies.
  EOT
  type    = string
  default = "per_az"

  validation {
    condition     = contains(["per_az", "single", "none"], var.nat_gateway_mode)
    error_message = "nat_gateway_mode must be one of: per_az, single, none."
  }
}

variable "cluster_name" {
  description = "Optional EKS cluster name. When set, subnets are tagged with `kubernetes.io/cluster/<name>=shared` for legacy discovery. Always set for clusters created from these subnets."
  type        = string
  default     = ""
}

variable "enable_flow_logs" {
  description = "Whether to enable VPC Flow Logs."
  type        = bool
  default     = true
}

variable "flow_logs_destination" {
  description = "Where Flow Logs are delivered: `cloudwatch` (the module creates the log group + IAM role) or `s3` (you provide the bucket ARN via flow_logs_s3_bucket_arn)."
  type        = string
  default     = "cloudwatch"

  validation {
    condition     = contains(["cloudwatch", "s3"], var.flow_logs_destination)
    error_message = "flow_logs_destination must be one of: cloudwatch, s3."
  }
}

variable "flow_logs_traffic_type" {
  description = "Which traffic to log: ACCEPT, REJECT, or ALL. ALL is recommended for production; REJECT is cheaper and captures the actionable subset."
  type        = string
  default     = "ALL"

  validation {
    condition     = contains(["ACCEPT", "REJECT", "ALL"], var.flow_logs_traffic_type)
    error_message = "flow_logs_traffic_type must be one of: ACCEPT, REJECT, ALL."
  }
}

variable "flow_logs_retention_days" {
  description = "Retention for the CloudWatch log group (ignored when destination is `s3`). Allowed values match CloudWatch Logs."
  type        = number
  default     = 30

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 3653], var.flow_logs_retention_days)
    error_message = "flow_logs_retention_days must be a value accepted by CloudWatch Logs."
  }
}

variable "flow_logs_s3_bucket_arn" {
  description = "S3 bucket ARN to deliver Flow Logs to, when flow_logs_destination = \"s3\"."
  type        = string
  default     = ""
}

variable "enable_s3_gateway_endpoint" {
  description = "Create an S3 Gateway VPC endpoint attached to all private route tables. Free; reduces NAT cost; keeps S3 traffic on the AWS network. Recommended on."
  type        = bool
  default     = true
}

variable "enable_dynamodb_gateway_endpoint" {
  description = "Create a DynamoDB Gateway VPC endpoint. Free. Enable if any workload uses DynamoDB."
  type        = bool
  default     = false
}

variable "interface_endpoints" {
  description = <<-EOT
    Set of AWS service short names to create Interface VPC Endpoints for (e.g. ["ecr.api", "ecr.dkr", "sts", "secretsmanager", "logs", "eks"]).
    Each endpoint costs ~$0.01/hour/AZ + data. Required for fully private clusters (no NAT). Leave empty in dev.
  EOT
  type    = set(string)
  default = []
}

variable "lock_default_security_group" {
  description = "Strip all rules from the VPC's default security group. Anything that accidentally lands on the default SG will be unable to send or receive traffic. Strongly recommended."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Additional tags applied to every resource created by the module. Merged with (and overridden by) the AWS provider's default_tags."
  type        = map(string)
  default     = {}
}
