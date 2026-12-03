data "azurerm_log_analytics_workspace" "default" {
  name                = var.analytics_workspace.name
  resource_group_name = var.analytics_workspace.resource_group_name
}

data "azurerm_monitor_data_collection_rule" "default" {
  name                = var.default_dcr.name
  resource_group_name = var.default_dcr.resource_group_name
}

data "azurerm_user_assigned_identity" "vminsights" {
  name                = var.vminsights_uami.name
  resource_group_name = var.vminsights_uami.resource_group_name
}


data "azapi_client_config" "current" {}

module "alz_architecture" {
  source             = "Azure/avm-ptn-alz/azurerm"
  version            = "0.15.0"

  architecture_name  = "custom_alz"
  location           = var.location
  parent_resource_id = data.azapi_client_config.current.tenant_id
  enable_telemetry   = true
  partner_id         = null

  management_group_hierarchy_settings = {
    default_management_group_name            = "fhc-newsubs"
    require_authorization_for_group_creation = true
    update_existing                          = false
  }

  subscription_placement = {
    management = {
      subscription_id       = ""
      management_group_name = "fhc-management"
    }
    identity = {
      subscription_id       = ""
      management_group_name = "fhc-identity"
    }
    connectivity = {
      subscription_id       = ""
      management_group_name = "fhc-connectivity"
    }
    production = {
      subscription_id       = ""
      management_group_name = "fhc-private"
    }
    development = {
      subscription_id       = ""
      management_group_name = "fhc-private"
    }
  }

  policy_assignments_to_modify = {
    fhc-root = {
      policy_assignments = {    
        Deploy-MDFC-Config = {
          parameters = {
            emailSecurityContact = jsonencode({ value = "" })
            enableAscForAI       = jsonencode({ value = "Disabled" })
            enableAscForServers  = jsonencode({ value = "DeployIfNotExists" })          
            enableTvmCheck       = jsonencode({ value = "Disabled" })
            attackPathSeverity   = jsonencode({ value = "Critical" })
            minimalSeverity      = jsonencode({ value = "High" })
          }
        }
/*      
       Deploy-SecActivity-Log = {
          parameters = {
            logAnalytics = jsonencode({ value = data.azurerm_log_analytics_workspace.secdefault.id })
            diagnosticSettingName = jsonencode({ value = "subscriptionToSecLa"})
           # effect = jsonencode({value = "DeployIfNotExists"})
          }
        }
   */    
      }
    }
    fhc-private = {
      policy_assignments = {
        Audit-PeDnsZones = {
          parameters = {
            effect = jsonencode({value = "Deny"})
          }
        }       
      }
    }
  }

  policy_default_values = {
    ama_vm_insights_data_collection_rule_id = jsonencode({ value = data.azurerm_monitor_data_collection_rule.default.id })
    ama_user_assigned_managed_identity_id   = jsonencode({ value = data.azurerm_user_assigned_identity.vminsights.id})
    log_analytics_workspace_id              = jsonencode({ value = data.azurerm_log_analytics_workspace.default.id })
    ama_user_assigned_managed_identity_name = jsonencode({ value = data.azurerm_user_assigned_identity.vminsights.name})
    private_dns_zone_subscription_id        = jsonencode({ value = var.private_dns_zone_subscription_id })
    private_dns_zone_resource_group_name    = jsonencode({ value = var.private_dns_zone_resource_group_name })
    private_dns_zone_region                 = jsonencode({ value=var.location })
  }
  
  override_policy_definition_parameter_assign_permissions_set = local.combined_policy_definition_parameter_assign_permissions_set
  
}