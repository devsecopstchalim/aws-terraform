# 1. ALB Security Group
resource "aws_security_group" "alb" {
  name        = "${var.environment}-alb-sg"
  description = "Security group for Application Load Balancer"
  vpc_id      = var.vpc_id

  ingress {
    description = "Allow HTTP from the internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound traffic to targets"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.environment}-alb-sg"
    Environment = var.environment
  }
}


# 2. Target Group
resource "aws_lb_target_group" "web" {
  name     = "${var.environment}-web-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    enabled             = true
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    healthy_threshold   = 2
    unhealthy_threshold = 2
    interval            = 30
  }

  tags = {
    Name        = "${var.environment}-web-tg"
    Environment = var.environment
  }
}


# 3. Register EC2 instances with the Target Group
resource "aws_lb_target_group_attachment" "web" {
  for_each = var.instance_ids

  target_group_arn = aws_lb_target_group.web.arn
  target_id        = each.value
  port             = 80
}


# 4. Create ONE Application Load Balancer
resource "aws_lb" "web" {
  name               = "${var.environment}-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb.id
  ]

  # Select only public subnets.
  # The ALB needs subnet IDs, not EC2 instance IDs.
  subnets = [
    for name, subnet_id in var.subnet_ids :
    subnet_id
    if var.subnets[name].public
  ]

  tags = {
    Name        = "${var.environment}-alb"
    Environment = var.environment
  }
}


# 5. Create an HTTP listener
resource "aws_lb_listener" "web" {
  load_balancer_arn = aws_lb.web.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web.arn
  }
}