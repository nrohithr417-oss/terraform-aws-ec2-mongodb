########################################
# Project
########################################

variable "project_name" {
  description = "Name of the project."
  type        = string

  validation {
    condition     = length(var.project_name) >= 3
    error_message = "Project name must contain at least 3 characters."
  }
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition = contains(
      ["dev", "qa", "stage", "prod"],
      var.environment
    )

    error_message = "Environment must be dev, qa, stage, or prod."
  }
}

########################################
# Networking
########################################

variable "vpc_id" {
  description = "VPC ID where the MongoDB EC2 instance will be deployed."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the MongoDB EC2 instance will be deployed."
  type        = string
}

variable "associate_public_ip_address" {
  description = "Whether to associate a public IP address with the MongoDB EC2 instance."
  type        = bool
  default     = false
}

########################################
# AMI
########################################

variable "ami_id" {
  description = "AMI ID used to launch the MongoDB EC2 instance."
  type        = string
}

########################################
# EC2
########################################

variable "instance_type" {
  description = "EC2 instance type used for MongoDB."
  type        = string
  default     = "t3.small"
}

variable "key_name" {
  description = "Optional EC2 key pair name for SSH access."
  type        = string
  default     = null
}

variable "enable_detailed_monitoring" {
  description = "Enable EC2 detailed monitoring."
  type        = bool
  default     = true
}

########################################
# MongoDB
########################################

variable "mongodb_version" {
  description = "MongoDB major version to install."
  type        = string
  default     = "8.0"
}

variable "mongodb_port" {
  description = "Port used by MongoDB."
  type        = number
  default     = 27017

  validation {
    condition = (
      var.mongodb_port >= 1 &&
      var.mongodb_port <= 65535
    )

    error_message = "MongoDB port must be between 1 and 65535."
  }
}

variable "mongodb_bind_ip" {
  description = "IP address MongoDB binds to."
  type        = string
  default     = "0.0.0.0"
}

variable "mongodb_data_path" {
  description = "Filesystem path used to store MongoDB data."
  type        = string
  default     = "/var/lib/mongodb"
}

variable "mongodb_log_path" {
  description = "Filesystem path for MongoDB logs."
  type        = string
  default     = "/var/log/mongodb/mongod.log"
}

########################################
# MongoDB Authentication
########################################

variable "enable_mongodb_authentication" {
  description = "Enable MongoDB authorization."
  type        = bool
  default     = true
}

variable "mongodb_admin_username" {
  description = "MongoDB administrative username."
  type        = string
  default     = "mongodbadmin"
  sensitive   = true
}

variable "mongodb_admin_password" {
  description = "MongoDB administrative password."
  type        = string
  sensitive   = true
  default     = null
}

########################################
# MongoDB Network Access
########################################

variable "mongodb_allowed_cidrs" {
  description = "CIDR blocks allowed to connect to MongoDB."
  type        = list(string)

  default = [
    "10.0.0.0/16"
  ]
}

########################################
# SSH Access
########################################

variable "enable_ssh" {
  description = "Enable SSH access to the MongoDB EC2 instance."
  type        = bool
  default     = false
}

variable "ssh_allowed_cidrs" {
  description = "CIDR blocks allowed to access the instance over SSH."
  type        = list(string)
  default     = []
}

########################################
# Root EBS Volume
########################################

variable "root_volume_size" {
  description = "Size of the root EBS volume in GiB."
  type        = number
  default     = 20

  validation {
    condition     = var.root_volume_size >= 8
    error_message = "Root volume size must be at least 8 GiB."
  }
}

variable "root_volume_type" {
  description = "EBS volume type for the EC2 root volume."
  type        = string
  default     = "gp3"

  validation {
    condition = contains(
      ["gp2", "gp3", "io1", "io2"],
      var.root_volume_type
    )

    error_message = "Root volume type must be gp2, gp3, io1, or io2."
  }
}

########################################
# MongoDB Data Volume
########################################

variable "enable_data_volume" {
  description = "Create a dedicated EBS volume for MongoDB data."
  type        = bool
  default     = true
}

variable "data_volume_device_name" {
  description = "Device name used to attach the MongoDB data EBS volume."
  type        = string
  default     = "/dev/sdf"
}

variable "data_volume_size" {
  description = "Size of the MongoDB data EBS volume in GiB."
  type        = number
  default     = 50

  validation {
    condition     = var.data_volume_size >= 10
    error_message = "MongoDB data volume size must be at least 10 GiB."
  }
}

variable "data_volume_type" {
  description = "EBS volume type for MongoDB data."
  type        = string
  default     = "gp3"

  validation {
    condition = contains(
      ["gp2", "gp3", "io1", "io2"],
      var.data_volume_type
    )

    error_message = "Data volume type must be gp2, gp3, io1, or io2."
  }
}

variable "data_volume_iops" {
  description = "Provisioned IOPS for the MongoDB data volume when supported."
  type        = number
  default     = 3000
}

variable "data_volume_throughput" {
  description = "Throughput in MiB/s for gp3 MongoDB data volumes."
  type        = number
  default     = 125
}

########################################
# EBS Encryption
########################################

variable "kms_key_id" {
  description = "Optional KMS key ARN or ID used for EBS encryption. AWS managed EBS encryption is used when null."
  type        = string
  default     = null
}

########################################
# IAM / Systems Manager
########################################

variable "enable_ssm" {
  description = "Attach permissions required for AWS Systems Manager."
  type        = bool
  default     = true
}

variable "enable_cloudwatch_agent" {
  description = "Attach permissions required for the CloudWatch Agent."
  type        = bool
  default     = true
}

########################################
# EC2 Metadata Service
########################################

variable "http_tokens" {
  description = "IMDSv2 token requirement."
  type        = string
  default     = "required"

  validation {
    condition = contains(
      ["optional", "required"],
      var.http_tokens
    )

    error_message = "http_tokens must be optional or required."
  }
}

variable "http_endpoint" {
  description = "Enable or disable the EC2 metadata endpoint."
  type        = string
  default     = "enabled"

  validation {
    condition = contains(
      ["enabled", "disabled"],
      var.http_endpoint
    )

    error_message = "http_endpoint must be enabled or disabled."
  }
}

########################################
# Termination Protection
########################################

variable "disable_api_termination" {
  description = "Enable EC2 termination protection."
  type        = bool
  default     = false
}

########################################
# Tags
########################################

variable "tags" {
  description = "Additional tags applied to MongoDB resources."
  type        = map(string)
  default     = {}
}