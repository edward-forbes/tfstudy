module "vpc" {
  //source = "../../modules/vpc"
  source = "git::https://github.com/edward-forbes/tf-modules.git//vpc"

  project = var.project
}

module "ec2" {
  source = "git::https://github.com/edward-forbes/tf-modules.git//ec2"

  project                  = var.project
  public_security_group_id = module.vpc.public_security_group_id
  public_subnet_ids        = module.vpc.public_subnet_ids
  ami_id                   = var.ami_id
  instance_type            = var.instance_type
}

resource "aws_secretsmanager_secret" "web-db-creds" {
  name = "web-db-creds-secrets"

  tags = {
    Name = "My bucket"
  }
}


/*
module "rds" {
  source = "git::https://github.com/edward-forbes/tf-modules.git//rds"

  project                      = var.project
  web_db_allocated_storage     = var.web_db_allocated_storage
  web_db_max_allocated_storage = var.web_db_max_allocated_storage
  web_db_retention_period      = var.web_db_retention_period
  db_name                      = var.db_name
  web_db_instance_type         = var.web_db_instance_type
  private_subnet_ids           = module.vpc.private_subnet_ids
  private_security_group_id    = module.vpc.private_security_group_id
  web-db-creds-secret          = var.web-db-creds-secret
}
*/