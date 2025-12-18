#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

source "$PROJECT_ROOT/config/hpc.env"

mkdir -p "$PBS_DIR" "$LOG_DIR"

for CHR in $CHROMOSOMES; do
  JOB="$PBS_DIR/haploblocks_chr${CHR}.pbs"

  cat > "$JOB" <<EOL
#!/bin/bash
#PBS -N haplo_chr${CHR}
#PBS -l select=1:ncpus=${PBS_NCPUS}:mem=${PBS_MEM}
#PBS -l walltime=${PBS_WALLTIME}
#PBS -j oe
#PBS -o ${LOG_DIR}/haplo_chr${CHR}.log
#PBS -m ${PBS_EMAIL}

module load ${SINGULARITY_MODULE}

cd ${BASE_DIR}

singularity exec \\
  --bind ${CONFIG_DIR}/generated:${CONTAINER_CONFIG} \\
  --bind ${DATA_DIR}:${CONTAINER_DATA} \\
  --bind ${RESULTS_DIR}:${CONTAINER_OUT} \\
  ${SINGULARITY_DIR}/${SIF_NAME} \\
  python3 ${CONTAINER_ROOT}/haploblock_pipeline/main.py \\
    --step ${PIPELINE_STEP} \\
    --config ${CONTAINER_CONFIG}/default_chr${CHR}.yaml
EOL

  echo "[INFO] Generated PBS job for chr${CHR}"
done

