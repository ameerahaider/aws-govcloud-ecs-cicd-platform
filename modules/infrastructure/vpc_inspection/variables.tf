// Name identifier for naming resources consistently
variable "name" {
  description = "Name for the Resources"
  type        = string
}

// Specific name tag for the VPC resource
variable "vpc_name" {
  description = "Name for the VPC"
  type        = string
}

// IPAM Pool ID to allocate VPC CIDR from
variable "ipam_pool_id" {
  description = "IPAM pool ID to allocate CIDR from"
  type        = string
}

// Netmask length used for CIDR allocation (e.g., /24)
variable "vpc_netmask_length" {
  description = "Netmask length for VPC CIDR (e.g., 24 for /24)"
  type        = number
  default     = 24
}

// List of Availability Zones to distribute subnets across
variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
}

// Object defining subnet groups and counts per type
variable "subnet_groups" {
  description = "Configuration for subnet groups"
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
  default = {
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
}

// Firewall Endpoints
variable "firewall_endpoints" {
  description = "List of Firewall Endpoints"
  type        = list(string)
}

// Tags to apply to all resources
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
