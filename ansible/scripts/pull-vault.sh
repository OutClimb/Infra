#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/vault-location.sh"

aws s3 cp \
  --endpoint-url "$SPACES_ENDPOINT" \
  --region "$SPACES_REGION" \
  --only-show-errors \
  "$VAULT_OBJECT_URI" "$VAULT_LOCAL_PATH"
