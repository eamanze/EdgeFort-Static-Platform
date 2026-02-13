# Security and Operations Notes

## Alarms

This stack creates alarms for:

- CloudFront `4xxErrorRate`
- CloudFront `5xxErrorRate`
- WAF `BlockedRequests`

If `alarm_notification_email` is set, an SNS email subscription is created.

## Logs

- CloudFront standard logs to S3 logs bucket prefix `cloudfront/`
- S3 origin access logs to S3 logs bucket prefix `s3-origin/`
- WAF logs to CloudWatch Logs under `/aws/wafv2/<env>/<domain>`

## Dashboard

A CloudWatch dashboard is provisioned with:

- CloudFront request and error-rate trends
- WAF allowed/blocked request trends

## Incident Response Baseline

1. Inspect WAF blocked trends and top offending IPs/URIs.
2. Verify CloudFront 4xx/5xx movement over the same interval.
3. Roll back `origin_path` if error rates correlate with a release change.
4. Tighten WAF rules or lower `waf_rate_limit` during attack windows.
