// Output: VPC ID

output "vpc_name" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.tags["Name"]
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

// Output: VPC CIDR Block
output "vpc_cidr" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.cidr_block
}

// Output: Public Subnet IDs
output "public_subnets_ids" {
  description = "The IDs of the public subnets"
  value       = aws_subnet.public[*].id
}

// Output: TGW Subnet IDs
output "tgw_subnets_ids" {
  description = "The IDs of the tgw subnets"
  value       = aws_subnet.tgw[*].id
}

// Output: Inspection Subnet IDs
output "inspection_subnets_ids" {
  description = "The IDs of the inspection subnets"
  value       = aws_subnet.inspection[*].id
}

// Output: Internet Gateway ID
output "internet_gateway_id" {
  description = "The ID of the internet gateway"
  value       = aws_internet_gateway.main.id
}

// Output: NAT Gateway ID
output "nat_gateway_id" {
  description = "The ID of the NAT gateway"
  value       = aws_nat_gateway.gw.id
}

// Output: All subnets combined
output "all_subnet_ids" {
  description = "Combined list of all subnet IDs"
  value = concat(
    aws_subnet.public[*].id,
    aws_subnet.tgw[*].id,
    aws_subnet.inspection[*].id,
    aws_subnet.vpnclient[*].id
  )
}

// Output: All Route Table IDs
output "all_route_table_ids" {
  value = concat(
    [for rt in aws_route_table.public : rt.id],
    [for rt in aws_route_table.tgw : rt.id],
    [for rt in aws_route_table.inspection : rt.id],
    [for rt in aws_route_table.vpnclient : rt.id]
  )
  description = "List of all route table IDs (public, tgw, inspection, vpn client)"
}

output "az1_rt_ids" {
  value = [
    //aws_route_table.public[0].id,
    //aws_route_table.tgw[0].id,
    aws_route_table.inspection[0].id,
    aws_route_table.vpnclient[0].id,
  ]
  description = "Route Table IDs in AZ 1"
}

output "az2_rt_ids" {
  value = [
    //aws_route_table.public[1].id,
    //aws_route_table.tgw[1].id,
    aws_route_table.inspection[1].id,
    aws_route_table.vpnclient[1].id
  ]
  description = "Route Table IDs in AZ 2"
}

output "inspection_rt_ids" {
  description = "Route Table IDs in AZ 1 and AZ 2"
  value = [
    aws_route_table.inspection[0].id,
    aws_route_table.inspection[1].id
  ]
}
