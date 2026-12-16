resource "aws_security_group" "jenkins" {
  name        = var.security_group_name
  description = "Security group for the Jenkins server"
  tags = {
    Name        = var.security_group_name
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_ingress_rule" "jenkins_ssh" {
  security_group_id = aws_security_group.jenkins.id
  description       = "SSH from the administrator IP"
  cidr_ipv4         = var.my_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "jenkins_web" {
  security_group_id = aws_security_group.jenkins.id
  description       = "Jenkins web interface from the administrator IP"
  cidr_ipv4         = var.my_ip
  from_port         = 8080
  to_port           = 8080
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "jenkins_from_sonar" {
  security_group_id            = aws_security_group.jenkins.id
  description                  = "Jenkins access from the SonarQube server"
  referenced_security_group_id = aws_security_group.sonar.id
  from_port                    = 8080
  to_port                      = 8080
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "jenkins_all_ipv4" {
  security_group_id = aws_security_group.jenkins.id
  description       = "Allow Jenkins outbound IPv4 traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_security_group" "sonar" {
  name        = var.sonar_security_group_name
  description = "Security group for the FleetOps SonarQube server"
  tags = {
    Name        = var.sonar_security_group_name
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_ingress_rule" "sonar_ssh" {
  security_group_id = aws_security_group.sonar.id
  description       = "SSH from the administrator IP"
  cidr_ipv4         = var.my_ip
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "sonar_web" {
  security_group_id = aws_security_group.sonar.id
  description       = "SonarQube web interface from the administrator IP"
  cidr_ipv4         = var.my_ip
  from_port         = 9000
  to_port           = 9000
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "sonar_from_jenkins" {
  security_group_id            = aws_security_group.sonar.id
  description                  = "SonarQube access from the Jenkins server"
  referenced_security_group_id = aws_security_group.jenkins.id
  from_port                    = 9000
  to_port                      = 9000
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "sonar_all_ipv4" {
  security_group_id = aws_security_group.sonar.id
  description       = "Allow SonarQube outbound IPv4 traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
