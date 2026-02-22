#!/usr/bin/env bash
#
# Launch an OpenCode container for the current project.
# Usage: .devcontainer/run.sh [project-path]
#        .devcontainer/run.sh [project-path] --build   # force rebuild
#
# This is the standalone alternative to VS Code's Dev Containers.
# It builds the image if needed and mounts your project into /workspace.
#
set -euo pipefail

PROJECT_DIR="${1:-$(pwd)}"
PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"
IMAGE_NAME="opencode"
CONTAINER_NAME="opencode-$(basename "$PROJECT_DIR" | tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9-' '-')"

# Build if image doesn't exist or --build flag passed
if [[ "${2:-}" == "--build" ]] || ! docker image inspect "$IMAGE_NAME" &>/dev/null; then
  echo "==> Building OpenCode image..."
  docker build -t "$IMAGE_NAME" \
    --build-arg "TZ=${TZ:-UTC}" \
    --build-arg "OPENCODE_VERSION=latest" \
    -f "$PROJECT_DIR/.devcontainer/Dockerfile" \
    "$PROJECT_DIR/.devcontainer"
fi

echo "==> Starting OpenCode in: $PROJECT_DIR"
docker run -it --rm \
  --name "$CONTAINER_NAME" \
  -v "$PROJECT_DIR":/workspace \
  -v opencode-bashhistory:/commandhistory \
  -v opencode-config:/home/node/.config/opencode \
  "$IMAGE_NAME"
