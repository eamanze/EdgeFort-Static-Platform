bucket         = "REPLACE_ME_tfstate_bucket"
key            = "static-site/prod/terraform.tfstate"
region         = "us-west-2"
dynamodb_table = "REPLACE_ME_tfstate_locks"
encrypt        = true
