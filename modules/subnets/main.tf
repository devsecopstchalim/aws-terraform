resource "aws_subnet" "this" {
  for_each = var.subnets

  vpc_id                  = var.vpc_id
  availability_zone       = each.value.az
  cidr_block              = each.value.cidr
  map_public_ip_on_launch = each.value.public

  tags = {
    Name        = "${var.environment}-${each.key}"
    Environment = var.environment
    Type        = each.value.public ? "public" : "private"
  }
}

# Private route table
resource "aws_route_table" "private" {
  vpc_id = var.vpc_id

  tags = {
    Name        = "${var.environment}-private"
    Environment = var.environment
  }
}

# Public route table
resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = var.internet_gateway_id
  }

  tags = {
    Name        = "${var.environment}-public"
    Environment = var.environment
  }
}

# Associate every subnet with the correct route table
resource "aws_route_table_association" "this" {
  for_each = var.subnets

  subnet_id = aws_subnet.this[each.key].id

  route_table_id = (
    each.value.public
    ? aws_route_table.public.id
    : aws_route_table.private.id
  )
}


