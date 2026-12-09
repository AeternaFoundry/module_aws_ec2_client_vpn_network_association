variable "ec2_client_vpn_network_associations" {
  description = <<EOT
Map of ec2_client_vpn_network_associations, attributes below
Required:
    - client_vpn_endpoint_id
    - subnet_id
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    client_vpn_endpoint_id = string
    subnet_id              = string
    region                 = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

