# Security Module Variables

variable "name" {
  type = string
}

variable "region" {
  type = string
}

variable "vpc_name" {
  description = "name of the VPC"
  type        = string
}

variable "vpc_cidr_block" {
  description = "ID of the VPC"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "private_subnets_ids" {
  type = list(string)
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
