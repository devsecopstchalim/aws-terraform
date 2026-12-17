variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "subnets" {
  description = "Subnet configuration"

  type = map(object({
    az     = string
    cidr   = string
    public = bool
  }))
}

variable "admin_cidr" {
  description = "Administrator public IP in CIDR notation"
  type        = string
}

variable "key_name" {
  description = "EC2 SSH key pair name"
  type        = string
}