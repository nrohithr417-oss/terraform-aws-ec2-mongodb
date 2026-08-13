########################################
# Local Values
########################################

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  mongodb_instance_name = "${local.name_prefix}-mongodb"
  mongodb_sg_name       = "${local.name_prefix}-mongodb-sg"
  mongodb_role_name     = "${local.name_prefix}-mongodb-role"
  mongodb_profile_name  = "${local.name_prefix}-mongodb-profile"
  mongodb_volume_name   = "${local.name_prefix}-mongodb-data"

  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Service     = "MongoDB"
    },
    var.tags
  )
}