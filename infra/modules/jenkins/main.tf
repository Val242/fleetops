resource "aws_instance" "jenkins-server" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  key_name                    = var.key_name
  # associate_public_ip_address = false
  vpc_security_group_ids      = [var.jenkins_server_security_group_id]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }
  tags = {
    Name = var.instance_name
  }
}

resource "aws_ec2_instance_state" "jenkins-server-state" {
  instance_id = aws_instance.jenkins-server.id
  state       = "running"
}