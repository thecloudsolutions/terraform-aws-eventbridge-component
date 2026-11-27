output "arn" {
  value       = aws_cloudwatch_event_api_destination.this.arn
  description = "The Amazon Resource Name (ARN) of the event API Destination."
}