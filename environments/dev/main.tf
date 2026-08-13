########################################
# AWS Provider
########################################

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

########################################
# MongoDB EC2 Module
########################################

module "mongodb_ec2" {
  source = "../../modules/mongodb-ec2"

  ########################################
  # Project
  ########################################

  project_name = var.project_name
  environment  = var.environment

  ########################################
  # Networking
  ########################################

  vpc_id    = var.vpc_id
  subnet_id = var.subnet_id

  associate_public_ip_address = var.associate_public_ip_address

  ########################################
  # AMI / EC2
  ########################################

  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  enable_detailed_monitoring = var.enable_detailed_monitoring

  ########################################
  # MongoDB
  ########################################

  mongodb_version   = var.mongodb_version
  mongodb_port      = var.mongodb_port
  mongodb_bind_ip   = var.mongodb_bind_ip
  mongodb_data_path = var.mongodb_data_path
  mongodb_log_path  = var.mongodb_log_path

  ########################################
  # MongoDB Authentication
  ########################################

  enable_mongodb_authentication = var.enable_mongodb_authentication
  mongodb_admin_username        = var.mongodb_admin_username
  mongodb_admin_password        = var.mongodb_admin_password

  ########################################
  # MongoDB Network Access
  ########################################

  mongodb_allowed_cidrs = var.mongodb_allowed_cidrs

  ########################################
  # SSH
  ########################################

  enable_ssh        = var.enable_ssh
  ssh_allowed_cidrs = var.ssh_allowed_cidrs

  ########################################
  # Root EBS
  ########################################

  root_volume_size = var.root_volume_size
  root_volume_type = var.root_volume_type

  ########################################
  # MongoDB Data EBS
  ########################################

  enable_data_volume      = var.enable_data_volume
  data_volume_device_name = var.data_volume_device_name
  data_volume_size        = var.data_volume_size
  data_volume_type        = var.data_volume_type
  data_volume_iops        = var.data_volume_iops
  data_volume_throughput  = var.data_volume_throughput

  ########################################
  # Encryption
  ########################################

  kms_key_id = var.kms_key_id

  ########################################
  # IAM / Monitoring
  ########################################

  enable_ssm              = var.enable_ssm
  enable_cloudwatch_agent = var.enable_cloudwatch_agent

  ########################################
  # EC2 Metadata
  ########################################

  http_tokens   = var.http_tokens
  http_endpoint = var.http_endpoint

  ########################################
  # Protection
  ########################################

  disable_api_termination = var.disable_api_termination

  ########################################
  # Tags
  ########################################

  tags = var.tags
}