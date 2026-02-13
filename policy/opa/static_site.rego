package terraform.security

deny[msg] {
  resource := input.resource.aws_cloudfront_distribution[_]
  not resource.web_acl_id
  msg := "CloudFront distribution must have WAF attached (web_acl_id)."
}

deny[msg] {
  resource := input.resource.aws_cloudfront_distribution[_]
  resource.viewer_certificate.minimum_protocol_version != "TLSv1.2_2021"
  msg := "CloudFront minimum TLS version must be TLSv1.2_2021."
}

deny[msg] {
  resource := input.resource.aws_s3_bucket_public_access_block[_]
  resource.block_public_acls != true
  msg := "S3 public access block must disable public ACLs."
}

deny[msg] {
  resource := input.resource.aws_s3_bucket_public_access_block[_]
  resource.block_public_policy != true
  msg := "S3 public access block must disable public bucket policies."
}
