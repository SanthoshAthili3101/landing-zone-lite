provider "aws" {
  region = var.region
}

module "vpc" {
  source      = "../../modules/vpc"
  environment = var.environment
  vpc_cidr    = var.vpc_cidr
  region      = var.region
}

module "iam_roles" {
  source      = "../../modules/iam-roles"
  environment = var.environment
}

module "s3_logging" {
  source      = "../../modules/s3-logging"
  environment = var.environment
}

module "cloudwatch_alarms" {
  source      = "../../modules/cloudwatch-alarms"
  environment = var.environment
}

module "budgets" {
  source      = "../../modules/budgets"
  environment = var.environment
}
