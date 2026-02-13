# IAM for Terraform Deploy Identity

Use these as starting templates for a least-privilege deploy role assumed by CI via OIDC.

## Files

- `trust-policy-github-oidc.json`: trust relationship for GitHub Actions OIDC.
- `terraform-deploy-policy.json`: baseline policy for this project.

## Notes

- Replace placeholders (`<AWS_ACCOUNT_ID>`, `<ORG>`, `<REPO>`, etc.).
- Scope resources further as you inventory exact ARNs per environment.
- Keep separate deploy roles per environment if you want stronger blast-radius isolation.
