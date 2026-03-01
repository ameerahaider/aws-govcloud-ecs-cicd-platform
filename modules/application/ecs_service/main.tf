data "aws_ecs_task_definition" "latest" {
  task_definition = "${var.name}-${var.service_type}-task"
}

# ------------------------------------------------------------------------------
# Create an ECS Fargate service with specified task definition and network config
# ------------------------------------------------------------------------------
resource "aws_ecs_service" "this" {
  name    = "${var.name}-${var.service_type}-service"
  cluster = var.cluster_name
  //task_definition = var.task_def_arn
  task_definition        = data.aws_ecs_task_definition.latest.arn
  launch_type            = "FARGATE"
  desired_count          = 1
  enable_execute_command = true
  lifecycle {
    ignore_changes = [task_definition]
  }

  network_configuration {
    subnets          = var.private_subnets
    security_groups  = [var.ecs_sg_id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.target_group_arn
    container_name   = var.service_type
    container_port   = var.service_port
  }


  tags = var.tags
}
