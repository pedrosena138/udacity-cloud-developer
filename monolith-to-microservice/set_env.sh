# This file is used for convenience of local development.
# DO NOT STORE YOUR CREDENTIALS INTO GIT
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"

if [ ! -f "$ENV_FILE" ]; then
  echo "Missing $ENV_FILE. Run terraform apply in $SCRIPT_DIR/infra first." >&2
  return 1 2>/dev/null || exit 1
fi

set -a
source "$ENV_FILE"
set +a
