terraform {
  backend "s3" {
    bucket         = "bhupal-3-tier-iac"
    key            = "3tier/terraform.tfstate"
    region         = "ap-south-2"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}
