output "private_dns_zone_ids" {
  description = "A map of private DNS zones to their IDs."
  value       = module.dnszones.private_dns_zone_resource_ids
}
