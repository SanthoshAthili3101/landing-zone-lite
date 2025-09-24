terraform {
  backend "s3" {
    bucket         = "your-unique-terraform-state-bucket-prod"
    key            = "landing-zone-lite/prod/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table-prod"
    encrypt        = true
  }
}
