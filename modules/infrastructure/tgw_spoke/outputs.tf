# ------------------------------------------------------------------------------
# Outputs for Transit Gateway Attachments
# ------------------------------------------------------------------------------
output "tgw_attachment_id" {
  description = "Transit Gateway attachment ID for VPC"
  value       = aws_ec2_transit_gateway_vpc_attachment.vpc_to_tgw.id
}
