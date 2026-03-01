
# ------------------------------------------------------------------------------
# Outputs for Workload VPC
# ------------------------------------------------------------------------------

output "workload_vpc_id" {
  description = "VPC ID of the workload VPC"
  value       = module.workload_vpc.vpc_id
}

output "workload_vpc_cidr" {
  description = "CIDR block of the workload VPC"
  value       = module.workload_vpc.vpc_cidr
}

output "workload_private_subnet_ids" {
  description = "Private subnet IDs of the workload VPC"
  value       = module.workload_vpc.subnets_ids
}

output "workload_route_table_ids" {
  description = "Route table IDs of the workload VPC"
  value       = module.workload_vpc.route_table_ids
}

# ------------------------------------------------------------------------------
# Outputs for DB VPC
# ------------------------------------------------------------------------------

output "db_vpc_id" {
  description = "VPC ID of the database VPC"
  value       = module.db_vpc.vpc_id
}

output "db_vpc_cidr" {
  description = "CIDR block of the database VPC"
  value       = module.db_vpc.vpc_cidr
}

output "db_private_subnet_ids" {
  description = "Private subnet IDs of the database VPC"
  value       = module.db_vpc.subnets_ids
}

output "db_route_table_ids" {
  description = "Route table IDs of the database VPC"
  value       = module.db_vpc.route_table_ids
}

# ------------------------------------------------------------------------------
# Outputs for Transit Gateway Attachments
# ------------------------------------------------------------------------------

output "tgw_workload_attachment_id" {
  description = "Transit Gateway attachment ID for the workload VPC"
  value       = module.tgw_workload.tgw_attachment_id
}

output "tgw_db_attachment_id" {
  description = "Transit Gateway attachment ID for the database VPC"
  value       = module.tgw_db.tgw_attachment_id
}
