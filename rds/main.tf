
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



resource "aws_db_subnet_group" "default" {
  name       = "terraform-cloud-demo"
  subnet_ids = data.terraform_remote_state.vpc.outputs.private_subnets
    tags = {
      Terraform = "true"
    Environment = "dev"
    ManagedBy = "Devops"
    TriggeredBy = "chain"
    }
  }
