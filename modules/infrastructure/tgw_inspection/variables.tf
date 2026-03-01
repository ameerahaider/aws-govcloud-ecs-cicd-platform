variable "name" {
  description = "Name for the VPC"
  type        = string
}

variable "shared_account_ids" {
  description = "AWS account IDs to share TGW pools with"
  type        = list(string)
}

variable "vpc_id" {
  description = "The VPC to attach to TGW"
  type        = string
}

variable "subnet_ids" {
  description = "Subnets for the attachment (one per AZ)"
  type        = list(string)
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
  default     = {}
}