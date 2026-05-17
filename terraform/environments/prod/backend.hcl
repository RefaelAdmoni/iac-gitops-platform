bucket         = "aws-platform-tfstate-333333333333"
key            = "environments/prod/platform.tfstate"
region         = "eu-west-1"
dynamodb_table = "aws-platform-tflock"
encrypt        = true
kms_key_id     = "alias/aws-platform-tfstate"
