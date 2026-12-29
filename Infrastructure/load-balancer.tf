variable "enable_grocerymate_alb" {
  description = "Deploy the metered GroceryMate load balancer and its HTTP routing."
  type        = bool
  default     = false
}

resource "aws_lb" "grocerymate" {
  count = var.enable_grocerymate_alb ? 1 : 0

  name               = "week3-grocerymate-alb"
  internal           = false
  load_balancer_type = "application"
  ip_address_type    = "ipv4"
  security_groups    = [aws_security_group.grocerymate["alb"].id]
  subnets = [
    aws_subnet.grocerymate["public1"].id,
    aws_subnet.grocerymate["public2"].id,
  ]
}

resource "aws_lb_target_group" "grocerymate" {
  count = var.enable_grocerymate_alb ? 1 : 0

  name        = "week3-grocerymate-app-tg"
  port        = 5000
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = aws_vpc.grocerymate.id
}

resource "aws_lb_listener" "grocerymate_http" {
  count = var.enable_grocerymate_alb ? 1 : 0

  load_balancer_arn = aws_lb.grocerymate[0].arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.grocerymate[0].arn
  }
}

resource "aws_lb_target_group_attachment" "grocerymate_web" {
  count = var.enable_grocerymate_alb ? 1 : 0

  target_group_arn = aws_lb_target_group.grocerymate[0].arn
  target_id        = aws_instance.grocerymate_web.id
  port             = 5000
}
