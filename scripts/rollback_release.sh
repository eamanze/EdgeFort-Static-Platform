#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 <environment> <previous_origin_path>"
}

if [[ $# -ne 2 ]]; then
  usage
  exit 1
fi

ENVIRONMENT="$1"
PREVIOUS_ORIGIN_PATH="$2"

if [[ "$PREVIOUS_ORIGIN_PATH" != /* ]]; then
  echo "previous_origin_path must start with /"
  exit 1
fi

echo "Rolling back ${ENVIRONMENT} to ${PREVIOUS_ORIGIN_PATH}"
terraform apply \
  -var-file="environments/${ENVIRONMENT}/terraform.tfvars" \
  -var="origin_path=${PREVIOUS_ORIGIN_PATH}"
