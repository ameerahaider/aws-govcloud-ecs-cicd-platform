# ------------------------------------------------------------------------------
# Output the DNS name of the Application Load Balancer
# ------------------------------------------------------------------------------
output "acm_arn" {
  value       = aws_acm_certificate.this.arn
  description = "DNS name of the Application Load Balancer"
}
