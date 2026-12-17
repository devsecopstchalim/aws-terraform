output "instance_ids" {
  description = "Map of instance names and their IDs"

  value = {
    for name, instance in aws_instance.web :
    name => instance.id
  }
}

output "instance_public_ips" {
  description = "Map of instance names and their public IPs"

  value = {
    for name, instance in aws_instance.web :
    name => instance.public_ip
  }
}

output "instance_private_ips" {
  description = "Map of instance names and their private IPs"

  value = {
    for name, instance in aws_instance.web :
    name => instance.private_ip
  }
}

output "ec2_security_group_id" {
  value = aws_security_group.ec2.id
}