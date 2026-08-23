import {
  to = aws_secretsmanager_secret.web-db-creds
  id = "web-db-creds-secret" # The exact name of your existing secret
}

import {
  to = aws_secretsmanager_secret_version.web-db-creds
  id = "web-db-creds-secret" # Secrets Manager versions use the secret name/ARN as the ID
}

import {
  to = aws_s3_bucket.terraform_state
  id = "tf-state" # The exact name of your existing S3 bucket
}

import {
  to = aws_s3_bucket_versioning.terraform_state
  id = "tf-state" # S3 sub-resources use the bucket name as the ID
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.terraform_state
  id = "tf-state"
}

import {
  to = aws_s3_bucket_public_access_block.terraform_state
  id = "tf-state"
}