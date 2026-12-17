data "aws_caller_identity" "current" {}

data "aws_availability_zones" "azs" {
  state = "available"
}

data "aws_region" "region" {}

resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "${var.environment}-vpc"
    Environment = var.environment
    Caller      = data.aws_caller_identity.current.account_id
    Zone        = data.aws_availability_zones.azs.names[0]
    Region      = data.aws_region.region.region
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name        = "${var.environment}-igw"
    Environment = var.environment
  }
}