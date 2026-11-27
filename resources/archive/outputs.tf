output "arn" {
  value       = aws_cloudwatch_event_archive.this.arn
  description = "The Amazon Resource Name (ARN) of the event archive."
}