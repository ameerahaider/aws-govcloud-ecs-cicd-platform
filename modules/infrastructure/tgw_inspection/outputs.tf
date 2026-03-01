output "network_attachment_id" {
  value = aws_ec2_transit_gateway_vpc_attachment.common_egress.id
}

output "pre_inspection_rt_id" {
  value = aws_ec2_transit_gateway_route_table.pre_inspection.id
}

output "post_inspection_rt_id" {
  value = aws_ec2_transit_gateway_route_table.post_inspection.id
}

output "tgw_id" {
  value = aws_ec2_transit_gateway.main.id
}
