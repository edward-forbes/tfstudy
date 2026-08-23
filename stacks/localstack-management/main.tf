terraform {
  backend "local" {
    path = "../../state/core.tfstate"
  }
}

resource "aws_secretsmanager_secret" "web-db-creds" {
  name = "web-db-creds-secret"

  tags = {
    Name = "My bucket"
  }
}

resource "aws_secretsmanager_secret_version" "web-db-creds" {
  secret_id     = aws_secretsmanager_secret.web-db-creds.id
  secret_string = jsonencode(var.web-db-creds-secret-string)
}

module "s3" {
  source = "git::https://github.com/edward-forbes/tf-modules.git//s3"

  bucket_name         = "tf-state"
  versioning_enabled  = true
  block_public_access = true
}