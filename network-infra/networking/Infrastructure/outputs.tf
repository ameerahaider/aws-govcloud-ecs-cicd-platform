# ------------------------------------------------------------------------------
# Outputs for IPAM Configuration
# ------------------------------------------------------------------------------

output "ipam_pool_id" {
  description = "ID of the networking IPAM pool"
  value       = module.ipam.ipam_id
}

# ------------------------------------------------------------------------------
# Outputs for Centralized Inspection VPC
# ------------------------------------------------------------------------------

output "network_vpc_id" {
  description = "ID of the centralized inspection VPC"
  value       = module.vpc.vpc_id
}

output "network_vpc_cidr" {
  description = "CIDR block of the centralized inspection VPC"
  value       = module.vpc.vpc_cidr
}

output "tgw_subnets_ids" {
  description = "List of subnet IDs for TGW attachment"
  value       = module.vpc.tgw_subnets_ids
}

output "public_subnets_ids" {
  description = "List of public subnet IDs"
  value       = module.vpc.public_subnets_ids
}

output "inspection_subnets_ids" {
  description = "List of inspection subnet IDs"
  value       = module.vpc.inspection_subnets_ids
}

output "all_route_table_ids" {
  description = "List of all route table IDs in the inspection VPC"
  value       = module.vpc.all_route_table_ids
}

# ------------------------------------------------------------------------------
# Outputs for Transit Gateway
# ------------------------------------------------------------------------------

output "tgw_id" {
  description = "ID of the Transit Gateway"
  value       = module.tgw.tgw_id
}

output "pre_inspection_rt_id" {
  description = "ID of the TGW pre-inspection route table"
  value       = module.tgw.pre_inspection_rt_id
}

output "post_inspection_rt_id" {
  description = "ID of the TGW post-inspection route table"
  value       = module.tgw.post_inspection_rt_id
}
