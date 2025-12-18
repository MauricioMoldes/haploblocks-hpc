#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

source "$PROJECT_ROOT/config/hpc.env"

# -----------------------------
# Repository configuration
# -----------------------------
REPO_URL="https://github.com/collaborativebioinformatics/Haploblock_Clusters_ElixirBH25.git"
REPO_NAME="Haploblock_Clusters_ElixirBH25"
IMAGE_NAME="haploblocks_pipeline"

mkdir -p "$SINGULARITY_DIR"

# -----------------------------
# Checks
# -----------------------------
command -v docker >/dev/null 2>&1 || {
  echo "ERROR: Docker not found"
  exit 1
}

command -v apptainer >/dev/null 2>&1 || command -v singularity >/dev/null 2>&1 || {
  echo "ERROR: Singularity/Apptainer not found"
  exit 1
}

SINGULARITY_BIN=$(command -v apptainer || command -v singularity)

# -----------------------------
# Clone repository
# -----------------------------
cd "$PROJECT_ROOT"

if [ ! -d "$REPO_NAME" ]; then
  echo "[INFO] Cloning Haploblocks repository"
  git clone "$REPO_URL"
else
  echo "[INFO] Repository already exists, pulling latest changes"
  (cd "$REPO_NAME" && git pull)
fi

cd "$REPO_NAME"

# -----------------------------
# Build Docker image
# -----------------------------
echo "[INFO] Building Docker image: $IMAGE_NAME"
docker build -t "$IMAGE_NAME" .

# -----------------------------
# Export Docker → Singularity
# -----------------------------
echo "[INFO] Exporting Docker image to Singularity: $SIF_NAME"

$SINGULARITY_BIN build \
  "$SINGULARITY_DIR/$SIF_NAME" \
  "docker-daemon://$IMAGE_NAME:latest"

echo "[SUCCESS] Singularity image created:"
echo "  $SINGULARITY_DIR/$SIF_NAME"

