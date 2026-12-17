# Requester: Dev VPC in us-east-2
resource "aws_vpc_peering_connection" "dev_to_prod" {
  provider = aws.dev

  vpc_id        = module.vpc_us_east_2.vpc_id
  peer_vpc_id   = module.vpc_us_east_1.vpc_id
  peer_region   = "us-east-1"
  auto_accept   = false

  tags = {
    Name        = "dev-to-prod"
    Environment = "lab"
  }
}

# Accepter: Prod VPC in us-east-1
resource "aws_vpc_peering_connection_accepter" "dev_to_prod" {
  provider = aws.prod

  vpc_peering_connection_id = aws_vpc_peering_connection.dev_to_prod.id
  auto_accept               = true

  tags = {
    Name        = "dev-to-prod"
    Environment = "lab"
  }
}


resource "aws_route" "dev_to_prod_public" {
  provider = aws.dev

  route_table_id            = module.vpc_us_east_2.public_route_table_id
  destination_cidr_block    = var.networks["prod"].vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.dev_to_prod.id
}

resource "aws_route" "dev_to_prod_private" {
  provider = aws.dev

  route_table_id            = module.vpc_us_east_2.private_route_table_id
  destination_cidr_block    = var.networks["prod"].vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.dev_to_prod.id
}


resource "aws_route" "prod_to_dev_public" {
  provider = aws.prod

  route_table_id            = module.vpc_us_east_1.public_route_table_id
  destination_cidr_block    = var.networks["dev"].vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.dev_to_prod.id

  depends_on = [
  aws_vpc_peering_connection_accepter.dev_to_prod
]
}

