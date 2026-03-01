# ------------------------------------------------------------------------------
# Core environment configuration
# ------------------------------------------------------------------------------
region = "us-gov-east-1"
name   = "project"

# ------------------------------------------------------------------------------
# VPC names and IPAM pools for workload and DB VPCs
# ------------------------------------------------------------------------------
workload_vpc_name     = "project-prod-workload-vpc"
workload_ipam_pool_id = "ipam-pool-07721ceeb47eb98a4"

db_vpc_name     = "project-prod-db-vpc"
db_ipam_pool_id = "ipam-pool-0e860cb5e7c3ac26b"

# ------------------------------------------------------------------------------
# CIDR configuration
# ------------------------------------------------------------------------------
vpc_netmask_length = 16

# ------------------------------------------------------------------------------
# Availability Zones for subnet distribution
# ------------------------------------------------------------------------------
availability_zones = ["us-gov-east-1a", "us-gov-east-1b"]

# ------------------------------------------------------------------------------
# Network account ID for cross-account TGW or RAM sharing
# ------------------------------------------------------------------------------
network_account_id = "<Networking Account ID>"


# ------------------------------------------------------------------------------
# Subnet group configurations for workload VPC
# ------------------------------------------------------------------------------
workload_subnet_groups = {
  subnet = {
    name_prefix = "workload"
    count       = 2
  }
}

# ------------------------------------------------------------------------------
# Subnet group configurations for DB VPC
# ------------------------------------------------------------------------------
db_subnet_groups = {
  subnet = {
    name_prefix = "db"
    count       = 2
  }
}

# ------------------------------------------------------------------------------
# Common tags for all resources
# ------------------------------------------------------------------------------
tags = {
  Project     = "project"
  Owner       = "project"
  ManagedBy   = "Terraform"
  Environment = "Prod"
  CostCenter  = "ProdResources"
}
