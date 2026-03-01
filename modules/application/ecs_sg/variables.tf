# ------------------------------------------------------------------------------
# Name prefix used for security groups
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name prefix used to construct security group names"
}

# ------------------------------------------------------------------------------
# VPC ID where security groups will be created
# ------------------------------------------------------------------------------
variable "vpc_id" {
  type        = string
  description = "VPC ID for security group creation"
}

# ------------------------------------------------------------------------------
# CIDR block of the network VPC to allow ingress from
# ------------------------------------------------------------------------------
variable "vpc_cidr" {
  type        = string
  description = "CIDR block of the network VPC for ingress rules"
}

# ------------------------------------------------------------------------------
# Tags to apply to security groups
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to security groups"
}
