# ------------------------------------------------------------------------------
# Create a security group for the ALB with HTTP ingress and all traffic egress
# ------------------------------------------------------------------------------
resource "aws_security_group" "nlb_sg" {
  name        = "${var.name}-nlb-sg"
  description = "Security group for ALB"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = [var.network_cidr]
    description = "Allow HTTP from Network Account"
  }
  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = [var.network_cidr]
    description = "Allow HTTP from Network Account"
  }
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.network_cidr]
    description = "Allow HTTPS from Network Account"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow outbound HTTPS"
  }

  tags = var.tags
}
