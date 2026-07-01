#!/bin/sh
set -eu

PORT="${PORT:-8080}"
BYTEBASE_DATA_DIR="${BYTEBASE_DATA_DIR:-/var/opt/bytebase}"

if [ -n "${BYTEBASE_EXTERNAL_URL:-}" ]; then
  exec bytebase --port "$PORT" --data "$BYTEBASE_DATA_DIR" --external-url "$BYTEBASE_EXTERNAL_URL"
fi

exec bytebase --port "$PORT" --data "$BYTEBASE_DATA_DIR"
