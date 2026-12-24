resource "aws_security_group" "application" {
  name        = "${var.project_name}-application-sg"
  description = "Application tier security group; no unrestricted ingress by default"
  vpc_id      = aws_vpc.this.id
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  dynamic "ingress" {
    for_each = length(var.peer_vpc_cidrs) > 0 ? [1] : []
    content {
      description = "HTTPS from peered VPC"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = var.peer_vpc_cidrs
    }
  }

  dynamic "ingress" {
    for_each = length(var.peer_vpc_cidrs) > 0 ? [1] : []
    content {
      description = "Ping from peered VPC (connectivity test)"
      from_port   = -1
      to_port     = -1
      protocol    = "icmp"
      cidr_blocks = var.peer_vpc_cidrs
    }
  }

  tags = var.common_tags
}
resource "aws_security_group" "alb" {
  count       = var.enable_alb ? 1 : 0
  name        = "${var.project_name}-alb-sg"
  description = "HTTP/HTTPS ingress for the optional ALB lab"
  vpc_id      = aws_vpc.this.id
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = var.common_tags
}
resource "aws_security_group" "database" {
  count       = var.enable_rds ? 1 : 0
  name        = "${var.project_name}-database-sg"
  description = "Database access only from application security group"
  vpc_id      = aws_vpc.this.id
  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.application.id]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = var.common_tags
}
