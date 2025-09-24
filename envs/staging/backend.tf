terraform {
  backend "s3" {
    bucket         = "your-unique-terraform-state-bucket-staging"
    key            = "landing-zone-lite/staging/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table-staging"
    encrypt        = true
  }
}
