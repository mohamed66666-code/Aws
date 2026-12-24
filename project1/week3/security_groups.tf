resource "aws_security_group" "baseline" {

  name        = "${var.project_name}-${var.environment}-baseline"
  description = "No ingress by default; add narrowly scoped rules at workload layer."
  vpc_id      = aws_vpc.this.id
  egress {

    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.vpc_cidr]
    description = "Internal VPC only"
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

  dynamic "egress" {
    for_each = length(var.peer_vpc_cidrs) > 0 ? [1] : []
    content {
      description = "To peered VPC"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = var.peer_vpc_cidrs
    }
  }

  tags = var.common_tags
}

resource "aws_security_group" "endpoint" {

  count       = var.enable_ssm_endpoints ? 1 : 0
  name        = "${var.project_name}-ssm-endpoints"
  description = "HTTPS from VPC for SSM interface endpoints"
  vpc_id      = aws_vpc.this.id
  ingress {

    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }
  egress {

    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.vpc_cidr]
  }

  tags = var.common_tags
}
