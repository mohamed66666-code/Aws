variable "project_name" {
  type = string
}
variable "environment" {
  type = string
}
variable "vpc_id" {
  type = string
}
variable "vpc_cidr" {
  type = string
}
variable "on_premises_cidr" {
  type = string
}
variable "private_subnet_ids" {
  type = list(string)
}
variable "public_subnet_ids" {
  type = list(string)
}
variable "private_route_table_ids" {
  type = list(string)
}
variable "public_route_table_id" {
  type = string
}
variable "enable_vpc_peering" {
  type = bool
}
variable "peer_vpc_id" {
  type = string
}
variable "peer_vpc_cidr" {
  type = string
}
variable "enable_interface_endpoints" {
  type = bool
}
variable "enable_transit_gateway" {
  type = bool
}
variable "enable_site_to_site_vpn" {
  type = bool
}
variable "customer_gateway_ip" {
  type = string
}
variable "customer_gateway_bgp_asn" {
  type = number
}
variable "enable_client_vpn" {
  type = bool
}
variable "client_vpn_client_cidr" {
  type = string
}
variable "server_certificate_arn" {
  type = string
}
variable "common_tags" {
  type = map(string)
}

variable "peer_route_table_ids" {
  description = "Route tables in the peer VPC that need a return route to this VPC"
  type        = list(string)
  default     = []
}
