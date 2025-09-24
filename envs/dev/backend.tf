terraform {
  backend "s3" {
    bucket         = "santhosh-2025-terraform-state-bucket-dev"
    key            = "landing-zone-lite/dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table-dev"
    encrypt        = true
  }
}

