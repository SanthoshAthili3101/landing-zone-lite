variable "environment" {}

resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "lz-${var.environment}-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Alarm when CPU exceeds 80%"
  alarm_actions       = []  # Add SNS topic ARN here for notifications
  dimensions = {
    InstanceId = "i-1234567890abcdef0"
  }
}
