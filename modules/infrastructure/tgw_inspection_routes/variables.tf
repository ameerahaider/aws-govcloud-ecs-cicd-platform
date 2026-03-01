variable "tgw_id" {
  type = string
}

variable "inspection_rt_ids" {
  description = "Route Table IDs in AZ 1 and AZ 2"
  type        = list(string)
}

/*
variable "az1_rt_ids" {
  type = list(string)
}
variable "az2_rt_ids" {
  type = list(string)
}

variable "az1_subnet_cidrs" {
  type = list(string)
}
variable "az2_subnet_cidrs" {
  type = list(string)
}*/
