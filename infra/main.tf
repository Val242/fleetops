module "security" {
  source = "./modules/security"

  my_ip       = var.my_ip
  environment = var.environment
}

module "jenkins" {
  source = "./modules/jenkins"

  ami_id                           = var.ubuntu_ami_id
  instance_type                    = var.jenkins_instance_type
  jenkins_server_security_group_id = module.security.jenkins_server_security_group_id
  instance_name                    = var.jenkins_instance_name
  key_name                         = aws_key_pair.fleetops.key_name
  environment                      = var.environment
}

module "kops" {
  source = "./modules/kops"

  ami_id              = var.ubuntu_ami_id
  instance_type       = var.kops_instance_type
  my_ip               = var.my_ip
  instance_name       = var.kops_instance_name
  key_name            = aws_key_pair.fleetops.key_name
  environment         = var.environment
}