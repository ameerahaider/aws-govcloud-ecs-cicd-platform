#===================================================================================
# Define outputs for VPC ID
#===================================================================================

output "vpc_id" {
  description = "The ID of the VPC"
  value = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "The ID of the VPC"
  value = aws_vpc.main.cidr_block
}

output "vpc_name" {
  description = "The ID of the VPC"
  value = aws_vpc.main.tags["Name"]
}

#===================================================================================
# Define outputs for TGW Subnets ID
#===================================================================================

output "subnets_ids" {
  description = "The IDs of the tgw subnets"
  value = aws_subnet.subnet[*].id
}


#===================================================================================
# Define outputs for Route Tables IDs
#===================================================================================

output "route_table_ids" {
  value = [for rt in aws_route_table.rt : rt.id]
  description = "List of route table IDs created for workload subnets"
}