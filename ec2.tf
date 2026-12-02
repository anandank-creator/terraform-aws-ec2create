resource "aws_instance" "aws_instance" {
  count                       = var.instance_count
  ami                         = var.ami
  instance_type               = var.instance_type
  key_name                    = var.key_name != null ? var.key_name : aws_key_pair.aws_key_pair[0].key_name
  tags                        = var.tags
  vpc_security_group_ids      = var.security_group_ids != null ? var.security_group_ids : [aws_security_group.aws_security_group[0].id]
  associate_public_ip_address = var.public_ip_needed == true ? true : false
  root_block_device {
    volume_size = var.root_block_device_size
    volume_type = "gp3"
  }
}
