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

variable "admin_cidr" {
  description = "CIDR allowed to access SSH"
  type        = string
}

variable "key_name" {
  description = "SSH key pair name for EC2"
  type        = string
}