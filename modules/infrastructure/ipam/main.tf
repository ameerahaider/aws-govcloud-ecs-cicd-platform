# Create the IPAM instance
resource "aws_vpc_ipam" "main" {
  description = "Main IPAM for organization"

  operating_regions {
    region_name = var.operating_regions[0]
  }

  dynamic "operating_regions" {
    for_each = length(var.operating_regions) > 1 ? slice(var.operating_regions, 1, length(var.operating_regions)) : []
    content {
      region_name = operating_regions.value
    }
  }

  tags = merge(var.tags, {
    Name = "${var.name}-ipam"
  })
}

# Create top-level pool
resource "aws_vpc_ipam_pool" "top_level" {
  address_family = "ipv4"
  ipam_scope_id  = aws_vpc_ipam.main.private_default_scope_id
  description    = "Top level pool for entire organization"

  tags = merge(var.tags, {
    Name = "${var.name}-ipam-top-level"
  })
}

# Add CIDR to top-level pool
resource "aws_vpc_ipam_pool_cidr" "top_level" {
  ipam_pool_id = aws_vpc_ipam_pool.top_level.id
  cidr         = var.top_level_cidr
}

# Create networking environment pool
resource "aws_vpc_ipam_pool" "networking" {
  address_family      = "ipv4"
  ipam_scope_id       = aws_vpc_ipam.main.private_default_scope_id
  source_ipam_pool_id = aws_vpc_ipam_pool.top_level.id
  description         = "Pool for networking environment"
  locale              = var.operating_regions[0]

  tags = merge(var.tags, {
    Name = "${var.name}-ipam-networking"
  })
}

# Add CIDR to networking pool
resource "aws_vpc_ipam_pool_cidr" "networking" {
  ipam_pool_id = aws_vpc_ipam_pool.networking.id
  cidr         = "10.4.0.0/16" # /20 gives us 4096 IPs
}

# Create dev workload environment pool
resource "aws_vpc_ipam_pool" "dev_workload" {
  address_family      = "ipv4"
  ipam_scope_id       = aws_vpc_ipam.main.private_default_scope_id
  source_ipam_pool_id = aws_vpc_ipam_pool.top_level.id
  description         = "Pool for dev workload environment"
  locale              = var.operating_regions[0]

  tags = merge(var.tags, {
    Name = "${var.name}-ipam-dev-workload"
    Type = "workload"
  })
}

# Add CIDR to dev pool
resource "aws_vpc_ipam_pool_cidr" "dev_workload" {
  ipam_pool_id = aws_vpc_ipam_pool.dev_workload.id
  cidr         = "10.2.0.0/16" # /20 gives us 4096 IPs, non-overlapping
}

# Create dev db environment pool
resource "aws_vpc_ipam_pool" "dev_db" {
  address_family      = "ipv4"
  ipam_scope_id       = aws_vpc_ipam.main.private_default_scope_id
  source_ipam_pool_id = aws_vpc_ipam_pool.top_level.id
  description         = "Pool for dev DB environment"
  locale              = var.operating_regions[0]

  tags = merge(var.tags, {
    Name = "${var.name}-ipam-dev-db"
    Type = "db"
  })
}

resource "aws_vpc_ipam_pool_cidr" "dev_db" {
  ipam_pool_id = aws_vpc_ipam_pool.dev_db.id
  cidr         = "10.3.0.0/16"
}


# Create prod workload environment pool
resource "aws_vpc_ipam_pool" "prod_workload" {
  address_family      = "ipv4"
  ipam_scope_id       = aws_vpc_ipam.main.private_default_scope_id
  source_ipam_pool_id = aws_vpc_ipam_pool.top_level.id
  description         = "Pool for prod workload environment"
  locale              = var.operating_regions[0]

  tags = merge(var.tags, {
    Name = "${var.name}-ipam-prod-workload"
    Type = "workload"
  })
}

# Add CIDR to prod pool
resource "aws_vpc_ipam_pool_cidr" "prod_workload" {
  ipam_pool_id = aws_vpc_ipam_pool.prod_workload.id
  cidr         = "10.0.0.0/16" # /20 gives us 4096 IPs, non-overlapping
}

# Create prod db environment pool
resource "aws_vpc_ipam_pool" "prod_db" {
  address_family      = "ipv4"
  ipam_scope_id       = aws_vpc_ipam.main.private_default_scope_id
  source_ipam_pool_id = aws_vpc_ipam_pool.top_level.id
  description         = "Pool for prod DB environment"
  locale              = var.operating_regions[0]

  tags = merge(var.tags, {
    Name = "${var.name}-ipam-prod-db"
    Type = "db"
  })
}

resource "aws_vpc_ipam_pool_cidr" "prod_db" {
  ipam_pool_id = aws_vpc_ipam_pool.prod_db.id
  cidr         = "10.1.0.0/16"
}

# Share pools with other accounts if specified
resource "aws_ram_resource_share" "ipam_pools" {
  count                     = length(var.shared_account_ids) > 0 ? 1 : 0
  name                      = "${var.name}-ipam-pool-share"
  allow_external_principals = true

  tags = var.tags
}

resource "aws_ram_resource_association" "dev_workload" {
  count              = length(var.shared_account_ids) > 0 ? 1 : 0
  resource_arn       = aws_vpc_ipam_pool.dev_workload.arn
  resource_share_arn = aws_ram_resource_share.ipam_pools[0].arn
}

resource "aws_ram_resource_association" "prod_workload" {
  count              = length(var.shared_account_ids) > 0 ? 1 : 0
  resource_arn       = aws_vpc_ipam_pool.prod_workload.arn
  resource_share_arn = aws_ram_resource_share.ipam_pools[0].arn
}

resource "aws_ram_resource_association" "dev_db_pool" {
  count              = length(var.shared_account_ids) > 0 ? 1 : 0
  resource_arn       = aws_vpc_ipam_pool.dev_db.arn
  resource_share_arn = aws_ram_resource_share.ipam_pools[0].arn
}

resource "aws_ram_resource_association" "prod_db_pool" {
  count              = length(var.shared_account_ids) > 0 ? 1 : 0
  resource_arn       = aws_vpc_ipam_pool.prod_db.arn
  resource_share_arn = aws_ram_resource_share.ipam_pools[0].arn
}

resource "aws_ram_principal_association" "accounts" {
  count              = length(var.shared_account_ids)
  principal          = var.shared_account_ids[count.index]
  resource_share_arn = aws_ram_resource_share.ipam_pools[0].arn
}
