variable "environment" {
  type    = string
  default = "dev"
}

variable "project" {
  type    = string
  default = "tfstudy"
}

variable "ami_id" {
  type    = string
  default = "ami-000001"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "web_db_allocated_storage" {
  type    = number
  default = 10
}

variable "web_db_max_allocated_storage" {
  type    = number
  default = 100
}

variable "web_db_retention_period" {
  type    = number
  default = 7
}

variable "db_name" {
  type    = string
  default = "web-db"
}

variable "web_db_instance_type" {
  type    = string
  default = "db.t3.micro"
}

variable "web-db-creds-secret" {
  type = string
}