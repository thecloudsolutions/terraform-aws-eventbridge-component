output "id" {
  value       = aws_cloudwatch_event_permission.this.id
  description = "The statement ID of the EventBridge permission."
}