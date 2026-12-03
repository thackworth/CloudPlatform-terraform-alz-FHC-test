location = "centralus"

#security_analytics_workspace = {
#  name = "securityanalytics-cus-log"
#  resource_group_name = "securityanalytics-cus-rg"
#}

analytics_workspace = {
  name                = "platformanalytics-cus-log"
  resource_group_name = "platformanalytics-cus-rg"
}
analytics_storage_account = {
  name                = "fhcanalyticscus"
  resource_group_name = "platformanalytics-cus-rg"
}
default_dcr = {
  name                = "vminsights-cus-dcr"
  resource_group_name = "platformanalytics-cus-rg"
}

vminsights_uami = {
  name                = "vminsights-cus-uami"
  resource_group_name = "platformanalytics-cus-rg"
}

private_dns_zone_resource_group_name = "privatednszones-cus-rg"
private_dns_zone_subscription_id = ""  //Identity subscription