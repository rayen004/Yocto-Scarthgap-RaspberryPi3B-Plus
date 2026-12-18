#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="${YOCTO_CONTAINER_NAME:-yocto-scarthgap}"
CONTAINER_USER="${YOCTO_CONTAINER_USER:-rayen}"

command -v docker >/dev/null 2>&1 || {
  echo "Error: Docker is not installed or not in PATH." >&2
  exit 1
}

docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1 || {
  echo "Error: container '$CONTAINER_NAME' does not exist." >&2
  exit 1
}

if [[ "$(docker inspect -f '{{.State.Running}}' "$CONTAINER_NAME")" != "true" ]]; then
  docker start "$CONTAINER_NAME" >/dev/null
fi

exec docker exec -it -u "$CONTAINER_USER" "$CONTAINER_NAME" bash
