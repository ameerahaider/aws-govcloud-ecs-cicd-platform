//Get TGW
data "aws_ec2_transit_gateway" "shared_tgw" {
  filter {
    name   = "owner-id"
    values = [var.network_account_id]
  }
}

//Create TGW VPC Attachment
resource "aws_ec2_transit_gateway_vpc_attachment" "vpc_to_tgw" {
  subnet_ids             = var.subnet_ids # workload subnets
  transit_gateway_id     = data.aws_ec2_transit_gateway.shared_tgw.id
  vpc_id                 = var.vpc_id
  appliance_mode_support = "enable" # For inspection traffic

  tags = merge(var.tags, {
    Name = "${var.vpc_type}-to-tgw"
  })
}

resource "aws_route" "workload_subnet_to_tgw" {
  count = length(var.rt_ids)

  route_table_id         = var.rt_ids[count.index]
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = data.aws_ec2_transit_gateway.shared_tgw.id
}
