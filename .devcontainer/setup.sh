#!/usr/bin/env bash
#
# OpenCode devcontainer entrypoint
# Runs on every container start. Works with both VS Code and docker run.
#

set -euo pipefail

# Ensure command history directory is writable
if [ -d /commandhistory ]; then
  sudo chown -f "$(id -u):$(id -g)" /commandhistory /commandhistory/.bash_history 2>/dev/null || true
fi

# Ensure OpenCode config directory is writable
if [ -d "$HOME/.config/opencode" ]; then
  sudo chown -f "$(id -u):$(id -g)" "$HOME/.config/opencode" 2>/dev/null || true
fi

echo "==> OpenCode devcontainer ready."
echo "    Workspace: /workspace"
echo "    Run 'opencode' to start."
echo ""

# If arguments are passed, run them; otherwise drop into interactive shell
if [ $# -gt 0 ]; then
  exec "$@"
else
  exec bash
fi
