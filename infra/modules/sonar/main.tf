resource "aws_instance" "sonar_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.sonar.key_name
  vpc_security_group_ids = [var.sonar_server_security_group_id]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name        = var.instance_name
    Environment = var.environment
  }
}

resource "aws_ec2_instance_state" "sonar_server_state" {
  instance_id = aws_instance.sonar_server.id
  state       = "running"
}

resource "aws_key_pair" "sonar" {
  key_name   = var.key_name
  public_key = file("${path.root}/${var.app_public_key_path}")

  tags = {
    Name        = var.key_name
    Environment = var.environment
  }
}