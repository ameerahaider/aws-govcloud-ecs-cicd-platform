# ------------------------------------------------------------------------------
# Output the name of the ECS cluster
# ------------------------------------------------------------------------------
output "cluster_name" {
  value       = aws_ecs_cluster.this.name
  description = "Name of the ECS cluster"
}
