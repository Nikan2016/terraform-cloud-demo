data "terraform_remote_state" "vpc" {
  backend = "remote"

  config = {
    organization = "Nikan2016"
    workspaces = {
      name = "vpc"
    }
  }
}

resource "aws_db_subnet_group" "terraform_cloud_demo" {
  name       = "terraform-cloud-demo"
  subnet_ids = data.terraform_remote_state.vpc.outputs.private_subnets

  tags = {
    Terraform   = "true"
    Environment = "dev"
    ManagedBy   = "DevOps"
    TriggeredBy = "chain"
  }
}