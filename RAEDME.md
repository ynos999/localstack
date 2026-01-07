# Use localstack + terraform

# For MAC install AWS CLI
brew install awscli

# Docker compose aws localstack
mkdir -p ./init
mkdir volume
docker-compose config
docker-compose up
docker-compose up -d
aws --endpoint-url=http://localhost:4566 s3 ls
aws --endpoint-url=http://localhost:4566 dynamodb list-tables

docker-compose down
docker-compose down -v

# Unable to locate credentials. You can configure credentials by running "aws login".
aws configure

AWS Access Key ID: test
AWS Secret Access Key: test
Default region name: eu-central-1
Default output format: json

# Terraform
cd terraform
terraform init
terraform plan or terraform plan -out=tfplan
terraform apply

Test:
aws --endpoint-url=http://localhost:4566 s3 ls
aws --endpoint-url=http://localhost:4566 dynamodb list-tables
Delete:
terraform destroy