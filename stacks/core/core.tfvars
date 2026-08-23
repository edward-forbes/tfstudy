environment = "dev"
project     = "tfstudy"

ami_id        = "ami-000001"
instance_type = "t3.micro"

web_db_allocated_storage     = 10
web_db_max_allocated_storage = 100
web_db_retention_period      = 7

db_name              = "webdb"
web_db_instance_type = "db.t3.micro"

web-db-creds-secret = "web-db-creds-secret"