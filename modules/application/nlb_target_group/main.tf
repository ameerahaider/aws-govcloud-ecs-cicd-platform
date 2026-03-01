# ------------------------------------------------------------------------------
# Create a target group for the ALB to route traffic to ECS tasks
# ------------------------------------------------------------------------------
resource "aws_lb_target_group" "this" {
  name        = "${var.name}-tg"
  port        = var.port
  protocol    = "TCP"
  vpc_id      = var.vpc_id
  target_type = "ip"

  /*health_check {
    path = var.health_check_path
    //port                = var.port
    //interval            = 30
    //timeout             = 5
    //healthy_threshold   = 2
    //unhealthy_threshold = 2
    //matcher             = "200"
  }*/

  tags = var.tags
}
