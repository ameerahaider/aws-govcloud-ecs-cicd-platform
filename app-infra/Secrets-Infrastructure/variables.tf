# ------------------------------------------------------------------------------
# AWS region where resources will be deployed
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

variable "account_id" {
  description = "Name Prefix"
  type        = string
}

# ------------------------------------------------------------------------------
# Common tags to apply to all resources
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
