variable "vpc_id" {
  description = "VPC ID where the NLB will be created"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "instance_ids" {
  description = "Map of EC2 instance names and IDs"
  type        = map(string)
}

variable "subnet_ids" {
  description = "Map of subnet names and IDs"
  type        = map(string)
}

variable "subnets" {
  description = "Subnet configuration"
  type = map(object({
    az     = string
    cidr   = string
    public = bool
  }))
}