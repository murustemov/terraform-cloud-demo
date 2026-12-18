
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
