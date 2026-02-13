# CI/CD Setup

## GitHub Actions Secrets

Set repository secret:

- `AWS_TERRAFORM_ROLE_ARN`: IAM role ARN assumed by workflows

## GitHub Environment Protection

Create environments:

- `dev`
- `stage`
- `production`

For `production`, enable required reviewers to enforce manual approval before apply/release jobs execute.

## OIDC Setup

1. Create IAM OIDC provider for `token.actions.githubusercontent.com`.
2. Create deploy role using templates in `iam/`.
3. Attach least-privilege policy and trust policy.

## GitLab CI Variables

If using GitLab CI, provide cloud credentials as protected variables or configure OpenID Connect with AWS role assumption.
