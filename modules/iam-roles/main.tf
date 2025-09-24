variable "environment" {}

resource "aws_iam_role" "example_role" {
  name = "lz-${var.environment}-example-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
  tags = {
    Environment = var.environment
  }
}
