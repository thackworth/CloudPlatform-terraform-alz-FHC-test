variable "location" {
  type        = string
  description = "description"

  validation {
    condition = contains(["eastasia",
      "southeastasia",
      "australiacentral",
      "australiacentral2",
      "australiaeast",
      "australiasoutheast",
      "brazilsouth",
      "brazilsoutheast",
      "canadacentral",
      "canadaeast",
      "chinaeast",
      "chinaeast2",
      "chinaeast3",
      "chinanorth",
      "chinanorth2",
      "northeurope",
      "westeurope",
      "francecentral",
      "francesouth",
      "germanycentral",
      "germanynorth",
      "germanynortheast",
      "germanywestcentral",
      "centralindia",
      "southindia",
      "westindia",
      "japaneast",
      "japanwest",
      "koreacentral",
      "koreasouth",
      "norwayeast",
      "norwaywest",
      "southafricanorth",
      "southafricawest",
      "swedencentral",
      "swedensouth",
      "switzerlandnorth",
      "switzerlandwest",
      "uaecentral",
      "uaenorth",
      "uksouth",
      "ukwest",
      "centralus",
      "eastus",
      "eastus2",
      "northcentralus",
      "southcentralus",
      "westus",
      "westus2",
      "westus3",
    "westcentralus"], var.location)
    error_message = "Location must be a valid region."
  }
}

variable "private_dns_zone_resource_group_name" {
  type        = string
  description = "The name of the resource group that contains the private DNS zones."
}

variable "private_dns_zone_subscription_id" {
  type        = string
  description = "The subscription ID that contains the private DNS zones."
}

variable "analytics_workspace" {
  type = object({
    name                = string
    resource_group_name = string
  })
  description = "Name and resource group of the Log Analytics workspace to use for monitoring and logging."
}

variable "analytics_storage_account" {
  type = object({
    name                = string
    resource_group_name = string
  })
  description = "Name and resource group of the analytics storage account for logging."
}

variable "default_dcr" {
  type = object({
    name                = string
    resource_group_name = string
  })
  description = "Name and resource group of the default data collection rule to use for monitoring and logging."
}

variable "vminsights_uami" {
  type = object({
    name = string
    resource_group_name = string
  })
}
variable"security_analytics_workspace" {
  type = object({
    name = string
    resource_group_name = string
  })
}