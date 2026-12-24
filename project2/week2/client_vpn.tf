resource "aws_ec2_client_vpn_endpoint" "this" {
  count                  = var.enable_client_vpn && var.server_certificate_arn != null ? 1 : 0
  description            = "${var.project_name} remote user VPN"
  server_certificate_arn = var.server_certificate_arn
  client_cidr_block      = var.client_vpn_client_cidr
  authentication_options {
    type                       = "certificate-authentication"
    root_certificate_chain_arn = var.server_certificate_arn
  }
  connection_log_options {
    enabled = false
  }
  split_tunnel = true
  tags         = var.common_tags
}
resource "aws_ec2_client_vpn_network_association" "private" {
  count                  = var.enable_client_vpn && var.server_certificate_arn != null ? length(var.private_subnet_ids) : 0
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this[0].id
  subnet_id              = var.private_subnet_ids[count.index]
}

resource "aws_ec2_client_vpn_authorization_rule" "vpc_access" {
  count                  = var.enable_client_vpn && var.server_certificate_arn != null ? 1 : 0
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this[0].id
  target_network_cidr    = var.vpc_cidr
  authorize_all_groups   = true
  description            = "Authorize access to the Project 2 VPC"
}
