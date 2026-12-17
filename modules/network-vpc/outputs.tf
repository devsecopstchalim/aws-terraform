output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "vpc_arn" {
  description = "VPC ARN"
  value       = module.vpc.vpc_arn
}

output "vpc_cidr" {
  description = "VPC CIDR"
  value       = module.vpc.vpc_cidr
}

output "internet_gateway_id" {
  value = module.vpc.internet_gateway_id
}

output "subnet_ids" {
  description = "Subnet IDs"
  value       = module.subnets.subnet_ids
}

output "instance_ids" {
  description = "EC2 instance IDs"
  value       = module.ec2.instance_ids
}

output "instance_public_ips" {
  value = module.ec2.instance_public_ips
}

output "instance_private_ips" {
  value = module.ec2.instance_private_ips
}

output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "alb_arn" {
  value = module.alb.alb_arn
}

output "nlb_dns_name" {
  value = module.nlb.nlb_dns_name
}

output "nlb_arn" {
  value = module.nlb.nlb_arn
}




output "public_route_table_id" {
  description = "Public route table ID"
  value       = module.subnets.public_route_table_id
}

output "private_route_table_id" {
  description = "Private route table ID"
  value       = module.subnets.private_route_table_id
}