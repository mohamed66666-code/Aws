resource "aws_vpc_peering_connection" "peer" {
  count       = var.enable_vpc_peering ? 1 : 0
  vpc_id      = var.vpc_id
  peer_vpc_id = var.peer_vpc_id
  auto_accept = true
  tags        = merge(var.common_tags, { Name = "${var.project_name}-vpc-peering" })
}
resource "aws_route" "to_peer_private" {
  count                     = var.enable_vpc_peering && var.peer_vpc_cidr != null ? length(var.private_route_table_ids) : 0
  route_table_id            = var.private_route_table_ids[count.index]
  destination_cidr_block    = var.peer_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.peer[0].id
}
resource "aws_route" "to_peer_public" {
  count                     = var.enable_vpc_peering && var.peer_vpc_cidr != null ? 1 : 0
  route_table_id            = var.public_route_table_id
  destination_cidr_block    = var.peer_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.peer[0].id
}

# Return routes in the peer VPC (Project 1) make the peering connection bidirectional.
resource "aws_route" "to_project2_from_peer" {
  count                     = var.enable_vpc_peering && var.peer_vpc_cidr != null ? length(var.peer_route_table_ids) : 0
  route_table_id            = var.peer_route_table_ids[count.index]
  destination_cidr_block    = var.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.peer[0].id
}
