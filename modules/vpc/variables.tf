variable "vpc_cidr" {
  description = "cidr for vpc size"
  type        = string

  default = "172.16.0.0/16"

}

variable "environment" {
  description = "vpc envrionmenet"
  type        = string
  default     = "Learning-lab"

}