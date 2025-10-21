# DryFly Systems — IaC (Terraform)

This module configures the Terraform backend and providers. Create the S3 bucket and DynamoDB table first:

```bash
aws s3 mb s3://dryfly-tfstate
aws dynamodb create-table   --table-name dryfly-tf-lock   --attribute-definitions AttributeName=LockID,AttributeType=S   --key-schema AttributeName=LockID,KeyType=HASH   --billing-mode PAY_PER_REQUEST
```

Initialize and plan:

```bash
terraform init
terraform plan
```

Add modules for VPC, RDS MySQL, and API (Lambda + API Gateway) as you proceed.
