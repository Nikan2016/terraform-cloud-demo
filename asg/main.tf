data "terraform_remote_state" "vpc" {
  backend = "remote"

  config = {
    organization = "YOUR-ORG-NAME"
    workspaces = {
      name = "vpc"
    }
  }
}

module "security_group" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name        = "terraform-cloud-demo-db"
  description = "Security group for the database"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id

  ingress_rules = {
    mysql = {
      from_port   = 3306
      to_port     = 3306
      ip_protocol = "tcp"
      cidr_ipv4   = "10.0.0.0/16"
      description = "mysql from internal"
    }
    self-all = {
      ip_protocol                  = "-1"
      referenced_security_group_id = "self"
      description                  = "All traffic from members of this SG"
    }
  }

  egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }
}