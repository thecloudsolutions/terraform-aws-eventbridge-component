output "bus_arn" {
  value       = var.bus != null ? module.bus[0].arn : null
  description = "The Amazon Resource Name (ARN) of the event bus."
}

output "bus_tags_all" {
  value       = var.bus != null ? module.bus[0].tags_all : null
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "bus_name" {
  value       = var.bus != null ? module.bus[0].name : null
  description = "The name of the event bus."
}

output "bus_policy_ids" {
  value       = { for policy in keys(module.bus_policy) : policy => module.bus_policy[policy].id }
  description = "The name of the EventBridge event bus."
}

output "rule_ids" {
  value       = { for rule in keys(module.rule) : rule => module.rule[rule].id }
  description = "The rule IDs. Include the event bus name for rules outside the default event bus."
}

output "rule_names" {
  value       = { for rule in keys(module.rule) : rule => module.rule[rule].name }
  description = "The names of the rules."
}

output "bus_region" {
  value       = var.bus != null ? module.bus[0].region : null
  description = "The Region where the event bus is managed."
}

output "archive_arns" {
  value       = { for archive in keys(module.archive) : archive => module.archive[archive].arn }
  description = "The Amazon Resource Names (ARNs) of the archives."
}

output "connection_arns" {
  value       = { for connection in keys(module.connection) : connection => module.connection[connection].arn }
  description = "The Amazon Resource Names (ARNs) of the connections."
}

output "connection_secret_arns" {
  value       = { for connection in keys(module.connection) : connection => module.connection[connection].secret_arn }
  description = "The Secrets Manager secret ARNs associated with the connections."
}

output "api_destination_arns" {
  value       = { for api_destination in keys(module.api_destination) : api_destination => module.api_destination[api_destination].arn }
  description = "The Amazon Resource Names (ARNs) of the API destinations."
}

output "endpoint_arns" {
  value       = { for endpoint in keys(module.endpoint) : endpoint => module.endpoint[endpoint].arn }
  description = "The Amazon Resource Names (ARNs) of the global endpoints."
}

output "endpoint_urls" {
  value       = { for endpoint in keys(module.endpoint) : endpoint => module.endpoint[endpoint].endpoint_url }
  description = "The URLs of the global endpoints."
}

output "rule_arns" {
  value       = { for rule in keys(module.rule) : rule => module.rule[rule].arn }
  description = "The Amazon Resource Name (ARN) of the rule."
}

output "rule_tags_all" {
  value       = { for rule in keys(module.rule) : rule => module.rule[rule].tags_all }
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}
