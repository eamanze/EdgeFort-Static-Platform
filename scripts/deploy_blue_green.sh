#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 <bucket_name> <distribution_id> <color:blue|green> <site_dir> [release_id]"
}

if [[ $# -lt 4 ]]; then
  usage
  exit 1
fi

BUCKET_NAME="$1"
DISTRIBUTION_ID="$2"
COLOR="$3"
SITE_DIR="$4"
RELEASE_ID="${5:-$(date -u +%Y%m%d%H%M%S)}"

if [[ "$COLOR" != "blue" && "$COLOR" != "green" ]]; then
  echo "Color must be blue or green"
  exit 1
fi

if [[ ! -d "$SITE_DIR" ]]; then
  echo "Site directory does not exist: $SITE_DIR"
  exit 1
fi

PREFIX="releases/${COLOR}/${RELEASE_ID}"
ORIGIN_PATH="/${PREFIX}"

echo "Syncing static files to s3://${BUCKET_NAME}/${PREFIX}/"
aws s3 sync "$SITE_DIR" "s3://${BUCKET_NAME}/${PREFIX}/" --delete

echo "Creating targeted CloudFront invalidation for index and assets"
aws cloudfront create-invalidation \
  --distribution-id "$DISTRIBUTION_ID" \
  --paths "/index.html" "/assets/*"

echo "Release uploaded."
echo "Set Terraform variable origin_path to: ${ORIGIN_PATH}"
echo "Example: terraform apply -var-file=environments/prod/terraform.tfvars -var=origin_path=${ORIGIN_PATH}"
