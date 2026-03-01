# ------------------------------------------------------------------------------
# Name prefix used for the ECS cluster
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name prefix used to construct the ECS cluster name (e.g., 'project')"
}

# ------------------------------------------------------------------------------
# Service type used in ECS cluster naming (e.g., frontend, backend)
# ------------------------------------------------------------------------------
variable "service_type" {
  type        = string
  description = "Service type used to differentiate ECS clusters (e.g., 'backend', 'frontend', 'api')"
}

# ------------------------------------------------------------------------------
# Tags to apply to the ECS cluster
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the ECS cluster for cost tracking and resource management"
  default     = {}
}
