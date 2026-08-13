########################################
# MongoDB EC2
########################################

output "mongodb_instance_id" {
  description = "ID of the MongoDB EC2 instance."
  value       = module.mongodb_ec2.instance_id
}

output "mongodb_instance_arn" {
  description = "ARN of the MongoDB EC2 instance."
  value       = module.mongodb_ec2.instance_arn
}

output "mongodb_private_ip" {
  description = "Private IP address of the MongoDB EC2 instance."
  value       = module.mongodb_ec2.private_ip
}

output "mongodb_private_dns" {
  description = "Private DNS name of the MongoDB EC2 instance."
  value       = module.mongodb_ec2.private_dns
}

output "mongodb_public_ip" {
  description = "Public IP address of the MongoDB EC2 instance when enabled."
  value       = module.mongodb_ec2.public_ip
}

output "mongodb_availability_zone" {
  description = "Availability Zone of the MongoDB EC2 instance."
  value       = module.mongodb_ec2.availability_zone
}

########################################
# MongoDB
########################################

output "mongodb_endpoint" {
  description = "Private MongoDB endpoint."
  value       = module.mongodb_ec2.mongodb_endpoint
}

output "mongodb_port" {
  description = "MongoDB listening port."
  value       = module.mongodb_ec2.mongodb_port
}

########################################
# Security Group
########################################

output "mongodb_security_group_id" {
  description = "ID of the MongoDB security group."
  value       = module.mongodb_ec2.security_group_id
}

########################################
# IAM
########################################

output "mongodb_iam_role_name" {
  description = "Name of the MongoDB EC2 IAM role."
  value       = module.mongodb_ec2.iam_role_name
}

output "mongodb_instance_profile_name" {
  description = "Name of the MongoDB EC2 instance profile."
  value       = module.mongodb_ec2.iam_instance_profile_name
}

########################################
# Storage
########################################

output "mongodb_data_volume_id" {
  description = "ID of the dedicated MongoDB data EBS volume."
  value       = module.mongodb_ec2.data_volume_id
}