########################################
# IAM Role
########################################

resource "aws_iam_role" "mongodb" {
  name = local.mongodb_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = merge(
    local.common_tags,
    {
      Name = local.mongodb_role_name
    }
  )
}

########################################
# EC2 Instance Profile
########################################

resource "aws_iam_instance_profile" "mongodb" {
  name = local.mongodb_profile_name
  role = aws_iam_role.mongodb.name

  tags = merge(
    local.common_tags,
    {
      Name = local.mongodb_profile_name
    }
  )
}

########################################
# AWS Systems Manager
########################################

resource "aws_iam_role_policy_attachment" "ssm" {
  count = var.enable_ssm ? 1 : 0

  role       = aws_iam_role.mongodb.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

########################################
# CloudWatch Agent
########################################

resource "aws_iam_role_policy_attachment" "cloudwatch_agent" {
  count = var.enable_cloudwatch_agent ? 1 : 0

  role       = aws_iam_role.mongodb.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}