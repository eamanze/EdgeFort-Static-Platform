# EdgeFort Static Platform (Terraform)

Production-grade static website stack on AWS with private origin, edge security, CI/CD guardrails, environment separation, and blue/green-style release support.

## Architecture

- Private S3 origin bucket for static assets
- CloudFront distribution with OAC and TLS
- ACM certificate in `us-east-1`
- Route53 alias records (`A` and `AAAA`)
- WAFv2 Web ACL (managed rules + rate limiting)
- Logging pipeline for CloudFront, WAF, and S3 access logs
- CloudWatch alarms and dashboard for edge/security visibility
- Deny-insecure-transport bucket policy enforcement

## Market-Ready Capabilities Included

- CI security gates: `fmt`, `validate`, `tflint`, `checkov`, `tfsec`, OPA policy checks
- Deploy pipeline with environment gating and manual production approval
- Remote state backend support (S3 + DynamoDB lock table)
- Environment separation (`dev`, `stage`, `prod`)
- Blue/green-style static release workflow with rollback process
- IAM templates for least-privilege CI deploy role via OIDC
- GitHub Actions and GitLab CI baselines

## Repository Layout

- `main.tf`: core infrastructure resources
- `variable.tf`: typed/validated input variables
- `outputs.tf`: operational outputs
- `backend.tf`: backend declaration (configured per environment)
- `environments/dev|stage|prod/`: per-env backend and tfvars templates
- `.github/workflows/`: CI, infra deploy, static release workflows
- `.gitlab-ci.yml`: GitLab CI equivalent baseline
- `policy/opa/`: policy-as-code checks
- `iam/`: least-privilege IAM template policies for CI role
- `scripts/`: blue/green release and rollback helper scripts
- `docs/`: operational runbooks

## Prerequisites

- Terraform `>= 1.5.0`
- AWS provider `~> 5.0`
- Route53 public hosted zone for target domain
- Remote state infrastructure (S3 bucket + DynamoDB table)
- AWS IAM role for CI with OIDC trust

## Key Variables

- `environment`: `dev`, `stage`, or `prod`
- `origin_path`: optional release prefix for blue/green switching
- `waf_rate_limit`: per-IP 5-minute request cap
- `enable_access_logging`: toggle CloudFront/S3/WAF logs
- `enable_alarms`: toggle SNS alarms and dashboard
- `alarm_notification_email`: optional SNS email subscription

## Remote State and Environment Usage

1. Fill backend templates:
- `environments/dev/backend.hcl`
- `environments/stage/backend.hcl`
- `environments/prod/backend.hcl`

2. Fill environment tfvars:
- `environments/dev/terraform.tfvars`
- `environments/stage/terraform.tfvars`
- `environments/prod/terraform.tfvars`

3. Initialize and plan per environment:

```bash
terraform init -backend-config=environments/dev/backend.hcl
terraform plan -var-file=environments/dev/terraform.tfvars
```

## CI/CD

### GitHub Actions

- `terraform-ci.yml`: quality/security checks on push/PR.
- `terraform-deploy.yml`: plan/apply with `workflow_dispatch`; production approval is enforced through GitHub Environment `production` reviewers.
- `static-blue-green-release.yml`: upload release to versioned prefix and run targeted invalidation.

### GitLab CI

- `.gitlab-ci.yml` includes parallel stages for validation/security plus manual production deploy.

## Blue/Green-Style Release Model

This project supports release switching by CloudFront `origin_path`.

- Upload releases under prefixed paths such as:
  - `/releases/blue/20260213130000`
  - `/releases/green/20260213143000`
- Set `origin_path` to active release and apply Terraform.
- Rollback by setting `origin_path` to previous known-good release.

See `docs/BLUE_GREEN_ROLLBACK.md` for full steps.

## Least-Privilege IAM and Policy-as-Code

- IAM templates are in `iam/`:
  - `trust-policy-github-oidc.json`
  - `terraform-deploy-policy.json`
- OPA policy checks are in `policy/opa/` and run in CI.

## Operations Docs

- `docs/CI_CD_SETUP.md`: environment approvals, OIDC, secrets
- `docs/SECURITY_OPERATIONS.md`: logs, alarms, dashboard, incident basics
- `docs/BLUE_GREEN_ROLLBACK.md`: release switch and rollback runbook

## Quick Start (Local)

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init -backend=false
terraform plan
```

Then move to environment-specific backend + tfvars for real deployments.
