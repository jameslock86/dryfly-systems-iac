terraform {
  required_version = ">= 1.9.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source = "hashicorp/random"
      version = "~> 3.0"
    }
  }
  backend "s3" {
    bucket         = "dryfly-tfstate"       # create beforehand
    key            = "envs/dev/terraform.tfstate"
    region         = "us-east-2"            # AWS central (Ohio)
    dynamodb_table = "dryfly-tf-lock"       # create beforehand
    encrypt        = true
  }
}

provider "aws" {
  region = var.region
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

# TODO: add VPC, RDS MySQL, and Lambda/API Gateway modules.
# This file is intentionally minimal to keep costs controlled and setup simple.
