variable location {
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

variable monitoring_workload_name {
  description = "Name of the monitoring workload."
  type        = string
  default     = "platformanalytics"
}

variable monitoring_storage_name {
  description = "Name of the monitoring workload."
  type        = string
  default     = "fhcanalytics"
}
