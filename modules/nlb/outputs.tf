output "nlb_dns_name" {
  description = "DNS name of the Network Load Balancer"
  value       = aws_lb.nlb.dns_name
}

output "nlb_arn" {
  description = "ARN of the Network Load Balancer"
  value       = aws_lb.nlb.arn
}

output "target_group_arn" {
  description = "NLB target group ARN"
  value       = aws_lb_target_group.nlb.arn
}

output "nlb_security_group_id" {
  description = "NLB security group ID"
  value       = aws_security_group.nlb.id
}