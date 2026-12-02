#!/usr/bin/env bash
# Refresh the copied components of the robot-md plugins from their canonical sources:
# plugins/robot-md-full (the marketplace plugin, which starts the MCP server) and plugins/robot-md (the plugin
# directory's version: skills and commands only, no MCP server and no scripts).
#   scripts/sync-robot-md.sh          copy canonical files into both
#   scripts/sync-robot-md.sh --check  exit 1 if any copy differs (used by CI)
set -euo pipefail
cd "$(dirname "$0")/.."

MCP_REPO="${ROBOT_MD_MCP_REPO:-https://github.com/RobotRegistryFoundation/robot-md-mcp.git}"
DEST=plugins/robot-md-full
DIR=plugins/robot-md
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
git clone --quiet --depth 1 "$MCP_REPO" "$work/robot-md-mcp"

# canonical source -> copy in this plugin
pairs=(
  "$work/robot-md-mcp/skills/using-robot-md|$DEST/skills/using-robot-md"
  "$work/robot-md-mcp/commands/enable-dispatch.md|$DEST/commands/enable-dispatch.md"
  "$work/robot-md-mcp/.mcp.json|$DEST/.mcp.json"
  "$work/robot-md-mcp/scripts/start-mcp-server.py|$DEST/scripts/start-mcp-server.py"
  "plugins/bounded-embodiment/skills/bounded-embodiment|$DEST/skills/bounded-embodiment"
  # The directory version: bounded-embodiment and rrf-registry (whose canonical copy is the full plugin's). Its
  # using-robot-md skill and enable-dispatch.md are its own (they give the user commands instead of running or
  # installing anything, and name the full plugin without its install command), so they aren't synced.
  "plugins/bounded-embodiment/skills/bounded-embodiment|$DIR/skills/bounded-embodiment"
  "$DEST/skills/rrf-registry|$DIR/skills/rrf-registry"
)

drift=0
for pair in "${pairs[@]}"; do
  src="${pair%%|*}"; dst="${pair##*|}"
  if [[ "${1:-}" == "--check" ]]; then
    if ! diff -r "$src" "$dst" >/dev/null 2>&1; then
      echo "drift: $dst differs from its canonical source"
      diff -ru "$src" "$dst" | head -40 || true
      drift=1
    fi
  else
    rm -rf "$dst"
    mkdir -p "$(dirname "$dst")"
    cp -r "$src" "$dst"
    echo "synced $dst"
  fi
done

if [[ "${1:-}" == "--check" && $drift -ne 0 ]]; then
  echo "Run scripts/sync-robot-md.sh and commit the result."
  exit 1
fi
