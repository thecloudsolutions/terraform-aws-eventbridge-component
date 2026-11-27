output "id" {
  value       = aws_cloudwatch_event_rule.this.id
  description = "The rule ID. Includes the event bus name for rules outside the default event bus."
}

output "name" {
  value       = aws_cloudwatch_event_rule.this.name
  description = "The name of the rule."
}

output "event_bus_name" {
  value       = aws_cloudwatch_event_rule.this.event_bus_name
  description = "The name or ARN of the event bus associated with the rule."
}

output "region" {
  value       = aws_cloudwatch_event_rule.this.region
  description = "The Region where the rule is managed."
}

output "arn" {
  value       = aws_cloudwatch_event_rule.this.arn
  description = "The Amazon Resource Name (ARN) of the rule."
}

output "tags_all" {
  value       = aws_cloudwatch_event_rule.this.tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}
