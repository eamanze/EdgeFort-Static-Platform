output "bucket_name" {
  description = "Name of the S3 bucket that stores website content."
  value       = aws_s3_bucket.this.bucket
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID."
  value       = aws_cloudfront_distribution.this.id
}

output "cloudfront_domain_name" {
  description = "CloudFront domain name for the website."
  value       = aws_cloudfront_distribution.this.domain_name
}

output "waf_web_acl_arn" {
  description = "WAFv2 Web ACL ARN attached to CloudFront."
  value       = aws_wafv2_web_acl.cloudfront.arn
}

output "logs_bucket_name" {
  description = "Name of the S3 bucket storing CloudFront and S3 access logs."
  value       = try(aws_s3_bucket.logs[0].bucket, null)
}

output "alerts_topic_arn" {
  description = "SNS topic ARN used for alarm notifications."
  value       = try(aws_sns_topic.alerts[0].arn, null)
}
