# ------------------------------------------------------------------------------
# Output the ID of the ECS Front tasks security group
# ------------------------------------------------------------------------------
output "frontend_ecs_sg" {
  value       = aws_security_group.frontend_ecs_sg.id
  description = "ID of the security group for ECS Front tasks"
}

# ------------------------------------------------------------------------------
# Output the ID of the ECS Backend tasks security group
# ------------------------------------------------------------------------------
output "backend_ecs_sg" {
  value       = aws_security_group.backend_ecs_sg.id
  description = "ID of the security group for ECS Backend tasks"
}
