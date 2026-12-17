variable "vpc_id" {
  description = "VPC ID where EC2 instances will be created"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "subnets" {
  description = "Subnet configuration map"

  type = map(object({
    az     = string
    cidr   = string
    public = bool
  }))
}

variable "subnet_ids" {
  description = "Map of subnet names and subnet IDs"
  type        = map(string)
}



variable "instance_ids" {
  type = map(string)

}