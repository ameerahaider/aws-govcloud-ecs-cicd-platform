//Create TGW
resource "aws_ec2_transit_gateway" "main" {
  description                     = "Central TGW for organization"
  auto_accept_shared_attachments = "enable"
  default_route_table_association = "disable"
  default_route_table_propagation = "disable"

  tags = merge(var.tags, {
    Name = "${var.name}-central-tgw"
    Environment = "network"
  })

}

//Create Route Tables
resource "aws_ec2_transit_gateway_route_table" "pre_inspection" {
  transit_gateway_id = aws_ec2_transit_gateway.main.id

  tags = merge(var.tags, {
    Name = "${var.name}-pre-inspection-rt"
  })
}

resource "aws_ec2_transit_gateway_route_table" "post_inspection" {
  transit_gateway_id = aws_ec2_transit_gateway.main.id

  tags = merge(var.tags, {
    Name = "${var.name}-post-inspection-rt"
  })
}

//Share with Dev and Prod
resource "aws_ram_resource_share" "main" {
  name = "${var.name}-TGW-share"
  allow_external_principals = true
}

resource "aws_ram_principal_association" "principals" {
  count = length(var.shared_account_ids)
  principal = var.shared_account_ids[count.index]
  resource_share_arn = aws_ram_resource_share.main.arn
}

resource "aws_ram_resource_association" "tgw" {
  count              = length(var.shared_account_ids)
  resource_arn       = aws_ec2_transit_gateway.main.arn
  resource_share_arn = aws_ram_resource_share.main.arn
}

//Network VPC Attachment
resource "aws_ec2_transit_gateway_vpc_attachment" "common_egress" {
  subnet_ids         = var.subnet_ids
  transit_gateway_id = aws_ec2_transit_gateway.main.id
  vpc_id             = var.vpc_id
  appliance_mode_support = "enable" # For inspection traffic

  tags = merge(var.tags, {
    Name = "${var.name}-network-to-tgw"
  })
}

# Post-inspection: associate Network VPC
resource "aws_ec2_transit_gateway_route_table_association" "post_inspection_network" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.common_egress.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.post_inspection.id
}