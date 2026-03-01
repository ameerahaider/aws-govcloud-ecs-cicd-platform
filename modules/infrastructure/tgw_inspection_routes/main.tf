/*# Generate route combinations for AZ1
locals {
  az1_routes = flatten([
    for rt_id in var.az1_rt_ids : [
      for cidr in var.az1_subnet_cidrs : {
        route_table_id         = rt_id
        destination_cidr_block = cidr
        az                     = "az1"
      }
    ]
  ])

  az2_routes = flatten([
    for rt_id in var.az2_rt_ids : [
      for cidr in var.az2_subnet_cidrs : {
        route_table_id         = rt_id
        destination_cidr_block = cidr
        az                     = "az2"
      }
    ]
  ])

  all_routes = concat(local.az1_routes, local.az2_routes)
}

# Single aws_route resource with for_each across AZ1 and AZ2
resource "aws_route" "to_tgw" {
  for_each = {
    for idx, route in local.all_routes :
    "${route.az}-${route.route_table_id}-${replace(route.destination_cidr_block, "/", "-")}" => route
  }

  route_table_id         = each.value.route_table_id
  destination_cidr_block = each.value.destination_cidr_block
  transit_gateway_id     = var.tgw_id
}
*/

# ------------------------------------------------------------------------------
# Create static routes in all route tables to send traffic to TGW
# ------------------------------------------------------------------------------
resource "aws_route" "to_tgw" {
  for_each = toset(var.inspection_rt_ids)

  route_table_id         = each.value
  destination_cidr_block = "10.0.0.0/8"
  transit_gateway_id     = var.tgw_id
}
