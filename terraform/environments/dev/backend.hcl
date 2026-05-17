bucket         = "aws-platform-tfstate-111111111111"
key            = "environments/dev/platform.tfstate"
region         = "eu-west-1"
dynamodb_table = "aws-platform-tflock"
encrypt        = true
kms_key_id     = "alias/aws-platform-tfstate"
