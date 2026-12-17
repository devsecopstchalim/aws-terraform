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


variable "networks" {
  description = "VPC and subnet configuration for each environment"

  type = map(object({
    vpc_cidr = string
    subnets = map(object({
      az     = string
      cidr   = string
      public = bool
    }))
  }))
}

variable "admin_cidr" {
  type = string

}