# ------------------------------------------------------------------------------
# Name prefix used for the ECS service
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name prefix used for the ECS service (e.g., 'project')"
}

# ------------------------------------------------------------------------------
# Service type used to differentiate ECS services (e.g., frontend, backend)
# ------------------------------------------------------------------------------
variable "service_type" {
  type        = string
  description = "Service type used to differentiate ECS services (e.g., 'backend', 'frontend', 'api')"
}

# ------------------------------------------------------------------------------
# Name of the ECS cluster where the service will run
# ------------------------------------------------------------------------------
variable "cluster_name" {
  type        = string
  description = "Name of the ECS cluster for the service (must exist)"
}

# ------------------------------------------------------------------------------
# ARN of the ECS task definition to run in the service
# ------------------------------------------------------------------------------
variable "task_def_arn" {
  type        = string
  description = "ARN of the ECS task definition (must exist and be active)"
}

# ------------------------------------------------------------------------------
# List of private subnet IDs for the ECS service network configuration
# ------------------------------------------------------------------------------
variable "private_subnets" {
  type        = list(string)
  description = "List of private subnet IDs for ECS service networking (must be in the same VPC)"
}

# ------------------------------------------------------------------------------
# Security Group ID associated with the ECS service tasks
# ------------------------------------------------------------------------------
variable "ecs_sg_id" {
  type        = string
  description = "Security Group ID for ECS service tasks (must exist in the same VPC)"
}

# ------------------------------------------------------------------------------
# Port on which the service listens
# ------------------------------------------------------------------------------
variable "service_port" {
  type        = string
  description = "Port on which the service listens (e.g., '8000' for Django, '3000' for React)"
}

# ------------------------------------------------------------------------------
# ARN of the target group for load balancer integration
# ------------------------------------------------------------------------------
variable "target_group_arn" {
  type        = string
  description = "ARN of the target group for load balancer integration (must exist)"
}

# ------------------------------------------------------------------------------
# Tags to apply to the ECS service
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the ECS service for cost tracking and resource management"
  default     = {}
}
