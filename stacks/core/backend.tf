terraform {
  backend "s3" {
    bucket       = "tf-state"
    key          = "core/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}