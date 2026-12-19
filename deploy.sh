#!/bin/bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Charge DEPLOY_FOLDER depuis .env
if [ -f "$PROJECT_DIR/.env" ]; then
    set -a
    source "$PROJECT_DIR/.env"
    set +a
fi

: "${DEPLOY_FOLDER:?Variable DEPLOY_FOLDER non définie (voir .env)}"

GODOT_BIN="$HOME/dev/godot/bin/Godot_v4.8-stable_linux.x86_64"
OUTPUT_DIR="$PROJECT_DIR/build/web"

mkdir -p "$OUTPUT_DIR"

"$GODOT_BIN" --headless --path "$PROJECT_DIR" --export-release "Web" "$OUTPUT_DIR/vitki.html"

mkdir -p "$DEPLOY_FOLDER"
cp -r "$OUTPUT_DIR/." "$DEPLOY_FOLDER/"

echo "Déployé dans $DEPLOY_FOLDER"
