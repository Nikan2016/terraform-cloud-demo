data "terraform_remote_state" "vpc" {
  backend = "remote"

  config = {
    organization = "Nikan2016"
    workspaces = {
      name = "vpc"
    }
  }
}
data "terraform_remote_state" "rds" {
  backend = "remote"

  config = {
    organization = "Nikan2016"
    workspaces = {
      name = "rds"
    }
  }
}