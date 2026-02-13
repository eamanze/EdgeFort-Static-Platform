# Blue/Green Release and Rollback Runbook

## Release Strategy

Each release is uploaded to a unique prefix under one of two lanes:

- `/releases/blue/<release_id>`
- `/releases/green/<release_id>`

CloudFront serves from the lane+release referenced by Terraform variable `origin_path`.

## Deploy a New Release

1. Build site artifacts to local directory, for example `dist/`.
2. Upload assets:

```bash
./scripts/deploy_blue_green.sh <bucket_name> <distribution_id> blue dist
```

3. Apply Terraform with the new prefix:

```bash
terraform apply \
  -var-file=environments/prod/terraform.tfvars \
  -var="origin_path=/releases/blue/20260213130000"
```

4. Validate health checks and smoke tests.

## Rollback

If release fails validation:

1. Re-point `origin_path` to previous known good release.
2. Apply Terraform.
3. Invalidate critical paths if needed (`/index.html`, route-level HTML).

Example:

```bash
./scripts/rollback_release.sh prod /releases/green/20260212170000
```

## Cache Invalidation Guidance

- Prefer targeted invalidation (`/index.html`, changed entry points).
- Avoid full `/*` invalidations unless incident response requires immediate full refresh.
- Use versioned static assets so most files do not require invalidation.
