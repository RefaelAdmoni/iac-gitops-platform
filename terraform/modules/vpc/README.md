# Module: vpc

Network foundation for an EKS environment.

## Provisions

- VPC with configurable CIDR
- Public and private subnets across N AZs
- Internet Gateway, NAT Gateway(s) — single NAT for dev, one-per-AZ for prod
- Route tables, NACLs (default-deny optional)
- VPC Flow Logs to CloudWatch or S3
- Subnet tags required by EKS load balancer controller (`kubernetes.io/role/elb`, `kubernetes.io/role/internal-elb`)

## Key inputs

- `name`, `cidr`, `azs`, `private_subnets`, `public_subnets`
- `single_nat_gateway` (bool) — cost vs. HA trade-off
- `enable_flow_logs`

## Key outputs

- `vpc_id`, `private_subnet_ids`, `public_subnet_ids`
