########################################
# EC2 Instance
########################################

output "instance_id" {
  description = "ID of the MongoDB EC2 instance."
  value       = aws_instance.mongodb.id
}

output "instance_arn" {
  description = "ARN of the MongoDB EC2 instance."
  value       = aws_instance.mongodb.arn
}

output "private_ip" {
  description = "Private IP address of the MongoDB EC2 instance."
  value       = aws_instance.mongodb.private_ip
}

output "private_dns" {
  description = "Private DNS name of the MongoDB EC2 instance."
  value       = aws_instance.mongodb.private_dns
}

output "public_ip" {
  description = "Public IP address of the MongoDB EC2 instance when enabled."
  value       = aws_instance.mongodb.public_ip
}

output "availability_zone" {
  description = "Availability Zone of the MongoDB EC2 instance."
  value       = aws_instance.mongodb.availability_zone
}

########################################
# Security Group
########################################

output "security_group_id" {
  description = "ID of the MongoDB security group."
  value       = aws_security_group.mongodb.id
}

output "security_group_arn" {
  description = "ARN of the MongoDB security group."
  value       = aws_security_group.mongodb.arn
}

########################################
# IAM
########################################

output "iam_role_name" {
  description = "Name of the MongoDB EC2 IAM role."
  value       = aws_iam_role.mongodb.name
}

output "iam_role_arn" {
  description = "ARN of the MongoDB EC2 IAM role."
  value       = aws_iam_role.mongodb.arn
}

output "iam_instance_profile_name" {
  description = "Name of the MongoDB EC2 instance profile."
  value       = aws_iam_instance_profile.mongodb.name
}

output "iam_instance_profile_arn" {
  description = "ARN of the MongoDB EC2 instance profile."
  value       = aws_iam_instance_profile.mongodb.arn
}

########################################
# MongoDB Data Volume
########################################

output "data_volume_id" {
  description = "ID of the dedicated MongoDB EBS data volume."
  value       = try(aws_ebs_volume.mongodb_data[0].id, null)
}

output "data_volume_arn" {
  description = "ARN of the dedicated MongoDB EBS data volume."
  value       = try(aws_ebs_volume.mongodb_data[0].arn, null)
}

########################################
# MongoDB
########################################

output "mongodb_port" {
  description = "Port used by MongoDB."
  value       = var.mongodb_port
}

output "mongodb_endpoint" {
  description = "Private MongoDB network endpoint."
  value       = "${aws_instance.mongodb.private_ip}:${var.mongodb_port}"
}