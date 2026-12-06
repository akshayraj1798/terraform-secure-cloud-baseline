output "vpc_id" {
  description = "Provisioned VPC ID."
  value       = module.network.vpc_id
}

output "private_subnet_ids" {
  description = "Private subnet IDs."
  value       = module.network.private_subnet_ids
}

output "instance_id" {
  description = "ID of the hardened private Linux instance."
  value       = module.compute.instance_id
}
