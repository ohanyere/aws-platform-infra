terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "demo-terraform-eks-ohanyere-state-bucket "
    key            = "terraform.tfstate"
    region         = "us-east-1"
    use_lockfile = "terraform-eks-ohanyere-state-locks"
    encrypt        = true
  }

}