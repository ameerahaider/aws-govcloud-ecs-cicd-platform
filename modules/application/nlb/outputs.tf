# ------------------------------------------------------------------------------
# Output the DNS name of the Application Load Balancer
# ------------------------------------------------------------------------------
output "alb_dns" {
  value       = aws_lb.this.dns_name
  description = "DNS name of the Application Load Balancer"
}
