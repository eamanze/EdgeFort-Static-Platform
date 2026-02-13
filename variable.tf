variable "region" {
  description = "The primary AWS region where regional resources will be created."
  type        = string

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]+$", var.region))
    error_message = "region must look like an AWS region name, for example us-west-2."
  }
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "environment must be one of: dev, stage, prod."
  }
}

variable "tags" {
  description = "AWS tags to add to all resources (where supported)."
  type        = map(string)
  default     = {}
}

variable "site_domain" {
  description = "The primary domain name of the website"
  type        = string

  validation {
    condition     = can(regex("^(?=.{1,253}$)(?!-)[A-Za-z0-9-]+(\\.[A-Za-z0-9-]+)+\\.?$", var.site_domain))
    error_message = "site_domain must be a valid FQDN, for example www.example.com."
  }
}

variable "bucket_name" {
  description = "The name of the S3 bucket that hosts static files"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.bucket_name))
    error_message = "bucket_name must be a valid S3 bucket name (3-63 chars, lowercase letters, numbers, dots, hyphens)."
  }
}

variable "cf_price_class" {
  description = "The CloudFront price class. One of PriceClass_All, PriceClass_200, PriceClass_100."
  type        = string
  default     = "PriceClass_100"

  validation {
    condition     = contains(["PriceClass_All", "PriceClass_200", "PriceClass_100"], var.cf_price_class)
    error_message = "cf_price_class must be one of: PriceClass_All, PriceClass_200, PriceClass_100."
  }
}

variable "default_root_object" {
  description = "The object to return when the root URL is requested"
  type        = string
  default     = "index.html"

  validation {
    condition     = length(trim(var.default_root_object, " ")) > 0
    error_message = "default_root_object cannot be empty."
  }
}

variable "origin_path" {
  description = "Optional CloudFront origin path (for blue/green releases), for example /releases/blue/20260213-1200."
  type        = string
  default     = ""

  validation {
    condition     = var.origin_path == "" || can(regex("^/[A-Za-z0-9!_.*'()/\\-]+$", var.origin_path))
    error_message = "origin_path must be empty or start with '/'."
  }
}


variable "default_ttl" {
  description = "The default amount of time (in secs) that an object is cached in cloudfront in the absence of Cache-Control max-age or Expires header."
  type        = number
  default     = 86400

  validation {
    condition     = var.default_ttl >= 0 && var.default_ttl <= 31536000
    error_message = "default_ttl must be between 0 and 31536000 seconds."
  }
}

variable "max_ttl" {
  description = "The maximum amount of time (in secs) that an object is cached in CloudFront before CloudFront revalidates with origin."
  type        = number
  default     = 31536000 # 365 days

  validation {
    condition     = var.max_ttl >= 0 && var.max_ttl <= 31536000
    error_message = "max_ttl must be between 0 and 31536000 seconds."
  }
}

variable "min_ttl" {
  description = "The minimum amount of time (in secs) that an object is cached in CloudFront before CloudFront revalidates with origin."
  type        = number
  default     = 0

  validation {
    condition     = var.min_ttl >= 0 && var.min_ttl <= 31536000
    error_message = "min_ttl must be between 0 and 31536000 seconds."
  }
}

variable "error_ttl" {
  description = "The minimum amount of time (in secs) that CloudFront caches an HTTP error code."
  type        = number
  default     = 30

  validation {
    condition     = var.error_ttl >= 0 && var.error_ttl <= 86400
    error_message = "error_ttl must be between 0 and 86400 seconds."
  }
}

variable "waf_rate_limit" {
  description = "Maximum requests per 5-minute period per source IP before WAF blocks traffic."
  type        = number
  default     = 2000

  validation {
    condition     = var.waf_rate_limit >= 100 && var.waf_rate_limit <= 20000000
    error_message = "waf_rate_limit must be between 100 and 20000000."
  }
}

variable "enable_access_logging" {
  description = "Enable CloudFront, WAF, and S3 access logging resources."
  type        = bool
  default     = true
}

variable "logs_bucket_name" {
  description = "Optional log bucket name. If empty, a name is derived from bucket_name and account id."
  type        = string
  default     = ""
}

variable "logs_retention_days" {
  description = "Retention period in days for WAF CloudWatch logs."
  type        = number
  default     = 30

  validation {
    condition     = var.logs_retention_days >= 1 && var.logs_retention_days <= 3653
    error_message = "logs_retention_days must be between 1 and 3653."
  }
}

variable "enable_alarms" {
  description = "Enable CloudWatch alarms and dashboard."
  type        = bool
  default     = true
}

variable "alarm_notification_email" {
  description = "Optional email address for SNS alarm notifications."
  type        = string
  default     = ""
}

variable "alarm_4xx_error_rate_threshold" {
  description = "CloudFront 4xx error rate alarm threshold (percent)."
  type        = number
  default     = 5
}

variable "alarm_5xx_error_rate_threshold" {
  description = "CloudFront 5xx error rate alarm threshold (percent)."
  type        = number
  default     = 1
}

variable "alarm_waf_blocked_requests_threshold" {
  description = "WAF blocked requests alarm threshold per 5 minutes."
  type        = number
  default     = 500
}


locals {
  s3_origin_id = "myS3Origin"
}
