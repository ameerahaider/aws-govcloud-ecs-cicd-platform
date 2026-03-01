# ------------------------------------------------------------------------------
# Name prefix used for the target group
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name prefix used to construct the target group name"
}

# ------------------------------------------------------------------------------
# VPC ID where the target group will be created
# ------------------------------------------------------------------------------
variable "vpc_id" {
  type        = string
  description = "VPC ID in which to create the target group"
}

variable "port" {
  type        = string
  description = "VPC ID in which to create the target group"
}
variable "health_check_path" {
  type        = string
  description = "VPC ID in which to create the target group"
}
variable "status_code" {
  type        = string
  description = "VPC ID in which to create the target group"
}
# ------------------------------------------------------------------------------
# Tags to apply to the target group
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the target group"
}
