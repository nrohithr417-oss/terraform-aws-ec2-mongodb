########################################
# MongoDB EC2 Instance
########################################

resource "aws_instance" "mongodb" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name

  associate_public_ip_address = var.associate_public_ip_address

  vpc_security_group_ids = [
    aws_security_group.mongodb.id
  ]

  iam_instance_profile = aws_iam_instance_profile.mongodb.name

  monitoring              = var.enable_detailed_monitoring
  disable_api_termination = var.disable_api_termination

  ########################################
  # MongoDB Bootstrap
  ########################################

  user_data = templatefile(
    "${path.module}/user-data.sh.tftpl",
    {
      mongodb_version               = var.mongodb_version
      mongodb_port                  = var.mongodb_port
      mongodb_bind_ip               = var.mongodb_bind_ip
      mongodb_data_path             = var.mongodb_data_path
      mongodb_log_path              = var.mongodb_log_path
      enable_mongodb_authentication = var.enable_mongodb_authentication
      mongodb_admin_username        = var.mongodb_admin_username
      mongodb_admin_password        = var.mongodb_admin_password
      enable_data_volume            = var.enable_data_volume
      data_volume_device_name       = var.data_volume_device_name
    }
  )

  user_data_replace_on_change = true

  ########################################
  # Root EBS Volume
  ########################################

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = var.root_volume_type

    encrypted  = true
    kms_key_id = var.kms_key_id

    delete_on_termination = true
  }

  ########################################
  # EC2 Metadata / IMDSv2
  ########################################

  metadata_options {
    http_endpoint = var.http_endpoint
    http_tokens   = var.http_tokens

    http_put_response_hop_limit = 1
  }

  ########################################
  # Tags
  ########################################

  tags = merge(
    local.common_tags,
    {
      Name = local.mongodb_instance_name
    }
  )

  volume_tags = merge(
    local.common_tags,
    {
      Name    = "${local.mongodb_instance_name}-root"
      Purpose = "MongoDB Root"
    }
  )

  ########################################
  # Validation
  ########################################

  lifecycle {
    precondition {
      condition = (
        !var.enable_mongodb_authentication ||
        var.mongodb_admin_password != null
      )

      error_message = "mongodb_admin_password must be provided when MongoDB authentication is enabled."
    }

    precondition {
      condition = (
        !var.enable_ssh ||
        length(var.ssh_allowed_cidrs) > 0
      )

      error_message = "At least one ssh_allowed_cidrs value must be provided when enable_ssh is true."
    }
  }

  depends_on = [
    aws_iam_role_policy_attachment.ssm,
    aws_iam_role_policy_attachment.cloudwatch_agent
  ]
}