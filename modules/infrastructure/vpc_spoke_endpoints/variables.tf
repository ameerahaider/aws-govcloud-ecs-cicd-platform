# Security Module Variables
variable "name" {
  description = "Name for the VPC"
  type        = string
}

variable "region" {
  type = string
}

variable "vpc_name" {
  description = "name of the VPC"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "vpc_cidr_block" {
  description = "ID of the VPC"
  type        = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "route_table_ids" {
  type = list(string)
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
