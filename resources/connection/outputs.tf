output "arn" {
  value       = aws_cloudwatch_event_connection.this.arn
  description = "The Amazon Resource Name (ARN) of the connection."
}

output "secret_arn" {
  value       = aws_cloudwatch_event_connection.this.secret_arn
  description = "The Amazon Resource Name (ARN) of the secret created from the authorization parameters specified for the connection."
}

output "region" {
  value       = aws_cloudwatch_event_connection.this.region
  description = "The Region where the connection is managed."
}
