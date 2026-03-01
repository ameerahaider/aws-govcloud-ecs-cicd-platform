# ------------------------------------------------------------------------------
# AWS account IDs to share IPAM pools and TGW resources with
# ------------------------------------------------------------------------------
variable "shared_account_ids" {
  description = "AWS account IDs to share IPAM pools with"
  type        = list(string)
}

# ------------------------------------------------------------------------------
# AWS region in which to deploy all resources
# ------------------------------------------------------------------------------
variable "region" {
  description = "Region name"
  type        = string
}

# ------------------------------------------------------------------------------
# List of availability zones for subnet distribution
# ------------------------------------------------------------------------------
variable "availability_zones" {
  description = "List of availability zones (must match subnet counts)"
  type        = list(string)
}

# ------------------------------------------------------------------------------
# Name for the deployment used in tagging and resource naming
# ------------------------------------------------------------------------------
variable "name" {
  description = "Name Prefix"
  type        = string
}

# ------------------------------------------------------------------------------
# Name to assign to the centralized VPC (e.g., 'acme-network-vpc')
# ------------------------------------------------------------------------------
variable "vpc_name" {
  description = "Name for the VPC"
  type        = string
}

# ------------------------------------------------------------------------------
# CIDR netmask length to allocate from IPAM pool (e.g., 24 = /24)
# ------------------------------------------------------------------------------
variable "vpc_netmask_length" {
  description = "Netmask length for VPC CIDR (e.g., 24 for /24)"
  type        = number
  default     = 24
}

# ------------------------------------------------------------------------------
# Subnet group configurations for VPC layout
# - Defines public, TGW, inspection, and VPN subnets
# ------------------------------------------------------------------------------
variable "subnet_groups" {
  description = "Configuration for public, tgw, and inspection subnets"
  type = object({
    public = object({
      name_prefix = string
      count       = number
    })
    tgw = object({
      name_prefix = string
      count       = number
    })
    inspection = object({
      name_prefix = string
      count       = number
    })
    vpnclient = object({
      name_prefix = string
      count       = number
    })
  })
}

# ------------------------------------------------------------------------------
# Common tags to apply across all provisioned resources
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

# ------------------------------------------------------------------------------
# TGW attachment IDs for Dev VPCs
# ------------------------------------------------------------------------------
variable "dev_attachment_ids" {
  type = list(string)
}

# ------------------------------------------------------------------------------
# CIDR blocks for Dev VPCs
# ------------------------------------------------------------------------------
variable "dev_cidrs" {
  type = list(string)
}

# ------------------------------------------------------------------------------
# TGW attachment IDs for Prod VPCs
# ------------------------------------------------------------------------------
variable "prod_attachment_ids" {
  type = list(string)
}

# ------------------------------------------------------------------------------
# CIDR blocks for Prod VPCs
# ------------------------------------------------------------------------------
variable "prod_cidrs" {
  type = list(string)
}

# ------------------------------------------------------------------------------
# List of AWS Network Firewall endpoint IDs used for centralized inspection
# ------------------------------------------------------------------------------
variable "firewall_endpoints" {
  description = "List of Firewall Endpoints"
  type        = list(string)
}

# ------------------------------------------------------------------------------
# Subnet CIDR blocks for AZ1 (used to configure routes to TGW)
# ------------------------------------------------------------------------------
variable "az1_subnet_cidrs" {
  type = list(string)
}

# ------------------------------------------------------------------------------
# Subnet CIDR blocks for AZ2 (used to configure routes to TGW)
# ------------------------------------------------------------------------------
variable "az2_subnet_cidrs" {
  type = list(string)
}
