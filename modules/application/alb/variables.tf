# ------------------------------------------------------------------------------
# Name prefix for ALB resources
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name prefix used for naming the ALB and related resources (e.g., 'project')"
}

# ------------------------------------------------------------------------------
# Public subnet IDs where the ALB will be deployed
# ------------------------------------------------------------------------------
variable "public_subnets" {
  type        = list(string)
  description = "List of public subnet IDs for ALB deployment across multiple availability zones"
}

# ------------------------------------------------------------------------------
# ARN of the default target group to forward traffic to
# ------------------------------------------------------------------------------
variable "target_group_arn" {
  type        = string
  description = "ARN of the default target group for the ALB listener (e.g., ECS service target group)"
}

# ------------------------------------------------------------------------------
# VPC ID where the ALB is deployed
# ------------------------------------------------------------------------------
variable "vpc_id" {
  type        = string
  description = "VPC ID in which the ALB is deployed"
}

# ------------------------------------------------------------------------------
# ACM certificate ARN for SSL/TLS termination
# ------------------------------------------------------------------------------
variable "acm_certificate_arn" {
  type        = string
  description = "ARN of the ACM certificate to associate with the ALB listener for HTTPS traffic"
}

# ------------------------------------------------------------------------------
# Domain for ALB
# ------------------------------------------------------------------------------
variable "alb_domain" {
  type        = string
  description = "Domain associated with the ALB"
}

# ------------------------------------------------------------------------------
# S3 bucket for ALB access logs
# ------------------------------------------------------------------------------
variable "logs_bucket" {
  type        = string
  description = "S3 bucket name for storing ALB access logs (must exist and be in the same region)"
}

# ------------------------------------------------------------------------------
# Idle Timeout of ALB
# ------------------------------------------------------------------------------
variable "idle_timeout" {
  type = string
}

# ------------------------------------------------------------------------------
# Tags to apply to ALB resources
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to ALB and related resources for cost tracking and resource management"
  default     = {}
}
