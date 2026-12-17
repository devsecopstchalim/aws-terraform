variable "vpc_id" {
  description = "ID of the VPC where subnets will be created"
  type        = string
}

variable "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "subnets" {
  description = "Map of subnet configurations"

  type = map(object({
    az     = string
    cidr   = string
    public = bool
  }))
}

variable "peering_routes" {
  description = "Routes to remote VPCs through VPC peering"
  type = map(object({
    cidr_block        = string
    vpc_peering_id    = string
  }))
  default = {}
}