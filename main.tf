module "vpc_us_east_2" {
  source = "./modules/network-vpc"

  providers = {
    aws = aws.dev
  }

  environment = "dev"
  vpc_cidr    = var.networks["dev"].vpc_cidr
  subnets     = var.networks["dev"].subnets
  admin_cidr  = var.admin_cidr
  key_name    = "ubuntu-connect"
}

module "vpc_us_east_1" {
  source = "./modules/network-vpc"

  providers = {
    aws = aws.prod
  }

  environment = "prod"
  vpc_cidr    = var.networks["prod"].vpc_cidr
  subnets     = var.networks["prod"].subnets
  admin_cidr  = var.admin_cidr
  key_name    = "ubuntu-connect"
  # key_name    = aws_key_pair.prod.key_name
}

module "vpc_us_west_1" {
  source = "./modules/network-vpc"

  providers = {
    aws = aws.shared
  }

  environment = "shared"
  vpc_cidr    = var.networks["shared"].vpc_cidr
  subnets     = var.networks["shared"].subnets
  admin_cidr  = var.admin_cidr
  key_name    = "ubuntu-connect"
  # key_name    = aws_key_pair.shared.key_name
}