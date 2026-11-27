output "arn" {
  value       = aws_cloudwatch_event_bus.this.arn
  description = "The Amazon Resource Name (ARN) of the event bus."
}

output "tags_all" {
  value       = aws_cloudwatch_event_bus.this.tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "name" {
  value       = aws_cloudwatch_event_bus.this.name
  description = "The name of the event bus."
}

output "region" {
  value       = aws_cloudwatch_event_bus.this.region
  description = "The Region where the event bus is managed."
}
