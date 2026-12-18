#Read subnet inffo from another workspace
data "terraform_remote_state" "vpc" {
  backend = "remote"

  config = {
    organization = "mikus127"
    workspaces = {
      name = "vpc"
    }
  }
}

#Read DB inffo from another workspace
data "terraform_remote_state" "rds" {
  backend = "remote"

  config = {
    organization = "mikus127"
    workspaces = {
      name = "rds"
    }
  }
}