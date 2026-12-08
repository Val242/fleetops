resource "aws_key_pair" "fleetops" {
  key_name   = var.key_name
  public_key = file("${path.module}/${var.app_public_key_path}")

  tags = {
    Name        = var.key_name
    Environment = var.environment
  }
}
