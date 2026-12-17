# 1. NLB Security Group
resource "aws_security_group" "nlb" {
  name        = "${var.environment}-nlb-sg"
  description = "Security group for Network Load Balancer"
  vpc_id      = var.vpc_id

  ingress {
    description = "Allow TCP HTTP traffic from the internet"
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
    Name        = "${var.environment}-nlb-sg"
    Environment = var.environment
  }
}


# 2. NLB Target Group
resource "aws_lb_target_group" "nlb" {
  name        = "${var.environment}-nlb-tg"
  port        = 80
  protocol    = "TCP"
  target_type = "instance"
  vpc_id      = var.vpc_id

  health_check {
    enabled             = true
    protocol            = "TCP"
    port                = "traffic-port"
    healthy_threshold   = 2
    unhealthy_threshold = 2
    interval            = 30
  }

  tags = {
    Name        = "${var.environment}-nlb-tg"
    Environment = var.environment
  }
}


# 3. Register EC2 instances with the Target Group
resource "aws_lb_target_group_attachment" "nlb" {
  for_each = var.instance_ids

  target_group_arn = aws_lb_target_group.nlb.arn
  target_id        = each.value
  port             = 80
}


# 4. Create ONE Network Load Balancer
resource "aws_lb" "nlb" {
  name               = "${var.environment}-nlb"
  internal           = false
  load_balancer_type = "network"

  security_groups = [
    aws_security_group.nlb.id
  ]

  # Use public subnets for an internet-facing NLB
  subnets = [
    for name, subnet_id in var.subnet_ids :
    subnet_id
    if var.subnets[name].public
  ]

  tags = {
    Name        = "${var.environment}-nlb"
    Environment = var.environment
  }
}


# 5. Create a TCP Listener
resource "aws_lb_listener" "nlb" {
  load_balancer_arn = aws_lb.nlb.arn
  port              = 80
  protocol          = "TCP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nlb.arn
  }
}