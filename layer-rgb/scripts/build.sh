#!/bin/bash
set -e
SHIELD="${1:-keychron_k1_ultra_ansi}"
git config --global --add safe.directory '*'
cd /workspaces/zmk
west zephyr-export >/dev/null
west build -s app -p -b keychron -d app/build -- -DSHIELD="$SHIELD" 2>&1 | tail -20
mkdir -p layer-rgb/output
cp app/build/zephyr/zmk.bin "layer-rgb/output/${SHIELD}_layer_rgb.bin"
sha256sum "layer-rgb/output/${SHIELD}_layer_rgb.bin"
