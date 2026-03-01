# ------------------------------------------------------------------------------
# Name prefix for VPC and subnet resources
# ------------------------------------------------------------------------------
variable "name" {
  description = "Name prefix for VPC and subnet resources (e.g., 'project', 'app-prod')"
  type        = string
}

# ------------------------------------------------------------------------------
# Display name for the VPC
# ------------------------------------------------------------------------------
variable "vpc_name" {
  description = "Display name for the VPC (e.g., 'project Production VPC')"
  type        = string
}

# ------------------------------------------------------------------------------
# IPAM pool ID for CIDR allocation
# ------------------------------------------------------------------------------
variable "ipam_pool_id" {
  description = "IPAM pool ID to allocate CIDR from (must exist and be in the same region)"
  type        = string
}

# ------------------------------------------------------------------------------
# Netmask length for VPC CIDR
# ------------------------------------------------------------------------------
variable "vpc_netmask_length" {
  description = "Netmask length for VPC CIDR (e.g., 24 for /24, 25 for /25)"
  type        = number
  default     = 24
}

# ------------------------------------------------------------------------------
# Availability zones for subnet deployment
# ------------------------------------------------------------------------------
variable "availability_zones" {
  description = "List of availability zones for subnet deployment (e.g., ['us-east-1a', 'us-east-1b'])"
  type        = list(string)
}

# ------------------------------------------------------------------------------
# Configuration for subnet groups
# ------------------------------------------------------------------------------
variable "subnet_groups" {
  description = "Configuration for subnet groups with name_prefix and count"
  type = object({
    subnet = object({
      name_prefix = string
      count       = number
    })
  })
  default = {
    subnet = {
      name_prefix = "workload"
      count       = 2
    }
  }
}

# ------------------------------------------------------------------------------
# Tags to apply to all resources
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to all resources for cost tracking and resource management"
  type        = map(string)
  default     = {}
}
