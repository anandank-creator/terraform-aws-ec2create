data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "aws_security_group" {
  count       = var.security_group_ids == null ? 1 : 0
  name        = var.name
  description = "Allow only SSH and all outbound traffic"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "All open"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
