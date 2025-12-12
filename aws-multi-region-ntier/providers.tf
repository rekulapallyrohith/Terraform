terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.25.0"
    }
  }
  backend "s3" {
    bucket       = "qttfstatenov24"
    key          = "projects/multiregion/aws"
    region       = "us-east-1"
    use_lockfile = true

  }
}

provider "aws" {
  alias  = "primary"
  region = var.primary_region
  default_tags {
    tags = {
      Env = terraform.workspace 
    }
  }
}
provider "aws" {
  alias  = "secondary"
  region = var.secondary_region
  default_tags {
    tags = {
      Env = terraform.workspace 
    }
  }

}