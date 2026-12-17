

provider "aws" {
  alias  = "dev"
  region = "us-east-2"
  default_tags {
    tags = {
      Managed_by = "terraform"
      Project    = "Terraform training"
    }

  }

}

provider "aws" {
  alias  = "prod"
  region = "us-east-1"
  default_tags {
    tags = {
      Managed_by = "terraform"
      Project    = "Terraform training"
    }

  }

}

provider "aws" {
  alias  = "shared"
  region = "us-west-2"
  default_tags {
    tags = {
      Managed_by = "terraform"
      Project    = "Terraform training"
    }

  }

}