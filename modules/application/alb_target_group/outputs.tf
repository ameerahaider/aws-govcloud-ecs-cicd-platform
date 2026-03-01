# ------------------------------------------------------------------------------
# Output the ARN of the target group
# ------------------------------------------------------------------------------
output "tg_arn" {
  value       = aws_lb_target_group.this.arn
  description = "ARN of the target group created for the ALB"
}
