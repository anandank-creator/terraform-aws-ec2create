resource "tls_private_key" "tls_private_key" {
  count     = var.key_name == null ? 1 : 0
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "aws_key_pair" {
  count      = var.key_name == null ? 1 : 0
  key_name   = var.name
  public_key = tls_private_key.tls_private_key[count.index].public_key_openssh
}

resource "local_file" "local_file" {
  count    = var.key_name == null ? 1 : 0
  content  = tls_private_key.tls_private_key[count.index].private_key_pem
  filename = "${aws_key_pair.aws_key_pair[count.index].key_name}.pem"
}
