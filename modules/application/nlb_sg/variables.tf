# ------------------------------------------------------------------------------
# Name prefix used for the security group
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name prefix used to construct the security group name"
}

# ------------------------------------------------------------------------------
# VPC ID where the security group will be created
# ------------------------------------------------------------------------------
variable "vpc_id" {
  type        = string
  description = "VPC ID in which to create the security group"
}

# ------------------------------------------------------------------------------
# CIDR to Allow
# ------------------------------------------------------------------------------
variable "network_cidr" {
  type        = string
  description = "CIDR to Allow"
}

# ------------------------------------------------------------------------------
# Tags to apply to the security group
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the security group"
}
