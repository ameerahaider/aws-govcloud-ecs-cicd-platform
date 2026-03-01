# ------------------------------------------------------------------------------
# AWS region in which to deploy all resources
# ------------------------------------------------------------------------------
variable "region" {
  description = "Region name"
  type        = string
}

# ------------------------------------------------------------------------------
# Name for the deployment used in tagging and resource naming
# ------------------------------------------------------------------------------
variable "name" {
  description = "Name Prefix"
  type        = string
}

variable "env" {
  description = "Name Prefix"
  type        = string
}

variable "alb_prefix" {
  description = "Name Prefix"
  type        = string
}

# ------------------------------------------------------------------------------
# ID of the centralized VPC
# ------------------------------------------------------------------------------
variable "vpc_id" {
  description = "Name for the VPC"
  type        = string
}

# ------------------------------------------------------------------------------
# Public Subnet IDs of the centralized VPC
# ------------------------------------------------------------------------------
variable "public_subnet_ids" {
  description = "Public Subnet IDs for the VPC"
  type        = list(string)
}

# ------------------------------------------------------------------------------
# ALB Domains
# ------------------------------------------------------------------------------
variable "frontend_alb_domain" {
  description = "Domain Associated with the frontend ALB"
  type        = string
}

variable "backend_alb_domain" {
  description = "Domain Associated with the backend ALB"
  type        = string
}

# ------------------------------------------------------------------------------
# Idle Timeout of ALB
# ------------------------------------------------------------------------------
variable "idle_timeout" {
  type = string
}


# ------------------------------------------------------------------------------
# Common tags to apply across all provisioned resources
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
