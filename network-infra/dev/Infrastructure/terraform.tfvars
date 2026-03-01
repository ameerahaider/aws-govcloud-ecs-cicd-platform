# ------------------------------------------------------------------------------
# Core environment configuration
# ------------------------------------------------------------------------------
region = "us-gov-east-1"
name   = "project"

# ------------------------------------------------------------------------------
# VPC names and IPAM pools for workload and DB VPCs
# ------------------------------------------------------------------------------
workload_vpc_name     = "project-dev-workload-vpc"
workload_ipam_pool_id = "ipam-pool-ID"

db_vpc_name     = "project-dev-db-vpc"
db_ipam_pool_id = "ipam-pool-ID"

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
# CIDR block of the centralized network VPC (used for security group rules)
# ------------------------------------------------------------------------------
network_vpc_cidr = "10.4.0.0/24"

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
  Environment = "Dev"
  CostCenter  = "DevResources"
}
