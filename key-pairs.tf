# # Development: us-east-2
# resource "aws_key_pair" "dev" {
#   provider = aws.dev

#   key_name   = "ubuntu-connect"
#   public_key = file(pathexpand("~/.ssh/ubuntu-connect.pub"))

#   tags = {
#     Name        = "ubuntu-connect"
#     Environment = "dev"
#   }
# }


# # Production: us-east-1
# resource "aws_key_pair" "prod" {
#   provider = aws.prod

#   key_name   = "ubuntu-connect"
#   public_key = file(pathexpand("~/.ssh/ubuntu-connect.pub"))

#   tags = {
#     Name        = "ubuntu-connect"
#     Environment = "prod"
#   }
# }


# # Shared: us-west-2
# resource "aws_key_pair" "shared" {
#   provider = aws.shared

#   key_name   = "ubuntu-connect"
#   public_key = file(pathexpand("~/.ssh/ubuntu-connect.pub"))

#   tags = {
#     Name        = "ubuntu-connect"
#     Environment = "shared"
#   }
# }


removed {
  from = aws_key_pair.prod
  lifecycle {
    destroy = false
  }
}


removed {
  from = aws_key_pair.shared
  lifecycle {
    destroy = false
  }
}