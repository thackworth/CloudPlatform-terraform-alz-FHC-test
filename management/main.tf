module "management_naming" {
  source  = "Azure/naming/azurerm"
  version = "0.4.2"

  prefix = [var.monitoring_workload_name,
            local.geocode_mapping[var.location]]
}

module "management_storage_naming" {
  source  = "Azure/naming/azurerm"
  version = "0.4.2"

  prefix = [var.monitoring_storage_name,
            local.geocode_mapping[var.location]]
}

resource "azurerm_resource_group" "management" {
  location = var.location
  name     = module.management_naming.resource_group.name
}

module "management" {
  source  = "Azure/avm-ptn-alz-management/azurerm"
  version = "0.9.0"

  resource_group_name                                  = azurerm_resource_group.management.name
  resource_group_creation_enabled                      = false
  location                                             = azurerm_resource_group.management.location
  log_analytics_workspace_name                         = module.management_naming.log_analytics_workspace.name
  log_analytics_workspace_local_authentication_enabled = false
  automation_account_name                              = "wontcreate"
  data_collection_rules = {
    vm_insights = {
      name = "vminsights-cus-dcr"
    }
    change_tracking = {
      name    = "wontcreate"
      enabled = false
    }
    defender_sql = {
      name    = "wontcreate"
      enabled = false
    }
  }

  log_analytics_solution_plans = [
    {
    "product": "OMSGallery/VMInsights",
    "publisher": "Microsoft"
   }
  ]
  user_assigned_managed_identities = {
    ama = {
      name    = "vminsights-cus-uami"
    }
  }
}

resource "azurerm_storage_account" "analytics_storage" {
  depends_on = [module.management]

  name                             = module.management_storage_naming.storage_account.name
  resource_group_name              = azurerm_resource_group.management.name
  location                         = var.location
  account_tier                     = "Standard"
  account_replication_type         = "LRS"
  min_tls_version                  = "TLS1_2"
  https_traffic_only_enabled       = true
  allow_nested_items_to_be_public  = false
  cross_tenant_replication_enabled = false
}