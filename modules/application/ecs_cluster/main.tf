# ------------------------------------------------------------------------------
# Create an ECS cluster with Container Insights enabled
# ------------------------------------------------------------------------------
resource "aws_ecs_cluster" "this" {
  name = "${var.name}-${var.service_type}-ecs-cluster"
  tags = var.tags

  setting {
    name  = "containerInsights"
    value = "enhanced"
  }
}
