#!/bin/sh
#
# BES-RPI2B-LNX Patch Creator
#

set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PATCH_ROOT="$ROOT_DIR/patches"

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage:"
    echo "  $0 <component> <description>"
    echo
    echo "Example:"
    echo "  $0 kernel add-bes-version"
    exit 1
fi

COMPONENT="$1"
NAME="$2"

PATCH_DIR="$PATCH_ROOT/$COMPONENT"

mkdir -p "$PATCH_DIR"

COUNT=$(find "$PATCH_DIR" -name "*.patch" | wc -l | tr -d ' ')
NUMBER=$(printf "%04d" $((COUNT + 1)))

PATCH_FILE="$PATCH_DIR/${NUMBER}-${NAME}.patch"

echo "[BES] Creating patch:"
echo "$PATCH_FILE"

case "$COMPONENT" in

kernel)
    cd "$ROOT_DIR/kernel"
    git diff > "$PATCH_FILE"
    ;;

*)
    cd "$ROOT_DIR/packages/$COMPONENT"
    git diff > "$PATCH_FILE"
    ;;

esac

echo "[BES] Patch created successfully."
