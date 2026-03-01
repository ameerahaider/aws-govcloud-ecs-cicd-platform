# ------------------------------------------------------------------------------
# Name prefix for ALB resources
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name prefix used for naming the ALB and related resources"
}

# ------------------------------------------------------------------------------
# Public subnet IDs where the ALB will be deployed
# ------------------------------------------------------------------------------
variable "public_subnets" {
  type        = list(string)
  description = "List of public subnet IDs for ALB deployment"
}

# ------------------------------------------------------------------------------
# Security Group ID to associate with the ALB
# ------------------------------------------------------------------------------
variable "sg_id" {
  type        = string
  description = "Security Group ID for the ALB"
}

# ------------------------------------------------------------------------------
# ARN of the default target group to forward traffic to
# ------------------------------------------------------------------------------
variable "tg_arn" {
  type        = string
  description = "ARN of the default target group for the ALB listener"
}
# ------------------------------------------------------------------------------
# VPC ID where the ALB is deployed
# ------------------------------------------------------------------------------
variable "vpc_id" {
  type        = string
  description = "VPC ID in which the ALB is deployed"
}
variable "port" {
  type        = string
  description = "VPC ID in which to create the target group"
}

# ------------------------------------------------------------------------------
# Access Logging Bucket ID for ALB
# ------------------------------------------------------------------------------
variable "alb_logs_bucket" {
  type        = string
  description = "Access Logging Bucket ID for ALB"
}

# ------------------------------------------------------------------------------
# Tags to apply to ALB resources
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to ALB and related resources"
}
