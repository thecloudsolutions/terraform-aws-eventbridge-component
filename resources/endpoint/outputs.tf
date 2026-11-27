output "arn" {
  value       = aws_cloudwatch_event_endpoint.this.arn
  description = "The ARN of the endpoint that was created."
}

output "endpoint_url" {
  value       = aws_cloudwatch_event_endpoint.this.endpoint_url
  description = "The URL of the endpoint that was created."
}