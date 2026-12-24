resource "aws_ec2_transit_gateway" "this" {
  count                           = var.enable_transit_gateway ? 1 : 0
  description                     = "${var.project_name} hub-and-spoke transit gateway"
  default_route_table_association = "enable"
  default_route_table_propagation = "enable"
  dns_support                     = "enable"
  vpn_ecmp_support                = "enable"
  tags                            = merge(var.common_tags, { Name = "${var.project_name}-tgw" })
}
resource "aws_ec2_transit_gateway_vpc_attachment" "this" {
  count              = var.enable_transit_gateway ? 1 : 0
  subnet_ids         = var.private_subnet_ids
  transit_gateway_id = aws_ec2_transit_gateway.this[0].id
  vpc_id             = var.vpc_id
  tags               = var.common_tags
}
