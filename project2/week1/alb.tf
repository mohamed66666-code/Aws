resource "aws_lb" "this" {
  count              = var.enable_alb ? 1 : 0
  name               = substr(replace("${var.project_name}-${var.environment}-alb", "_", "-"), 0, 32)
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb[0].id]
  subnets            = aws_subnet.public[*].id
  tags               = var.common_tags
}
resource "aws_lb_target_group" "this" {
  count    = var.enable_alb ? 1 : 0
  name     = substr("${var.project_name}-tg", 0, 32)
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.this.id
  health_check {
    path    = "/"
    matcher = "200-399"
  }
  tags = var.common_tags
}
resource "aws_lb_listener" "http" {
  count             = var.enable_alb ? 1 : 0
  load_balancer_arn = aws_lb.this[0].arn
  port              = 80
  protocol          = "HTTP"
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this[0].arn
  }
}
