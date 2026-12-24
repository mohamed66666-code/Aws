resource "aws_ec2_traffic_mirror_filter" "this" {
  description = "Traffic mirror filter for network monitoring"
}

resource "aws_ec2_traffic_mirror_filter_rule" "ingress" {
  traffic_mirror_filter_id = aws_ec2_traffic_mirror_filter.this.id
  traffic_direction        = "ingress"
  rule_number              = 100
  rule_action              = "accept"
  protocol                 = 0
  source_cidr_block        = "0.0.0.0/0"
  destination_cidr_block   = "0.0.0.0/0"
}
resource "aws_ec2_traffic_mirror_session" "this" {
  count                    = var.enable_traffic_mirroring && var.traffic_mirror_source_eni_id != null && var.traffic_mirror_target_id != null ? 1 : 0
  description              = "${var.project_name} traffic mirror session"
  network_interface_id     = var.traffic_mirror_source_eni_id
  traffic_mirror_target_id = var.traffic_mirror_target_id
  traffic_mirror_filter_id = aws_ec2_traffic_mirror_filter.this.id
  session_number           = 1
  tags                     = var.common_tags
}
