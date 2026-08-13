########################################
# MongoDB Subnet Information
########################################

data "aws_subnet" "mongodb" {
  id = var.subnet_id
}

########################################
# MongoDB Data EBS Volume
########################################

resource "aws_ebs_volume" "mongodb_data" {
  count = var.enable_data_volume ? 1 : 0

  availability_zone = data.aws_subnet.mongodb.availability_zone

  size = var.data_volume_size
  type = var.data_volume_type

  encrypted  = true
  kms_key_id = var.kms_key_id

  iops = contains(
    ["gp3", "io1", "io2"],
    var.data_volume_type
  ) ? var.data_volume_iops : null

  throughput = var.data_volume_type == "gp3" ? var.data_volume_throughput : null

  tags = merge(
    local.common_tags,
    {
      Name    = local.mongodb_volume_name
      Purpose = "MongoDB Data"
    }
  )
}

########################################
# Attach MongoDB Data Volume
########################################

resource "aws_volume_attachment" "mongodb_data" {
  count = var.enable_data_volume ? 1 : 0

  device_name = var.data_volume_device_name
  volume_id   = aws_ebs_volume.mongodb_data[0].id
  instance_id = aws_instance.mongodb.id

  stop_instance_before_detaching = true
}