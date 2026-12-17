# 1. Create the VPC
module "vpc" {
  source = "../vpc"

  vpc_cidr    = var.vpc_cidr
  environment = var.environment
}

# 2. Create the subnets
module "subnets" {
  source = "../subnets"

  vpc_id              = module.vpc.vpc_id
  internet_gateway_id = module.vpc.internet_gateway_id

  environment = var.environment
  subnets     = var.subnets
}

# 3. Create EC2 instances
module "ec2" {
  source = "../ec2"

  vpc_id      = module.vpc.vpc_id
  environment = var.environment

  subnets    = var.subnets
  subnet_ids = module.subnets.subnet_ids

  admin_cidr = var.admin_cidr
  key_name   = var.key_name
}

module "alb" {
  source = "../alb"

  instance_ids = module.ec2.instance_ids

  vpc_id      = module.vpc.vpc_id
  subnet_ids  = module.subnets.subnet_ids
  subnets     = var.subnets
  environment = var.environment
}

module "nlb" {
  source = "../nlb"

  vpc_id       = module.vpc.vpc_id
  environment  = var.environment
  instance_ids = module.ec2.instance_ids
  subnet_ids   = module.subnets.subnet_ids
  subnets      = var.subnets
}