# ------------------------------------------------------------------------------
# AWS account IDs that receive shared IPAM pool and TGW access
# ------------------------------------------------------------------------------
shared_account_ids = [
  "<Dev Account ID>", # dev account ID
  "<Prod Account ID>"  # prod account ID
]

# ------------------------------------------------------------------------------
# Core environment configuration
# ------------------------------------------------------------------------------
region = "us-gov-east-1"
name   = "project"

# ------------------------------------------------------------------------------
# Network VPC configuration
# ------------------------------------------------------------------------------
vpc_name = "project-network-vpc"

# ------------------------------------------------------------------------------
# CIDR configuration
# ------------------------------------------------------------------------------
vpc_netmask_length = 24

# ------------------------------------------------------------------------------
# Availability Zones for subnet distribution
# ------------------------------------------------------------------------------
availability_zones = ["us-gov-east-1a", "us-gov-east-1b"]

# ------------------------------------------------------------------------------
# Subnet group configurations
# ------------------------------------------------------------------------------
subnet_groups = {
  public = {
    name_prefix = "public"
    count       = 2
  }
  tgw = {
    name_prefix = "tgw"
    count       = 2
  }
  inspection = {
    name_prefix = "inspection"
    count       = 2
  }
  vpnclient = {
    name_prefix = "vpn-client"
    count       = 2
  }
}

# ------------------------------------------------------------------------------
# Transit Gateway attachments and CIDRs for Dev VPCs
# ------------------------------------------------------------------------------
dev_attachment_ids = [
  "tgw-attach-ID", //dev Workload VPC TGW attachment ID
  "tgw-attach-ID" //dev DB VPC TGW attachment ID
]

dev_cidrs = [
  "10.2.0.0/16",
  "10.3.0.0/16"
]

# ------------------------------------------------------------------------------
# Transit Gateway attachments and CIDRs for Prod VPCs
# ------------------------------------------------------------------------------
prod_attachment_ids = [
  "tgw-attach-ID", //prod Workload VPC TGW attachment ID
  "tgw-attach-ID" //prod DB VPC TGW attachment ID
]

prod_cidrs = [
  "10.0.0.0/16",
  "10.1.0.0/16"
]

# ------------------------------------------------------------------------------
# VPC Endpoint IDs for AWS Network Firewall in centralized VPC
# ------------------------------------------------------------------------------
firewall_endpoints = [
  "vpce-ID", // AZ1 Firewall Endpoint
  "vpce-ID" // AZ2 Firewall Endpoint
]

# ------------------------------------------------------------------------------
# Subnet CIDRs (AZ1) to configure TGW routes for attached VPCs
# ------------------------------------------------------------------------------
az1_subnet_cidrs = [
  "10.3.0.0/17", //Dev DB
  "10.2.0.0/17", //Dev Workload
  "10.1.0.0/17", //prod DB
  "10.0.0.0/17", //prod Workload
]

# ------------------------------------------------------------------------------
# Subnet CIDRs (AZ2) to configure TGW routes for attached VPCs
# ------------------------------------------------------------------------------
az2_subnet_cidrs = [
  "10.3.128.0/17", //Dev DB
  "10.2.128.0/17", //Dev Workload
  "10.1.128.0/17", //prod DB
  "10.0.128.0/17", //prod Workload
]

# ------------------------------------------------------------------------------
# Common tags for all resources
# ------------------------------------------------------------------------------
tags = {
  Project     = "project"
  Owner       = "project"
  ManagedBy   = "Terraform"
  Environment = "Networking"
  CostCenter  = "NetworkingResources"
}
