output "development_network" {
  value = {
    vpc_id               = module.vpc_us_east_2.vpc_id
    vpc_arn              = module.vpc_us_east_2.vpc_arn
    cidr                 = module.vpc_us_east_2.vpc_cidr
    internet_gateway_id  = module.vpc_us_east_2.internet_gateway_id
    subnet_ids           = module.vpc_us_east_2.subnet_ids
    instance_ids         = module.vpc_us_east_2.instance_ids
    instance_public_ips  = module.vpc_us_east_2.instance_public_ips
    instance_private_ips = module.vpc_us_east_2.instance_private_ips
  }
}

output "production_network" {
  value = {
    vpc_id               = module.vpc_us_east_1.vpc_id
    vpc_arn              = module.vpc_us_east_1.vpc_arn
    cidr                 = module.vpc_us_east_1.vpc_cidr
    internet_gateway_id  = module.vpc_us_east_1.internet_gateway_id
    subnet_ids           = module.vpc_us_east_1.subnet_ids
    instance_ids         = module.vpc_us_east_1.instance_ids
    instance_public_ips  = module.vpc_us_east_1.instance_public_ips
    instance_private_ips = module.vpc_us_east_1.instance_private_ips
  }
}

output "shared_network" {
  value = {
    vpc_id               = module.vpc_us_west_1.vpc_id
    vpc_arn              = module.vpc_us_west_1.vpc_arn
    cidr                 = module.vpc_us_west_1.vpc_cidr
    internet_gateway_id  = module.vpc_us_west_1.internet_gateway_id
    subnet_ids           = module.vpc_us_west_1.subnet_ids
    instance_ids         = module.vpc_us_west_1.instance_ids
    instance_public_ips  = module.vpc_us_west_1.instance_public_ips
    instance_private_ips = module.vpc_us_west_1.instance_private_ips
  }
}

output "development_alb_dns" {
  value = module.vpc_us_east_2.alb_dns_name
}

output "production_alb_dns" {
  value = module.vpc_us_east_1.alb_dns_name
}

output "shared_alb_dns" {
  value = module.vpc_us_west_1.alb_dns_name
}

output "development_nlb_dns" {
  value = module.vpc_us_east_2.nlb_dns_name
}

output "production_nlb_dns" {
  value = module.vpc_us_east_1.nlb_dns_name
}

output "shared_nlb_dns" {
  value = module.vpc_us_west_1.nlb_dns_name
}