data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-resolute-26.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# EC2 security group
resource "aws_security_group" "ec2" {
  name        = "${var.environment}-ec2-sg"
  description = "Security group for EC2 instances"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from administrator"

    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description = "HTTP access for lab testing"

    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
  description = "Allow ICMP ping traffic"

  from_port   = 8
  to_port     = 0
  protocol    = "icmp"
  cidr_blocks = ["0.0.0.0/0"]
}

  egress {
    description = "Allow outbound traffic"

    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.environment}-ec2-sg"
    Environment = var.environment
  }
}

# EC2 instances
resource "aws_instance" "web" {
  for_each = var.subnets

  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"

  subnet_id = var.subnet_ids[each.key]
  key_name  = var.key_name

  vpc_security_group_ids = [
    aws_security_group.ec2.id
  ]

  associate_public_ip_address = each.value.public

  user_data = <<-EOF
    #!/bin/bash

    apt-get update -y
    apt-get install -y apache2

    systemctl enable apache2
    systemctl start apache2

    cat > /var/www/html/index.html <<HTML
    <html>
      <body>
        <h1>${var.environment} - ${each.key}</h1>
        <p>Instance: $(hostname)</p>
        <p>Environment: ${var.environment}</p>
      </body>
    </html>
    HTML
  EOF

  user_data_replace_on_change = true

  tags = {
    Name        = "${var.environment}-web-${each.key}"
    Environment = var.environment
  }

  #   lifecycle {
  #     create_before_destroy = true
  #   }
}