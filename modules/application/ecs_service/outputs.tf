# ------------------------------------------------------------------------------
# Output the name of the ECS service
# ------------------------------------------------------------------------------
output "service_name" {
  value       = aws_ecs_service.this.name
  description = "Name of the ECS service"
}
