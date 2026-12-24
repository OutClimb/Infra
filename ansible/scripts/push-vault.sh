#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/vault-location.sh"

readonly VAULT_HEADER='$ANSIBLE_VAULT;'

if [[ "$(head -c "${#VAULT_HEADER}" "$VAULT_LOCAL_PATH")" != "$VAULT_HEADER" ]]; then
  echo "Refusing to upload: $VAULT_LOCAL_PATH is not encrypted with ansible-vault." >&2
  exit 1
fi

aws s3 cp \
  --endpoint-url "$SPACES_ENDPOINT" \
  --region "$SPACES_REGION" \
  --only-show-errors \
  "$VAULT_LOCAL_PATH" "$VAULT_OBJECT_URI"
