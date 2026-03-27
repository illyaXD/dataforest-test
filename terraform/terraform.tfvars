aws_region         = "eu-central-1"
project_name       = "dataforest"
environment        = "test"
instance_type      = "t3.micro"
ssh_cidr           = "127.0.0.1/32"
allowed_http_cidrs = ["0.0.0.0/0"]
key_name           = null

postgres_db       = "appdb"
postgres_user     = "appuser"
postgres_password = "N7vK2pQ9xL4mR8sT" # only for test
