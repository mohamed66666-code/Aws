resource "aws_customer_gateway" "this" {
  count      = var.enable_site_to_site_vpn && var.customer_gateway_ip != null ? 1 : 0
  bgp_asn    = var.customer_gateway_bgp_asn
  ip_address = var.customer_gateway_ip
  type       = "ipsec.1"
  tags       = merge(var.common_tags, { Name = "${var.project_name}-customer-gateway" })
}
resource "aws_vpn_gateway" "this" {
  count  = var.enable_site_to_site_vpn && var.customer_gateway_ip != null ? 1 : 0
  vpc_id = var.vpc_id
  tags   = var.common_tags
}
resource "aws_vpn_connection" "this" {
  count               = var.enable_site_to_site_vpn && var.customer_gateway_ip != null ? 1 : 0
  customer_gateway_id = aws_customer_gateway.this[0].id
  vpn_gateway_id      = aws_vpn_gateway.this[0].id
  type                = "ipsec.1"
  static_routes_only  = true
  tags                = var.common_tags
}

resource "aws_vpn_connection_route" "on_premises" {
  count                  = var.enable_site_to_site_vpn && var.customer_gateway_ip != null && var.on_premises_cidr != null ? 1 : 0
  destination_cidr_block = var.on_premises_cidr
  vpn_connection_id      = aws_vpn_connection.this[0].id
}
resource "aws_route" "private_to_on_premises" {
  count                  = var.enable_site_to_site_vpn && var.customer_gateway_ip != null && var.on_premises_cidr != null ? length(var.private_route_table_ids) : 0
  route_table_id         = var.private_route_table_ids[count.index]
  destination_cidr_block = var.on_premises_cidr
  gateway_id             = aws_vpn_gateway.this[0].id
}
