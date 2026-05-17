bucket         = "aws-platform-tfstate-222222222222"
key            = "environments/staging/platform.tfstate"
region         = "eu-west-1"
dynamodb_table = "aws-platform-tflock"
encrypt        = true
kms_key_id     = "alias/aws-platform-tfstate"
