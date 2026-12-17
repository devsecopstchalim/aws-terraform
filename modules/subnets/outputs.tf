output "subnet_ids" {
  description = "Map of subnet names and their IDs"

  value = {
    for name, subnet in aws_subnet.this :
    name => subnet.id
  }
}

output "public_route_table_id" {
  value = aws_route_table.public.id
}

output "private_route_table_id" {
  value = aws_route_table.private.id
}