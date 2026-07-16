#!/bin/sh

set -e

PATCH_DIR="$(pwd)/patches"

echo "[BES] Applying kernel patches"

cd kernel

for patch in "$PATCH_DIR"/kernel/*.patch; do
    [ -e "$patch" ] || continue
    patch -p1 < "$patch"
done

echo "[BES] Done"
