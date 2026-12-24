output "vpc_peering_connection_id" {
  value = try(aws_vpc_peering_connection.peer[0].id, null)
}
output "transit_gateway_id" {
  value = try(aws_ec2_transit_gateway.this[0].id, null)
}
output "site_to_site_vpn_id" {
  value = try(aws_vpn_connection.this[0].id, null)
}
output "client_vpn_endpoint_id" {
  value = try(aws_ec2_client_vpn_endpoint.this[0].id, null)
}
