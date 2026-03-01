variable "name" {
  description = "Name for the VPC"
  type        = string
}

variable "operating_regions" {
  description = "List of AWS regions where IPAM will operate"
  type        = list(string)
}

variable "top_level_cidr" {
  description = "Top-level CIDR block for the entire organization"
  type        = string
}

variable "shared_account_ids" {
  description = "List of AWS account IDs to share IPAM pools with"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags to apply to IPAM resources"
  type        = map(string)
  default     = {}
}