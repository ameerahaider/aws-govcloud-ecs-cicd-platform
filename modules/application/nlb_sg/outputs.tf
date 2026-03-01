# ------------------------------------------------------------------------------
# Output the ID of the ALB security group
# ------------------------------------------------------------------------------
output "sg_id" {
  value       = aws_security_group.nlb_sg.id
  description = "ID of the security group created for the ALB"
}
