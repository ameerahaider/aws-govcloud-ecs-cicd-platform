resource "aws_cloudwatch_log_group" "this" {
  name              = "${var.vpc_name}-flow-logs"
  retention_in_days = 365

}

data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["vpc-flow-logs.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "this" {
  name               = "${var.vpc_name}-flow-logs-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

data "aws_iam_policy_document" "this" {
  statement {
    effect = "Allow"

    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents",
      "logs:DescribeLogGroups",
      "logs:DescribeLogStreams",
    ]

    resources = ["${aws_cloudwatch_log_group.this.arn}:*"]
  }
}

resource "aws_iam_role_policy" "this" {
  name   = "${var.vpc_name}-flow-logs-policy"
  role   = aws_iam_role.this.id
  policy = data.aws_iam_policy_document.this.json
}

resource "aws_flow_log" "this" {
  iam_role_arn    = aws_iam_role.this.arn
  log_destination = aws_cloudwatch_log_group.this.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.main.id
}

// Create VPC with IPAM allocation
resource "aws_vpc" "main" {
  ipv4_ipam_pool_id    = var.ipam_pool_id
  ipv4_netmask_length  = var.vpc_netmask_length
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = merge(var.tags, {
    Name = var.vpc_name
  })
}

// Calculate subnet CIDRs
locals {
  vpc_cidr = aws_vpc.main.cidr_block

  // Total subnets = workload + db
  total_subnets = var.subnet_groups.subnet.count

  // For /24 VPC with 6 subnets, use /27 (32 IPs each)
  subnet_newbits = 1 // /16 + 1 = /17

  // Create all subnet CIDRs
  all_subnet_cidrs = [for i in range(local.total_subnets) :
    cidrsubnet(local.vpc_cidr, local.subnet_newbits, i)
  ]

  // Distribute CIDRs to groups
  subnet_cidrs = slice(local.all_subnet_cidrs, 0, local.total_subnets)
}

// Workload subnets
resource "aws_subnet" "subnet" {
  count                   = var.subnet_groups.subnet.count
  vpc_id                  = aws_vpc.main.id
  cidr_block              = local.subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = false

  tags = merge(var.tags, {
    Name = "${var.name}-${var.subnet_groups.subnet.name_prefix}-${count.index + 1}"
    Type = "Public"
    AZ   = var.availability_zones[count.index]
  })
}

// Route table for workload subnets
resource "aws_route_table" "rt" {
  count  = var.subnet_groups.subnet.count
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.name}-${var.subnet_groups.subnet.name_prefix}-rt-${count.index + 1}"
  }
}

// Associate workload subnets with workload route table
resource "aws_route_table_association" "rt" {
  count          = var.subnet_groups.subnet.count
  subnet_id      = aws_subnet.subnet[count.index].id
  route_table_id = aws_route_table.rt[count.index].id
}
