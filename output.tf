output "instance_ids" {
  description = "IDs of the EC2 instances"
  value       = module.ec2_instance[*].instance_id
}

output "public_ips" {
  description = "Public IP addresses of the EC2 instances"
  value       = module.ec2_instance[*].public_ip
}
