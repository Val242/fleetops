module "kops_route53" {
  source = "./modules/route53"

  environment = var.environment
  region      = var.region
  zone_name   = var.kops_dns_zone_name
}

module "kops_iam" {
  source = "./modules/iam"

  environment             = var.environment
  region                  = var.region
  state_bucket_prefix     = var.kops_state_bucket_prefix
  route53_hosted_zone_arn = module.kops_route53.zone_arn
}

module "kops_s3" {
  source = "./modules/s3"

  bucket_name = var.kops_state_bucket_name
  environment = var.environment
  region      = var.region
}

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

  ami_id               = var.ubuntu_ami_id
  instance_type        = var.kops_instance_type
  my_ip                = var.my_ip
  instance_name        = var.kops_instance_name
  key_name             = aws_key_pair.fleetops.key_name
  environment          = var.environment
  iam_instance_profile = module.kops_iam.instance_profile_name
}

module "sonar" {
  source = "./modules/sonar"

  ami_id                         = var.ubuntu_ami_id
  instance_type                  = var.sonar_instance_type
  sonar_server_security_group_id = module.security.sonar_server_security_group_id
  instance_name                  = "fleetops-${var.environment}-sonar-server"
  key_name                       = "fleetops-${var.environment}-sonar-key"
  environment                    = var.environment
  app_public_key_path            = var.app_public_key_path
}

removed {
  from = module.vpc

  lifecycle {
    destroy = false
  }
}

removed {
  from = module.eks

  lifecycle {
    destroy = false
  }
}