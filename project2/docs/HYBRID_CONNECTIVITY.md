# Hybrid connectivity notes

VPC Peering, interface endpoints/PrivateLink consumer access, Transit Gateway, Site-to-Site VPN, and Client VPN are represented by separate Terraform files and disabled by default. Peering requires an external peer VPC and acceptance/routing on the peer side. Site-to-Site VPN requires a reachable customer gateway public IP and real on-premises device. Client VPN requires a valid server certificate ARN and authentication/routing configuration. Direct Connect is documented as a concept only: it requires a physical/provider circuit and is not a free-tier lab resource.

For a hub-and-spoke design, use Transit Gateway as the hub and attach separate VPCs; do not assume creating the gateway alone establishes end-to-end connectivity.

The Site-to-Site VPN module can add a static route when `on_premises_cidr` is supplied. The Client VPN module associates the endpoint with private subnets and adds a VPC authorization rule; certificate distribution, client routing, and client-side testing remain operational steps.
