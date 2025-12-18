#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

source "$PROJECT_ROOT/config/hpc.env"

mkdir -p "$CONFIG_DIR/generated"

for CHR in $CHROMOSOMES; do
  sed "s/{CHR}/${CHR}/g" \
    "$CONFIG_DIR/default_template.yaml" \
    > "$CONFIG_DIR/generated/default_chr${CHR}.yaml"
done

echo "[INFO] Per-chromosome configs generated"

