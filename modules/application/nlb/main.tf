# ------------------------------------------------------------------------------
# Create an Application Load Balancer (ALB) for ECS services
# ------------------------------------------------------------------------------
resource "aws_lb" "this" {
  name                       = "${var.name}-nlb"
  internal                   = true
  load_balancer_type         = "network"
  security_groups            = [var.sg_id]
  subnets                    = var.public_subnets
  enable_deletion_protection = true

  tags = var.tags
}

# ------------------------------------------------------------------------------
# Create an HTTP listener on port 80 for the ALB
# ------------------------------------------------------------------------------
resource "aws_lb_listener" "tcp" {
  load_balancer_arn = aws_lb.this.arn
  port              = var.port
  protocol          = "TCP"

  default_action {
    type             = "forward"
    target_group_arn = var.tg_arn
  }
}
