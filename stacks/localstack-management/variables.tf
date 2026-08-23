variable "environment" {
  type    = string
  default = "localstack-management"
}

variable "project" {
  type    = string
  default = "localstack-management"
}

variable "web-db-creds-secret-string" {
  type = map(string)

  default = {
    username = "dbuser"
    password = "dbpass"
  }
}

variable "bucket_name" {
  type    = string
  default = "tf-state"
}