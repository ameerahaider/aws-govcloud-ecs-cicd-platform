variable "pre_inspection_rt_id" {
  type = string
}

variable "post_inspection_rt_id" {
  type = string
}

variable "network_attachment_id" {
  type        = string
}

variable "dev_attachment_ids" {
  type = list(string)
}

variable "prod_attachment_ids" {
  type = list(string)
}

variable "dev_cidrs" {
  type = list(string)
}

variable "prod_cidrs" {
  type = list(string)
}

variable "rt_ids" {
  type = list(string)
}

variable "tgw_id" {
  type = string
}
