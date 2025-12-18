#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

source "$PROJECT_ROOT/config/hpc.env"

for job in "$PBS_DIR"/haploblocks_chr*.pbs; do
  echo "[INFO] Submitting $(basename "$job")"
  qsub "$job"
done

