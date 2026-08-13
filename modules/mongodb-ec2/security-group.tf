########################################
# MongoDB Security Group
########################################

resource "aws_security_group" "mongodb" {
  name        = local.mongodb_sg_name
  description = "Security group for MongoDB EC2 instance"
  vpc_id      = var.vpc_id

  tags = merge(
    local.common_tags,
    {
      Name = local.mongodb_sg_name
    }
  )
}

########################################
# MongoDB Ingress
########################################

resource "aws_vpc_security_group_ingress_rule" "mongodb" {
  for_each = toset(var.mongodb_allowed_cidrs)

  security_group_id = aws_security_group.mongodb.id

  description = "Allow MongoDB access from approved CIDR"

  cidr_ipv4 = each.value

  from_port   = var.mongodb_port
  to_port     = var.mongodb_port
  ip_protocol = "tcp"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.mongodb_sg_name}-mongodb-ingress"
    }
  )
}

########################################
# Optional SSH Ingress
########################################

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  for_each = var.enable_ssh ? toset(var.ssh_allowed_cidrs) : toset([])

  security_group_id = aws_security_group.mongodb.id

  description = "Allow SSH access from approved CIDR"

  cidr_ipv4 = each.value

  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.mongodb_sg_name}-ssh-ingress"
    }
  )
}

########################################
# HTTPS Egress
########################################

resource "aws_vpc_security_group_egress_rule" "https" {
  security_group_id = aws_security_group.mongodb.id

  description = "Allow HTTPS outbound traffic for package repositories, SSM, and AWS APIs"

  cidr_ipv4 = "0.0.0.0/0"

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.mongodb_sg_name}-https-egress"
    }
  )
}

########################################
# HTTP Egress
########################################

resource "aws_vpc_security_group_egress_rule" "http" {
  security_group_id = aws_security_group.mongodb.id

  description = "Allow HTTP outbound traffic for package repositories"

  cidr_ipv4 = "0.0.0.0/0"

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.mongodb_sg_name}-http-egress"
    }
  )
}

########################################
# DNS UDP Egress
########################################

resource "aws_vpc_security_group_egress_rule" "dns_udp" {
  security_group_id = aws_security_group.mongodb.id

  description = "Allow outbound DNS over UDP"

  cidr_ipv4 = "0.0.0.0/0"

  from_port   = 53
  to_port     = 53
  ip_protocol = "udp"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.mongodb_sg_name}-dns-udp-egress"
    }
  )
}

########################################
# DNS TCP Egress
########################################

resource "aws_vpc_security_group_egress_rule" "dns_tcp" {
  security_group_id = aws_security_group.mongodb.id

  description = "Allow outbound DNS over TCP"

  cidr_ipv4 = "0.0.0.0/0"

  from_port   = 53
  to_port     = 53
  ip_protocol = "tcp"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.mongodb_sg_name}-dns-tcp-egress"
    }
  )
}