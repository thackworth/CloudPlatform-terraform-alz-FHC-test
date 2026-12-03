data "azurerm_resource_group" "dns" {
  name = "privatednszones-cus-rg"
}

data "azurerm_virtual_network" "identity" {
  name = "identity-cus-vnet"
  resource_group_name = "identitynetworks-cus-rg"
}

module "dnszones" {
  source = "Azure/avm-ptn-network-private-link-private-dns-zones/azurerm"
  version = "0.23.1"

  location = var.location
  parent_id = data.azurerm_resource_group.dns.id

  virtual_network_link_default_virtual_networks = {
    "identity" = {
      virtual_network_resource_id = data.azurerm_virtual_network.identity.id
      resolution_policy = "NxDomainRedirect"
    }
  }
}
