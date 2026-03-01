variable "network_account_id" {
  description = "AWS account ID of Network Account"
  type        = string
}

variable "subnet_ids" {
  description = "Subnets for the attachment (one per AZ)"
  type        = list(string)
}

variable "vpc_id" {
  description = "The VPC to attach to TGW"
  type        = string
}

variable "vpc_type" {
  type = string
}

variable "rt_ids" {
  type = list(string)
}


variable "tags" {
  description = "Tags for resources"
  type        = map(string)
  default     = {}
}
