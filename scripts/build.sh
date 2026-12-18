#!/usr/bin/env bash
set -euo pipefail

POKY_DIR="${POKY_DIR:-/work/layers/poky-scarthgap}"
BUILD_DIR="${BUILD_DIR:-/work/build-scarthgap}"
IMAGE_RECIPE="${IMAGE_RECIPE:-core-image-minimal}"
INIT_SCRIPT="$POKY_DIR/oe-init-build-env"

if [[ ! -f "$INIT_SCRIPT" ]]; then
  echo "Error: cannot find Yocto init script: $INIT_SCRIPT" >&2
  echo "Set POKY_DIR to your Poky checkout." >&2
  exit 1
fi

# shellcheck disable=SC1090
source "$INIT_SCRIPT" "$BUILD_DIR"

command -v bitbake >/dev/null 2>&1 || {
  echo "Error: BitBake is unavailable after sourcing the environment." >&2
  exit 1
}

echo "Building image recipe: $IMAGE_RECIPE"
bitbake "$IMAGE_RECIPE"
