data "azurerm_resource_group" "dns" {
  name = "privatednszones-wus-rg"
}

data "azurerm_virtual_network" "transit" {
  name = "transit-wus-vnet"
  resource_group_name = "connectivitynetworks-wus-rg"
}

module "dnszones" {
  source = "Azure/avm-ptn-network-private-link-private-dns-zones/azurerm"
  version = "0.23.0"

  location = var.location
  parent_id = data.azurerm_resource_group.dns.id

  virtual_network_link_default_virtual_networks = {
    "transit" = {
      virtual_network_resource_id = data.azurerm_virtual_network.transit.id
      resolution_policy = "NxDomainRedirect"
    }
  }
}
