output "eventbridge_bus_arns" {
  value       = { for bus in keys(module.eventbridge) : bus => module.eventbridge[bus].bus_arn }
  description = "The Amazon Resource Name (ARN) of the event bus."
}

output "eventbridge_bus_tags_all" {
  value       = { for bus in keys(module.eventbridge) : bus => module.eventbridge[bus].bus_tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "eventbridge_bus_names" {
  value       = { for bus in keys(module.eventbridge) : bus => module.eventbridge[bus].bus_name }
  description = "The name of the event bus."
}

output "eventbridge_bus_policy_ids" {
  value       = { for policy in keys(module.eventbridge) : policy => module.eventbridge[policy].bus_policy_ids }
  description = "The name of the EventBridge event bus."
}

output "eventbridge_rule_ids" {
  value       = { for rule in keys(module.eventbridge) : rule => module.eventbridge[rule].rule_ids }
  description = "The rule IDs. Include the event bus name for rules outside the default event bus."
}

output "eventbridge_rule_names" {
  value       = { for rule in keys(module.eventbridge) : rule => module.eventbridge[rule].rule_names }
  description = "The names of the rules."
}

output "eventbridge_bus_regions" {
  value       = { for bus in keys(module.eventbridge) : bus => module.eventbridge[bus].bus_region }
  description = "The Regions where the event buses are managed."
}

output "eventbridge_archive_arns" {
  value       = { for archive in keys(module.eventbridge) : archive => module.eventbridge[archive].archive_arns }
  description = "The Amazon Resource Names (ARNs) of the archives."
}

output "eventbridge_connection_arns" {
  value       = { for connection in keys(module.eventbridge) : connection => module.eventbridge[connection].connection_arns }
  description = "The Amazon Resource Names (ARNs) of the connections."
}

output "eventbridge_connection_secret_arns" {
  value       = { for connection in keys(module.eventbridge) : connection => module.eventbridge[connection].connection_secret_arns }
  description = "The Secrets Manager secret ARNs associated with the connections."
}

output "eventbridge_api_destination_arns" {
  value       = { for api_destination in keys(module.eventbridge) : api_destination => module.eventbridge[api_destination].api_destination_arns }
  description = "The Amazon Resource Names (ARNs) of the API destinations."
}

output "eventbridge_endpoint_arns" {
  value       = { for endpoint in keys(module.eventbridge) : endpoint => module.eventbridge[endpoint].endpoint_arns }
  description = "The Amazon Resource Names (ARNs) of the global endpoints."
}

output "eventbridge_endpoint_urls" {
  value       = { for endpoint in keys(module.eventbridge) : endpoint => module.eventbridge[endpoint].endpoint_urls }
  description = "The URLs of the global endpoints."
}

output "eventbridge_rule_arns" {
  value       = { for rule in keys(module.eventbridge) : rule => module.eventbridge[rule].rule_arns }
  description = "The Amazon Resource Name (ARN) of the rule."
}

output "eventbridge_rule_tags_all" {
  value       = { for rule in keys(module.eventbridge) : rule => module.eventbridge[rule].rule_tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}
