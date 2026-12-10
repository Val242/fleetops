resource "aws_security_group" "kops_server" {
  name        = var.security_group_name
  description = "Security group for the Kops admin server"
  tags = {
    Name        = var.security_group_name
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_ingress_rule" "kops_ssh" {
  security_group_id = aws_security_group.kops_server.id
  description       = "SSH from the administrator IP"
  cidr_ipv4         = var.my_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "kops_all_ipv4" {
  security_group_id = aws_security_group.kops_server.id
  description       = "Allow Kops admin server outbound IPv4 traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "kops-server" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  key_name                    = var.key_name
  # associate_public_ip_address = false
  vpc_security_group_ids      = [aws_security_group.kops_server.id]
  iam_instance_profile        = var.iam_instance_profile

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  tags = {
    Name = var.instance_name
  }
}

resource "aws_ec2_instance_state" "kops-server-state" {
  instance_id = aws_instance.kops-server.id
  state       = "running"
}