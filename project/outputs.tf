output "load_balancer_public_ip" {
  description = "Public IP of the load balancer"
  value       = aws_instance.load_balancer.public_ip
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = var.enable_bastion ? aws_instance.bastion[0].public_ip : "Bastion is disabled"
}

output "frontend_private_ip" {
  description = "Private IP of the frontend instance"
  value       = aws_instance.frontend.private_ip
}

output "backend_private_ips" {
  description = "Private IPs of backend instances"
  value       = aws_instance.backend[*].private_ip
}
