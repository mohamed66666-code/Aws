resource "aws_eip" "nat" {

  count  = var.enable_nat_gateway ? 1 : 0
  domain = "vpc"
  tags   = var.common_tags
}

resource "aws_nat_gateway" "this" {

  count         = var.enable_nat_gateway ? 1 : 0
  allocation_id = aws_eip.nat[0].id
  subnet_id     = aws_subnet.public[0].id
  depends_on    = [aws_internet_gateway.this]
  tags          = var.common_tags
}
