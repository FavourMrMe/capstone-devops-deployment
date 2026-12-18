# Partial S3 backend. The bucket name is supplied at init time so that no
# account-specific value is committed:
#   terraform init -backend-config="bucket=<state_bucket output>"
terraform {
  backend "s3" {
    key          = "capstone-counter/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true # S3-native locking (Terraform >= 1.10), no DynamoDB needed
  }
}
